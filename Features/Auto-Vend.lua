local _, ns = ...
local L = ns.L

local GetContainerNumSlots = C_Container.GetContainerNumSlots
local GetContainerItemInfo = C_Container.GetContainerItemInfo
local UseContainerItem = C_Container.UseContainerItem
local GetItemInfo = C_Item.GetItemInfo

local sellQueue = {}
local isSelling = false
local sellIndex = 0

--[[
    Set when a vend pass is deferred because we are in combat (UseContainerItem
    is protected). ns:ResumeDeferredVend resumes it once combat ends.
]]

local vendPending = false

-- Bounded retry for cold item-data misses; reset on each pass start (StartPass).
local MAX_SCAN_RETRIES = 5
local scanRetries = 0

--[[
    After a sell pass finishes we re-scan and run another pass, because the
    server silently drops some UseContainerItem sells when many arrive in quick
    succession (leaving one or two junk items behind on large batches). Each
    re-scan rebuilds the queue from the live bag state, so only items that did
    not actually sell get re-queued. Bounded so a genuinely unsellable-but-
    flagged item can never loop forever; reset on each pass start (StartPass),
    which is a merchant opening or the pass resuming after combat, so a
    combat-deferred visit gets a full run of passes rather than a spent one.
]]

local MAX_VEND_PASSES = 4
local vendPasses = 0

-- Where a pass stands, for the Diagnostic Tools Merchant & Bank Context.
function ns:GetAutoVendState()
	return isSelling, vendPending, vendPasses, MAX_VEND_PASSES
end

local CLOSE_CONFIRM_SECONDS = 0.4

--[[
    Bumped at every visit boundary -- BeginVisit when a merchant opens, and
    ns:OnMerchantClosed when one closes. Every timer a pass schedules carries the
    generation it was created under and drops out once a newer one exists, so
    closing and reopening a merchant mid-pass cannot leave the old chain walking
    the new visit's queue. isSelling alone would not catch it: the second visit
    sets that flag back to true and the stale timer would sail straight through.
    Bank-Retrieval.lua guards its own chains the same way with passGeneration.
]]

local visitGeneration = 0

--[[
    Slots already announced this merchant visit. A retry pass can re-sell a slot
    whose first UseContainerItem was silently dropped, but the player only needs
    to hear about that sale once. Wiped per visit in BeginVisit -- never per
    pass, and never on the combat resume, which continues the same visit rather
    than opening a new one.
]]

local announcedSales = {}

--[[
    Attempted-but-unconfirmed sales, keyed bag:slot:itemId -> the data needed to
    announce the sale later (count, value, link). ProcessSellQueue fills this;
    ConfirmSales drains it as items are confirmed gone from their slots. Visit
    scoped alongside announcedSales, which is what lets a sale attempted just
    before combat interrupted the pass still be confirmed and announced once the
    pass restarts.
]]

local pendingSales = {}

--[[
    The per-item sale lines Every Sale in Chat prints under the closing summary,
    and (below) the per-visit totals for that summary. Both are accrued for
    every newly announced sale whichever chat report is chosen, so changing the
    dropdown mid-visit still produces a correct close: the report chosen when the
    merchant closes decides whether the sale lines print. summarySlots counts
    one per sale (each sold stack empties one bag slot). Visit scoped alongside
    announcedSales, and flushed in OnMerchantClosed.
]]

local saleLines = {}

--[[
    Buyback-Safe Selling: the merchant's buyback tab holds the last 12 sales, so
    with the switch on a visit stops there and the rest sells at the next
    merchant. Counted by distinct slot and item, so a retry re-selling a slot the
    server dropped doesn't count twice.
]]
local BUYBACK_SAFE_SALES = 12
local visitSaleKeys = {}
local visitSaleCount = 0

local function BuybackFull(saleKey)
	return ns.db.profile.autoVendBuybackSafeEnabled
		and visitSaleCount >= BUYBACK_SAFE_SALES
		and not visitSaleKeys[saleKey]
end

function ns:GetBuybackSafeState()
	return visitSaleCount, BUYBACK_SAFE_SALES
end

local summaryCount = 0
local summarySlots = 0
local summaryValue = 0

-- Whether this session's one Shift hint has printed; a login or reload starts it over.
local shiftHintShown = false

-- Stacks confirmed sold this visit, zeroed once the closing summary prints, for the Diagnostic Tools Merchant & Bank Context.
function ns:GetConfirmedSaleCount()
	return summarySlots
end

-- The item-data retries this pass has used and their cap, for the same report.
function ns:GetAutoVendRetryState()
	return scanRetries, MAX_SCAN_RETRIES
end

--[[
    Single guard for all Auto-Vend chat output. No Chat Report silences the
    deferred-combat notice, the per-item sale lines, and the
    per-visit summary line alike.
]]

local function PrintVendMessage(message)
	if ns.db and ns.db.profile.autoVendMessagesEnabled then
		ns:PrintMessage(message)
	end
end

--------------------------------------------------------------------------------
-- Sale Confirmation
--------------------------------------------------------------------------------

--[[
    A sale is only real once the item actually leaves its slot. UseContainerItem
    is optimistic: a merchant that cannot complete the transaction -- e.g. a
    "dead" corpse vendor that still opens a merchant frame -- accepts the call
    silently, so announcing at send time would report phantom sales. Instead
    ProcessSellQueue records each attempt in pendingSales and we confirm here:
    any slot that no longer holds the attempted item has sold, and is announced
    and counted exactly once. An item still sitting in its slot did not sell --
    it stays pending for a later pass, and an unsellable-but-flagged item is
    simply never announced.

    Runs at the top of each ScanAndVend re-scan (0.3s after a pass -- long enough
    for the sell round-trip to empty the slot) and once more shortly after the
    merchant window closes, on the deferred flush in ns:OnMerchantClosed.
]]

local function ConfirmSales()
	for saleKey, sale in pairs(pendingSales) do
		local currentItemInfo = GetContainerItemInfo(sale.bag, sale.slot)
		if not currentItemInfo or currentItemInfo.itemID ~= sale.itemId then
			-- Slot no longer holds the attempted item: the sale went through.
			pendingSales[saleKey] = nil
			if not announcedSales[saleKey] then
				announcedSales[saleKey] = true
				summaryCount = summaryCount + sale.count
				summarySlots = summarySlots + 1
				summaryValue = summaryValue + sale.value
				local stackString = (sale.count > 1) and string.format(" x%d", sale.count) or ""
				table.insert(
					saleLines,
					string.format(L["SOLD_ITEM"], sale.link, stackString, ns:FormatCurrency(sale.value))
				)
			end
		end
	end
end

--------------------------------------------------------------------------------
-- Queue Processor
--------------------------------------------------------------------------------

--[[
    Forward declaration: ProcessSellQueue re-scans between passes, but the scanner
    is defined below it.
]]

local ScanAndVend

local function ProcessSellQueue(generation)
	--[[
	    A newer visit owns sellQueue now, so a stale tick returns without
	    touching it -- the wipe below would empty the queue the live pass is
	    still working through.
	]]

	if generation ~= visitGeneration then
		return
	end

	if not (ns.db and ns.db.profile.autoVendEnabled) then
		isSelling = false
	end

	-- Stop if we are done, the merchant window was closed, or Auto-Vend was switched off
	if not isSelling then
		wipe(sellQueue)
		return
	end

	--[[
	    UseContainerItem below is protected and forbidden in combat. If we
	    entered combat mid-queue, stop now; ns:ResumeDeferredVend starts a fresh
	    pass once combat ends, rebuilding the queue from live bag state
	    because slots may have shifted. Only the queue is dropped: pendingSales
	    keeps the already-attempted sales so the resumed pass can still confirm
	    and announce them.
	]]

	if InCombatLockdown() then
		isSelling = false
		wipe(sellQueue)
		if not vendPending then
			vendPending = true
			PrintVendMessage(L["AUTO_VEND_COMBAT_DEFERRED"])
		end
		return
	end

	sellIndex = sellIndex + 1

	--[[
	    If we have reached the end of the queue, re-scan and run another pass to
	    catch any sells the server silently dropped. If nothing sellable remains
	    (the common case) ScanAndVend stops cleanly; the pass cap prevents a loop.
	]]

	if sellIndex > #sellQueue then
		if vendPasses < MAX_VEND_PASSES then
			vendPasses = vendPasses + 1
			C_Timer.After(0.3, function()
				ScanAndVend(generation)
			end)
		else
			isSelling = false
			wipe(sellQueue)
		end
		return
	end

	local item = sellQueue[sellIndex]

	-- Double-check the slot before selling to ensure items have not shifted
	local currentItemInfo = GetContainerItemInfo(item.bag, item.slot)

	if currentItemInfo and currentItemInfo.itemID == item.itemId and not ns:IsIgnored(item.itemId) then
		local saleKey = string.format("%d:%d:%d", item.bag, item.slot, item.itemId)
		if BuybackFull(saleKey) then
			isSelling = false
			wipe(sellQueue)
			return
		end

		UseContainerItem(item.bag, item.slot)
		if not visitSaleKeys[saleKey] then
			visitSaleKeys[saleKey] = true
			visitSaleCount = visitSaleCount + 1
		end

		--[[
		    Record the attempt but do not announce yet: ConfirmSales counts this
		    sale only once it sees the item leave the slot, so a merchant that
		    silently accepts the call without buying (a dead corpse vendor) never
		    produces a phantom "Sold" line. Skip a slot already confirmed on an
		    earlier pass; a re-attempt of a still-present item just refreshes it.
		]]
		if not announcedSales[saleKey] then
			pendingSales[saleKey] = {
				bag = item.bag,
				slot = item.slot,
				itemId = item.itemId,
				count = item.count,
				value = item.value,
				link = item.link,
			}
		end
	end

	C_Timer.After(0.1, function()
		ProcessSellQueue(generation)
	end)
end

--------------------------------------------------------------------------------
-- Scanner
--------------------------------------------------------------------------------

function ScanAndVend(generation)
	if not isSelling or generation ~= visitGeneration then
		return
	end

	if not (ns.db and ns.db.profile.autoVendEnabled) then
		isSelling = false
		return
	end

	--[[
	    Confirm the previous pass before rebuilding the queue. This runs 0.3s
	    after that pass's last UseContainerItem (the hand-off below), long enough
	    for sold slots to have emptied.
	]]
	ConfirmSales()

	local isDataMissing = false

	wipe(sellQueue)
	sellIndex = 0

	for _, bag in ipairs(ns.CARRIED_BAGS) do
		local slotCount = GetContainerNumSlots(bag) or 0
		for slot = 1, slotCount do
			local itemInfo = GetContainerItemInfo(bag, slot)
			if itemInfo and itemInfo.hyperlink then
				local itemId = itemInfo.itemID

				-- Ignore List first, so it wins over any Erase List entry.
				if not ns:IsIgnored(itemId) then
					local name, _, rarity, _, _, _, _, _, _, _, sellPrice = GetItemInfo(itemInfo.hyperlink)

					if not name then
						isDataMissing = true
						C_Item.RequestLoadItemDataByID(itemId)
					elseif sellPrice and sellPrice > 0 then
						local deleteReason = ns:GetItemDeleteReason(itemId, rarity, sellPrice, bag, slot)

						if deleteReason then
							local count = itemInfo.stackCount or 1
							local totalValue = sellPrice * count
							table.insert(sellQueue, {
								bag = bag,
								slot = slot,
								itemId = itemId,
								count = count,
								value = totalValue,
								link = itemInfo.hyperlink,
							})
						end
					end
				end
			end
		end
	end

	if isDataMissing and scanRetries < MAX_SCAN_RETRIES then
		scanRetries = scanRetries + 1
		C_Timer.After(0.5, function()
			ScanAndVend(generation)
		end)
	elseif #sellQueue > 0 then
		table.sort(sellQueue, function(a, b)
			return a.value < b.value
		end)
		ProcessSellQueue(generation)
	else
		isSelling = false
	end
end

--[[
    Open a visit: clear the sale accounting the visit owns. MERCHANT_SHOW starts
    a visit whether or not a pass can run right now, so this fires even when the
    pass is deferred to the end of combat -- otherwise the resumed pass would
    inherit the previous merchant's announced slots. The generation bump retires
    every timer still pending from the previous visit.
]]
local function BeginVisit()
	visitGeneration = visitGeneration + 1
	wipe(announcedSales)
	wipe(pendingSales)
	wipe(saleLines)
	wipe(visitSaleKeys)
	visitSaleCount = 0
	summaryCount = 0
	summarySlots = 0
	summaryValue = 0
end

--[[
    Everything a fresh pass needs and nothing the visit owns, so a pass can be
    restarted mid-visit without disturbing the books. That is what lets a sale
    attempted moments before combat interrupted us survive: it is still sitting
    in pendingSales, and the ConfirmSales at the top of the resumed ScanAndVend
    is what finally announces and counts it.

    The pass runs under the visit generation live at this moment, and every timer
    it schedules carries that value. A combat resume is the same visit, so it
    picks up the same generation.
]]
local function StartPass()
	isSelling = true
	sellIndex = 0
	scanRetries = 0
	vendPasses = 0

	local generation = visitGeneration
	ScanAndVend(generation)
end

--------------------------------------------------------------------------------
-- Event Handlers
--------------------------------------------------------------------------------

--[[
    Called from ns:OnMerchantShow in Core.lua, after Auto-Repair; ns:OnMerchantClosed
    below is dispatched directly. Both events reach this file through Core's
    central event frame (see ns.EVENT_NAMES in Core.lua). This file has no event
    frame of its own, so the diagnostics event log -- which taps the one
    dispatcher -- captures MERCHANT_SHOW and MERCHANT_CLOSED too.
]]

function ns:VendAtMerchant()
	if not (ns.db and ns.db.profile.autoVendEnabled) then
		return
	end

	--[[
	    Holding Shift as the merchant opens skips Auto-Vend for this visit, for
	    the times you want to buy back, repair or sell by hand. Returning before
	    BeginVisit leaves nothing to sell and no pending vend, so a combat end
	    mid-visit resumes nothing and the close flush finds no summary to print.
	]]

	if IsShiftKeyDown() then
		return
	end

	BeginVisit()

	--[[
	    Vendoring relies on UseContainerItem, a protected call the client blocks
	    in combat. If the merchant opened during combat, defer the whole pass
	    until combat ends rather than tripping ADDON_ACTION_FORBIDDEN.
	]]

	if InCombatLockdown() then
		if not vendPending then
			vendPending = true
			PrintVendMessage(L["AUTO_VEND_COMBAT_DEFERRED"])
		end
		return
	end

	StartPass()
end

function ns:OnMerchantClosed()
	--[[
	    Closing ends the visit, so bump first: every timer the pass left pending
	    carries the old generation and retires here rather than waking up inside
	    the next visit. The flush below captures the bumped value, so it still
	    runs unless a new visit has begun by the time it fires.
	]]

	visitGeneration = visitGeneration + 1

	isSelling = false
	vendPending = false
	wipe(sellQueue)

	--[[
	    Final confirmation, deferred so the last sells have time to leave their
	    slots. A pass that hit the retry cap, or whose last sells landed after the
	    final re-scan, can still have entries in pendingSales; reading those slots
	    the instant the window closes would check them before the bags update and
	    drop real sales from the count. A dead merchant's never-sold items are
	    still in their slots, so they confirm nothing and stay silent. The
	    generation check drops this flush when a new visit has already begun.
	]]
	local generation = visitGeneration
	C_Timer.After(CLOSE_CONFIRM_SECONDS, function()
		if generation ~= visitGeneration then
			return
		end

		ConfirmSales()

		--[[
		    The per-visit summary prints one line whenever anything sold, under
		    both chat reports: Summary in Chat shows it alone, and Every Sale in
		    Chat shows it first, with the per-item lines held until now and
		    printed beneath it, so the visit reads as one block, total on top.
		    This deferred flush is the flush point. Routed through
		    PrintVendMessage so No Chat Report silences it like all other vend
		    output.
		]]
		if summaryCount > 0 then
			local message
			if summaryCount == 1 then
				message = string.format(L["SOLD_SUMMARY_ONE_ITEM"], ns:FormatCurrency(summaryValue))
			elseif summarySlots == 1 then
				message = string.format(
					L["SOLD_SUMMARY_ONE_SLOT"],
					ns:FormatCommaNumber(summaryCount),
					ns:FormatCurrency(summaryValue)
				)
			else
				message = string.format(
					L["SOLD_SUMMARY"],
					ns:FormatCommaNumber(summaryCount),
					ns:FormatCommaNumber(summarySlots),
					ns:FormatCurrency(summaryValue)
				)
			end
			--[[
			    The first summary of the session says how to skip the next visit
			    (see ns:VendAtMerchant). No Chat Report prints nothing, so it
			    doesn't use the hint up.
			]]
			if not shiftHintShown and ns.db and ns.db.profile.autoVendMessagesEnabled then
				shiftHintShown = true
				message = message .. " " .. L["AUTO_VEND_SHIFT_HINT"]
			end
			PrintVendMessage(message)
			if not (ns.db and ns.db.profile.autoVendSummaryEnabled) then
				for _, line in ipairs(saleLines) do
					PrintVendMessage(line)
				end
			end
		end
		wipe(saleLines)
		summaryCount = 0
		summarySlots = 0
		summaryValue = 0
		wipe(pendingSales)

		--[[
		    Bag-space warnings are suppressed while the merchant window is open
		    (see ProcessBagUpdate in Core), since selling churns free slots.
		    Re-check here so the warning reflects where the bags landed after this
		    visit.
		]]
		ns:CheckBagsFullNudge()
	end)
end

--[[
    Called from Core's PLAYER_REGEN_ENABLED handler. Selling is deferred while in
    combat (UseContainerItem is protected), so once combat ends we resume the
    deferred pass -- but only if the merchant window is still open. Runs on every
    combat end, so the vendPending guard keeps it free when nothing is waiting.

    A pass, not a visit: the merchant window never closed, so the sales already
    attempted are still this visit's and are still owed an announcement.
]]
function ns:ResumeDeferredVend()
	if not vendPending then
		return
	end
	vendPending = false

	if ns.db and ns.db.profile.autoVendEnabled and MerchantFrame and MerchantFrame:IsShown() then
		StartPass()
	end
end
