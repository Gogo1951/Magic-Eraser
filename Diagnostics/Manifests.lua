local ADDON_NAME, ns = ...

-- luacheck: read globals TooltipDataProcessor

local GetClientHeader = ns.GetDiagnosticClientHeader
local CountKeys = ns.CountDiagnosticKeys
local TooltipLines = ns.DiagnosticTooltipLines

--------------------------------------------------------------------------------
-- API Endpoints
--------------------------------------------------------------------------------

--[[
    Existence and shape checks only: read-only, no side effects, no protected
    calls. One row per API Magic Eraser actually calls or guards, wherever it
    lives -- nothing incidental, and nothing the add-on does not use.

    Every modern/legacy pair the add-on still picks between is listed as both
    halves: the default bags' redraw that Tint Junk hooks (the global
    ContainerFrame_Update, or each frame's UpdateItems and EnumerateValidItems),
    the default bank's (BankFrameItemButton_Update, or the bank panel buttons'
    Refresh), the list bindings' hovered-item read (TooltipUtil.GetDisplayedItem or
    GameTooltip:GetItem, picked by ns.GetDisplayedItem in Features/Utilities.lua),
    and the crafted check's slot read (C_TooltipInfo.GetBagItem, or the hidden
    scan tooltip's SetBagItem, picked by ns.GetSlotTooltipLines there). The scan
    tooltip is probed through the GameTooltip methods it inherits, so the check
    creates nothing. What only the Diagnostics kit calls, Validate Data's reads
    included, is the kit's own rows, listed after these.
    A FAIL on one half is the report working rather than a defect: the pair is
    what tells a bug report which branch that client actually took. Reading the
    bags pair as PASS legacy plus FAIL modern is how you know ContainerFrame_Update
    is the live path there. Never drop the half that fails on the client in
    front of you -- that is the half carrying the answer.
]]
ns.DIAGNOSTIC_API_CHECKS = {
	-- { label, testFunction }
	{
		"C_AddOns.GetAddOnMetadata",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetAddOnMetadata) == "function"
		end,
	},
	-- Tint Junk asks it which bag add-ons are loaded before hooking each one.
	{
		"C_AddOns.IsAddOnLoaded",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.IsAddOnLoaded) == "function"
		end,
	},
	{
		"C_Seasons.GetActiveSeason",
		function()
			return type(C_Seasons) == "table" and type(C_Seasons.GetActiveSeason) == "function"
		end,
	},
	{
		"Enum.SeasonID.SeasonOfDiscovery",
		function()
			return type(Enum) == "table" and type(Enum.SeasonID) == "table" and Enum.SeasonID.SeasonOfDiscovery ~= nil
		end,
	},
	{
		"Settings.OpenToCategory",
		function()
			return type(Settings) == "table" and type(Settings.OpenToCategory) == "function"
		end,
	},
	--[[
	    The three routes ns:OpenKeyBindings tries for the Set Key button, in its
	    order, each with what it needs: the category id; the Settings panel's
	    category list and its GetAllCategories; the legacy KeyBindingFrame and
	    ShowUIPanel. One route passing whole is enough; the report says which one
	    this client has.
	]]
	{
		"Settings.KEYBINDINGS_CATEGORY_ID",
		function()
			return type(Settings) == "table" and Settings.KEYBINDINGS_CATEGORY_ID ~= nil
		end,
	},
	{
		"SettingsPanel.GetCategoryList",
		function()
			return type(SettingsPanel) == "table" and type(SettingsPanel.GetCategoryList) == "function"
		end,
	},
	{
		"SettingsPanel category list GetAllCategories",
		function()
			if not (type(SettingsPanel) == "table" and type(SettingsPanel.GetCategoryList) == "function") then
				return false
			end
			local ok, list = pcall(SettingsPanel.GetCategoryList, SettingsPanel)
			return ok and type(list) == "table" and type(list.GetAllCategories) == "function"
		end,
	},
	{
		"KeyBindingFrame_LoadUI (legacy)",
		function()
			return type(KeyBindingFrame_LoadUI) == "function" or type(KeyBindingFrame) == "table"
		end,
	},
	{
		"ShowUIPanel (legacy)",
		function()
			return type(ShowUIPanel) == "function"
		end,
	},
	{
		"GetBindingKey",
		function()
			return type(GetBindingKey) == "function"
		end,
	},
	{
		"GetBindingText (guarded)",
		function()
			return type(GetBindingText) == "function"
		end,
	},
	{
		"C_Container.GetContainerNumSlots",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerNumSlots) == "function"
		end,
	},
	{
		"C_Container.GetContainerItemInfo",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerItemInfo) == "function"
		end,
	},
	{
		"C_Container.PickupContainerItem",
		function()
			return type(C_Container) == "table" and type(C_Container.PickupContainerItem) == "function"
		end,
	},
	{
		"C_Container.UseContainerItem",
		function()
			return type(C_Container) == "table" and type(C_Container.UseContainerItem) == "function"
		end,
	},
	{
		"C_Container.GetContainerNumFreeSlots",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerNumFreeSlots) == "function"
		end,
	},
	{
		"C_QuestLog.IsQuestFlaggedCompleted",
		function()
			return type(C_QuestLog) == "table" and type(C_QuestLog.IsQuestFlaggedCompleted) == "function"
		end,
	},
	-- The quest-starter gate compares race and class masks with it.
	{
		"bit.band",
		function()
			return type(bit) == "table" and type(bit.band) == "function"
		end,
	},
	{
		"C_Item.RequestLoadItemDataByID",
		function()
			return type(C_Item) == "table" and type(C_Item.RequestLoadItemDataByID) == "function"
		end,
	},
	{
		"C_Item.DoesItemExistByID",
		function()
			return type(C_Item) == "table" and type(C_Item.DoesItemExistByID) == "function"
		end,
	},
	{
		"C_Item.GetItemInfo",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemInfo) == "function"
		end,
	},
	{
		"C_Item.GetItemInfoInstant",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemInfoInstant) == "function"
		end,
	},
	{
		"C_Item.GetItemQualityColor",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemQualityColor) == "function"
		end,
	},
	--[[
	    The white-gear rule's reads. The stat read goes through ns.GetItemStats,
	    so a client needs either C_Item.GetItemStats or the legacy GetItemStats
	    row below, or it never erases white gear.
	]]
	{
		"C_Item.GetItemSpell",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemSpell) == "function"
		end,
	},
	{
		"C_Item.GetItemStats",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemStats) == "function"
		end,
	},
	{
		"GetItemStats (legacy)",
		function()
			return type(GetItemStats) == "function"
		end,
	},
	--[[
	    The crafted check's bag-slot read (ns.GetSlotTooltipLines): the
	    C_TooltipInfo getters, or the scan tooltip's SetBagItem, plus the
	    inventory-slot route the main bank window takes on Classic Era and TBC
	    Anniversary. ITEM_CREATED_BY is the client's own <Made by %s> line;
	    without it every white weapon and armor piece is kept.
	]]
	{
		"C_TooltipInfo.GetBagItem",
		function()
			return type(C_TooltipInfo) == "table" and type(C_TooltipInfo.GetBagItem) == "function"
		end,
	},
	{
		"C_TooltipInfo.GetInventoryItem",
		function()
			return type(C_TooltipInfo) == "table" and type(C_TooltipInfo.GetInventoryItem) == "function"
		end,
	},
	{
		"Hidden scan tooltip SetBagItem (legacy)",
		function()
			return type(GameTooltip) == "table"
				and type(GameTooltip.SetBagItem) == "function"
				and type(GameTooltip.SetInventoryItem) == "function"
		end,
	},
	{
		"BankButtonIDToInvSlotID (legacy)",
		function()
			return type(BankButtonIDToInvSlotID) == "function"
		end,
	},
	{
		"ITEM_CREATED_BY",
		function()
			return type(ITEM_CREATED_BY) == "string" and ITEM_CREATED_BY:find("%s", 1, true) ~= nil
		end,
	},
	--[[
	    The known-item check's reads (Features/Known-Items.lua): the client's own
	    lines that say a copy is soulbound, known, still tradeable or still
	    refundable, and a pet's collected count. Without the first four every
	    known recipe, toy, mount and pet is kept. The Toy Box and Mount Journal
	    calls are asked only on WoW Forever (ns.HAS_COLLECTIONS).
	]]
	{
		"ITEM_SOULBOUND",
		function()
			return type(ITEM_SOULBOUND) == "string"
		end,
	},
	{
		"ITEM_SPELL_KNOWN",
		function()
			return type(ITEM_SPELL_KNOWN) == "string"
		end,
	},
	{
		"BIND_TRADE_TIME_REMAINING",
		function()
			return type(BIND_TRADE_TIME_REMAINING) == "string" and BIND_TRADE_TIME_REMAINING:find("%%%d?%$?s") ~= nil
		end,
	},
	{
		"REFUND_TIME_REMAINING",
		function()
			return type(REFUND_TIME_REMAINING) == "string" and REFUND_TIME_REMAINING:find("%%%d?%$?s") ~= nil
		end,
	},
	{
		"ITEM_PET_KNOWN",
		function()
			return type(ITEM_PET_KNOWN) == "string" and ITEM_PET_KNOWN:find("%%%d?%$?d") ~= nil
		end,
	},
	{
		"GetServerTime and date (holiday toys)",
		function()
			return type(GetServerTime) == "function" and type(date) == "function"
		end,
	},
	{
		"PlayerHasToy",
		function()
			return type(PlayerHasToy) == "function"
		end,
	},
	{
		"C_MountJournal.GetMountFromItem",
		function()
			return type(C_MountJournal) == "table" and type(C_MountJournal.GetMountFromItem) == "function"
		end,
	},
	{
		"C_MountJournal.GetMountInfoByID",
		function()
			return type(C_MountJournal) == "table" and type(C_MountJournal.GetMountInfoByID) == "function"
		end,
	},
	{
		"GetCursorInfo",
		function()
			return type(GetCursorInfo) == "function"
		end,
	},
	{
		"CursorHasItem",
		function()
			return type(CursorHasItem) == "function"
		end,
	},
	{
		"ClearCursor",
		function()
			return type(ClearCursor) == "function"
		end,
	},
	{
		"DeleteCursorItem",
		function()
			return type(DeleteCursorItem) == "function"
		end,
	},
	{
		"StaticPopup_Show",
		function()
			return type(StaticPopup_Show) == "function"
		end,
	},
	{
		"StaticPopup_FindVisible",
		function()
			return type(StaticPopup_FindVisible) == "function"
		end,
	},
	--[[
	    Manual Delete Assistance reads two client strings and calls four methods on
	    the delete dialog. A client missing any of them leaves the feature silently
	    inert -- the prompt still asks for the typed word -- so each is a row here
	    and the report says which one was absent. StaticPopup1 is a global frame,
	    so the probe needs no dialog open.
	]]
	{
		"DELETE_GOOD_ITEM",
		function()
			return type(DELETE_GOOD_ITEM) == "string"
		end,
	},
	{
		"DELETE_ITEM_CONFIRM_STRING",
		function()
			return type(DELETE_ITEM_CONFIRM_STRING) == "string"
		end,
	},
	{
		"StaticPopup1.GetEditBox",
		function()
			return type(StaticPopup1) == "table" and type(StaticPopup1.GetEditBox) == "function"
		end,
	},
	{
		"StaticPopup1.GetButton1",
		function()
			return type(StaticPopup1) == "table" and type(StaticPopup1.GetButton1) == "function"
		end,
	},
	{
		"StaticPopup1.GetTextFontString",
		function()
			return type(StaticPopup1) == "table" and type(StaticPopup1.GetTextFontString) == "function"
		end,
	},
	{
		"StaticPopup1.Resize",
		function()
			return type(StaticPopup1) == "table" and type(StaticPopup1.Resize) == "function"
		end,
	},
	{
		"ContainerFrame1.UpdateItems and EnumerateValidItems (modern bags)",
		function()
			return type(ContainerFrame1) == "table"
				and type(ContainerFrame1.UpdateItems) == "function"
				and type(ContainerFrame1.EnumerateValidItems) == "function"
		end,
	},
	{
		"ContainerFrameCombinedBags.UpdateItems (modern combined bag)",
		function()
			return type(ContainerFrameCombinedBags) == "table"
				and type(ContainerFrameCombinedBags.UpdateItems) == "function"
				and type(ContainerFrameCombinedBags.EnumerateValidItems) == "function"
		end,
	},
	{
		"ContainerFrame_Update (legacy bags)",
		function()
			return type(ContainerFrame_Update) == "function"
		end,
	},
	{
		"CamelotBankPanelItemButtonMixin.Refresh (modern bank)",
		function()
			return type(CamelotBankPanelItemButtonMixin) == "table"
				and type(CamelotBankPanelItemButtonMixin.Refresh) == "function"
		end,
	},
	{
		"BankFrameItemButton_Update (legacy bank)",
		function()
			return type(BankFrameItemButton_Update) == "function"
		end,
	},
	{
		"TooltipUtil.GetDisplayedItem",
		function()
			return type(TooltipUtil) == "table" and type(TooltipUtil.GetDisplayedItem) == "function"
		end,
	},
	{
		"GameTooltip.GetItem (legacy)",
		function()
			return type(GameTooltip) == "table" and type(GameTooltip.GetItem) == "function"
		end,
	},
	-- The eraser sorts arrows and bullets last by this item class, falling back to 6 where the client lacks it.
	{
		"Enum.ItemClass.Projectile (else 6)",
		function()
			return type(Enum) == "table" and type(Enum.ItemClass) == "table" and Enum.ItemClass.Projectile ~= nil
		end,
	},
	{
		"Enum.BagIndex.ReagentBag",
		function()
			return type(Enum) == "table" and type(Enum.BagIndex) == "table" and Enum.BagIndex.ReagentBag ~= nil
		end,
	},
	{
		"Enum.BagIndex.CharacterBankTab_1",
		function()
			return type(Enum) == "table" and type(Enum.BagIndex) == "table" and Enum.BagIndex.CharacterBankTab_1 ~= nil
		end,
	},
	{
		"BANK_CONTAINER (legacy)",
		function()
			return type(BANK_CONTAINER) == "number"
		end,
	},
	{
		"InCombatLockdown",
		function()
			return type(InCombatLockdown) == "function"
		end,
	},
	--[[
	    The mini-map menu's reads (Features/Minimap-Menu.lua and Menu-Kit.lua):
	    the cursor position that keeps it open while hovered, the tooltip an item
	    row shows, the Escape list it joins, and the Shift key the button's
	    clicks and Auto-Vend's skip read. Without the cursor read the menu closes
	    the moment it opens.
	]]
	{
		"GetCursorPosition",
		function()
			return type(GetCursorPosition) == "function"
		end,
	},
	{
		"GameTooltip.SetItemByID",
		function()
			return type(GameTooltip) == "table" and type(GameTooltip.SetItemByID) == "function"
		end,
	},
	{
		"UISpecialFrames",
		function()
			return type(UISpecialFrames) == "table"
		end,
	},
	{
		"IsShiftKeyDown",
		function()
			return type(IsShiftKeyDown) == "function"
		end,
	},
	--[[
	    The item tooltips' two routes, picked by Tooltip-Kit at login: the
	    tooltip-data post-call where GameTooltip has no OnTooltipSetItem script
	    (its bag check reads the slot's GetBagID), else a hook on
	    GameTooltip:SetBagItem that reads the slot's item. Missing both, no
	    tooltip ever gets a block. Like the pairs above, one half failing is the
	    report naming the route.
	]]
	{
		"TooltipDataProcessor.AddTooltipPostCall",
		function()
			return type(TooltipDataProcessor) == "table" and type(TooltipDataProcessor.AddTooltipPostCall) == "function"
		end,
	},
	{
		"Enum.TooltipDataType.Item",
		function()
			return type(Enum) == "table" and type(Enum.TooltipDataType) == "table" and Enum.TooltipDataType.Item ~= nil
		end,
	},
	{
		"GameTooltip OnTooltipSetItem script (legacy)",
		function()
			if not (type(GameTooltip) == "table" and type(GameTooltip.HasScript) == "function") then
				return false
			end
			return GameTooltip:HasScript("OnTooltipSetItem") and true or false
		end,
	},
	{
		"GameTooltip.SetBagItem (legacy)",
		function()
			return type(GameTooltip) == "table" and type(GameTooltip.SetBagItem) == "function"
		end,
	},
	{
		"C_Container.GetContainerItemID",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerItemID) == "function"
		end,
	},
	{
		"C_Container.GetContainerItemLink",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerItemLink) == "function"
		end,
	},
	--[[
	    Auto-Repair's reads and its one call: whether this merchant repairs,
	    the cost of fixing everything, and your money to cover it. Missing any,
	    a merchant visit repairs nothing and says nothing.
	]]
	{
		"CanMerchantRepair",
		function()
			return type(CanMerchantRepair) == "function"
		end,
	},
	{
		"GetRepairAllCost",
		function()
			return type(GetRepairAllCost) == "function"
		end,
	},
	{
		"RepairAllItems",
		function()
			return type(RepairAllItems) == "function"
		end,
	},
	{
		"GetMoney",
		function()
			return type(GetMoney) == "function"
		end,
	},
	--[[
	    Auto-Vend and the bag-space warning read whether these windows are open,
	    and a window a client names differently reads as closed, so the feature
	    waiting on it never runs. The bank needs no row: Bank Retrieval, the
	    bank tints and the warning's hold read BANKFRAME_OPENED and
	    BANKFRAME_CLOSED through ns:IsBankOpen instead of BankFrame.
	]]
	{
		"MerchantFrame",
		function()
			return type(MerchantFrame) == "table" and type(MerchantFrame.IsShown) == "function"
		end,
	},
	{
		"MailFrame",
		function()
			return type(MailFrame) == "table" and type(MailFrame.IsShown) == "function"
		end,
	},
	-- The Erase Lowest window docks beside LootFrame and shows only while it is.
	{
		"LootFrame",
		function()
			return type(LootFrame) == "table" and type(LootFrame.IsShown) == "function"
		end,
	},
	{
		"C_Timer.After",
		function()
			return type(C_Timer) == "table" and type(C_Timer.After) == "function"
		end,
	},
	{
		"GetCVar",
		function()
			return type(GetCVar) == "function"
		end,
	},
}

--------------------------------------------------------------------------------
-- Eraser Context
--------------------------------------------------------------------------------

--[[
    The probes read feature state through the read-only accessors in the
    feature files (ns:GetScanRetryState and the like), so a report shows the
    exact values the features act on rather than a copy of their logic.
]]

-- The add-on's own example reports, appended to the shared Event Log intro.
ns.DIAGNOSTIC_EVENT_EXAMPLES = "Best for 'nothing gets erased' or 'Auto-Vend didn't sell' reports."

local function OnOff(value)
	return value and "on" or "off"
end

--[[
    The binding names Bindings.xml declares, so the report says whether a key
    press can reach the eraser or the lists at all.
]]
local BINDING_NAMES = {
	"MAGICERASER_ERASE",
	"MAGICERASER_ADD_TO_IGNORE_LIST",
	"MAGICERASER_ADD_TO_ERASE_LIST",
}

--[[
    The bag add-ons Tint Junk has an adapter for, by folder, mirroring
    TINT_ADAPTERS in Features/Tint-Junk.lua, where each adapter is named after
    its folder. One loaded but not hooked is a window the tint never reaches;
    ElvUI with its own bags turned off reads that way on purpose, since the
    default bags are then the ones on screen.
]]
local TINT_BAG_ADDONS = { "Baganator", "Bagnon", "Bagnonium", "AdiBags", "BetterBags", "ArkInventory", "ElvUI" }

local function BagAddOnsReadout()
	if not (type(C_AddOns) == "table" and type(C_AddOns.IsAddOnLoaded) == "function") then
		return "(C_AddOns.IsAddOnLoaded MISSING)"
	end
	local hooked = {}
	for _, name in ipairs(ns:GetTintAdapterNames()) do
		hooked[name] = true
	end
	local parts = {}
	for _, folder in ipairs(TINT_BAG_ADDONS) do
		if C_AddOns.IsAddOnLoaded(folder) then
			parts[#parts + 1] = folder .. (hooked[folder] and " (hooked)" or " (not hooked)")
		end
	end
	return parts[1] and table.concat(parts, ", ") or "none"
end

--[[
    One walk over some containers through the verdict every feature shares
    (ns:IsIgnored, then ns:GetItemDeleteReason), tallying each stack the way
    the features would see it: protected by a list, still loading its item
    info (every scan skips these and retries a bounded number of times),
    flagged by reason, flagged but passed over by the eraser and the junk tint
    because the game won't destroy it or it is over the value cap (Auto-Vend
    and Bank Retrieval mind neither), and flagged with or without a vendor
    price (Auto-Vend sells only what has one). Read only: nothing is requested.
]]
local function TallyContainers(containers)
	local tally = {
		stacks = 0,
		protected = 0,
		loading = 0,
		flagged = 0,
		overCap = 0,
		undestroyable = 0,
		sellable = 0,
		sellValue = 0,
		noPrice = 0,
		reasons = {},
	}
	for _, bag in ipairs(containers) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.hyperlink then
				tally.stacks = tally.stacks + 1
				local name, _, rarity, _, _, _, _, _, _, _, sellPrice = C_Item.GetItemInfo(info.hyperlink)
				local isProtected = ns:IsIgnored(info.itemID)
				local reason = name
					and not isProtected
					and ns:GetItemDeleteReason(info.itemID, rarity, sellPrice, bag, slot)
				local value = (sellPrice or 0) * (info.stackCount or 1)
				if isProtected then
					tally.protected = tally.protected + 1
				elseif not name then
					tally.loading = tally.loading + 1
				elseif reason then
					tally.flagged = tally.flagged + 1
					tally.reasons[reason] = (tally.reasons[reason] or 0) + 1
					if (ns.UNDESTROYABLE_ITEMS or {})[info.itemID] then
						tally.undestroyable = tally.undestroyable + 1
					elseif ns:IsOverValueCap(value, reason) then
						tally.overCap = tally.overCap + 1
					end
					if (sellPrice or 0) > 0 then
						tally.sellable = tally.sellable + 1
						tally.sellValue = tally.sellValue + value
					else
						tally.noPrice = tally.noPrice + 1
					end
				end
			end
		end
	end
	return tally
end

--[[
    The crafted check's input for every white weapon and armor piece in some
    containers, read through the same slot reader (ns.GetSlotTooltipLines) and
    pattern the check uses, protected per slot as the check is: how many carry
    the <Made by> line, and how many slots gave back no tooltip at all. A white
    the white-gear rule takes is kept while its slot reads as unreadable, and
    kept while crafted unless the crafted kind is on.
]]
local ITEM_CLASS_WEAPON = 2
local ITEM_CLASS_ARMOR = 4

local function HasCraftedLine(lines, pattern)
	for _, line in ipairs(lines) do
		if line:find(pattern) then
			return true
		end
	end
	return false
end

local function TallyCraftedSlots(containers)
	local tally = { whites = 0, crafted = 0, unreadable = 0 }
	local pattern = ns:GetCraftedLinePattern()
	for _, bag in ipairs(containers) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			local classId = info and info.quality == 1 and select(6, C_Item.GetItemInfoInstant(info.itemID))
			if classId == ITEM_CLASS_WEAPON or classId == ITEM_CLASS_ARMOR then
				tally.whites = tally.whites + 1
				local isRead, lines = pcall(ns.GetSlotTooltipLines, bag, slot)
				if not (isRead and type(lines) == "table" and lines[1] and lines[1] ~= "") then
					tally.unreadable = tally.unreadable + 1
				elseif pattern and HasCraftedLine(lines, pattern) then
					tally.crafted = tally.crafted + 1
				end
			end
		end
	end
	return tally
end

local function CraftedSlotsLine(label, tally)
	return string.format(
		"%s: %d (%d crafted, %d with an unreadable slot tooltip)",
		label,
		tally.whites,
		tally.crafted,
		tally.unreadable
	)
end

--[[
    The route Tooltip-Kit takes for the item tooltips, read the way its
    UsesTooltipData picks one at login (Features/Tooltip-Kit.lua): tooltip data
    where GameTooltip has no OnTooltipSetItem script, else the SetBagItem hook.
    NONE means no carried item ever shows a block, whatever the switch says.
]]
local function ItemTooltipRoute()
	if type(GameTooltip) ~= "table" then
		return "NONE (no GameTooltip)"
	end
	local hasScript = GameTooltip.HasScript and GameTooltip:HasScript("OnTooltipSetItem")
	if
		type(TooltipDataProcessor) == "table"
		and type(TooltipDataProcessor.AddTooltipPostCall) == "function"
		and type(Enum) == "table"
		and Enum.TooltipDataType ~= nil
		and not hasScript
	then
		return "tooltip data (TooltipDataProcessor)"
	end
	if GameTooltip.SetBagItem then
		return "bag slot hook (GameTooltip:SetBagItem)"
	end
	return "NONE (no route, so no block shows)"
end

--[[
    The two checks Skip Typing DELETE makes a frame after the game asks
    (CursorItemQualifies and FillDeletePrompt in Features/Manual-Delete.lua),
    read live: which typed-word prompt is up, and what the cursor holds with
    its vendor price. Run with the prompt still open, it says why it wasn't
    cleared.
]]
local DELETE_PROMPTS = { "DELETE_GOOD_ITEM", "DELETE_GOOD_QUEST_ITEM" }

local function DeletePromptReadout()
	local open = "none"
	for _, which in ipairs(DELETE_PROMPTS) do
		if type(StaticPopup_FindVisible) == "function" and StaticPopup_FindVisible(which) then
			open = which
		end
	end
	local cursorType, cursorItemId = GetCursorInfo()
	local cursor = tostring(cursorType or "nothing")
	if cursorType == "item" and cursorItemId then
		local sellPrice = select(11, C_Item.GetItemInfo(cursorItemId))
		cursor = string.format("item %s, vendor price %s", tostring(cursorItemId), tostring(sellPrice or "not loaded"))
	end
	return string.format("open now %s, cursor holds %s", open, cursor)
end

-- The flagged count per reason, in the Erasing panel's order with Erase List entries first.
local function ReasonBreakdown(tally)
	local parts = { "manual=" .. (tally.reasons.manual or 0) }
	for _, kind in ipairs(ns.ERASE_KINDS) do
		parts[#parts + 1] = kind[1] .. "=" .. (tally.reasons[kind[1]] or 0)
	end
	return table.concat(parts, ", ")
end

--[[
    Whether the known-item check can judge anything, by the same reads
    GetKnownSlotState makes (Features/Known-Items.lua): missing any one, every
    known recipe, toy, mount and pet reads as unreadable and is kept. Toys,
    mounts and pets are judged only where the client has collections.
]]
local function KnownItemReadout()
	local missing = {}
	for _, constant in ipairs({ "ITEM_SOULBOUND", "ITEM_SPELL_KNOWN" }) do
		if not _G[constant] then
			missing[#missing + 1] = constant
		end
	end
	for _, constant in ipairs({ "BIND_TRADE_TIME_REMAINING", "REFUND_TIME_REMAINING" }) do
		if not ns.BuildLinePattern(_G[constant], ".+") then
			missing[#missing + 1] = constant
		end
	end
	return string.format(
		"client strings %s, judges %s",
		missing[1] and ("MISSING " .. table.concat(missing, ", ") .. " (every known item is kept)") or "present",
		ns.HAS_COLLECTIONS and "recipes, toys, mounts and pets" or "recipes only"
	)
end

--[[
    The day the holiday toy rule reads and what it makes of each holiday
    (IsHolidayRunning in Features/Junk-Rules.lua). A toy is kept while its
    holiday runs, and one whose holiday has no dates is always kept.
]]
local function HolidayReadout()
	if not (type(GetServerTime) == "function" and type(date) == "function") then
		return "(GetServerTime or date MISSING)"
	end
	local holidays = {}
	for holiday in pairs(ns.HOLIDAY_DATES or {}) do
		holidays[#holidays + 1] = holiday
	end
	table.sort(holidays)
	for index, holiday in ipairs(holidays) do
		holidays[index] = holiday .. (ns:IsHolidayRunning(holiday) and " running" or " over")
	end
	return string.format(
		"today %s; %s",
		date("%Y-%m-%d", GetServerTime()),
		holidays[1] and table.concat(holidays, ", ") or "NO DATES (every untimed holiday toy is kept)"
	)
end

--[[
    The state most likely to explain a "nothing gets erased" report: the player
    context the rules read (level, combat, and the race and class bits the
    quest-starter gate compares), the profile every switch is read from, every
    switch that can quiet a feature, the route the item tooltips hook in by,
    whether the white-gear rule has its two reads, the crafted check its
    pattern and the known-item check its strings, which holidays the holiday
    toy rule sees running, the key bindings, which bag windows the junk tint hooked, how many
    buttons it has drawn and which loaded bag add-ons it didn't hook, where
    /eraser goes, what Skip Typing DELETE sees, what the bags hold by verdict,
    the crafted check's reading of every white weapon and armor piece, the
    sizes of the curated databases, and the item the eraser would act on right
    now. A race or class bit of 0 is one the add-on doesn't know: such a race
    is gated by its faction's side bits, or not at all when the faction reads
    nothing, and such a class is never gated. Existence/value reads only. The
    candidate's link has its pipes escaped so it pastes as plain text rather
    than a clickable swatch.
]]
function ns:BuildEraserContextReport()
	local lines = { GetClientHeader(), "" }

	local _, class = UnitClass("player")
	local _, race = UnitRace("player")
	lines[#lines + 1] = string.format(
		"Player: %s %s (%s) level %d, rules level %d, in combat: %s",
		tostring(race),
		tostring(class),
		tostring(UnitFactionGroup("player")),
		UnitLevel("player") or 0,
		ns:GetJunkRulesLevel(),
		tostring(InCombatLockdown() and true or false)
	)
	local raceBit, classBit, sideBits = ns:GetPlayerQuestBits()
	local raceText = tostring(raceBit)
	if raceBit == 0 then
		raceText = sideBits and ("0 (UNKNOWN, gated by side " .. sideBits .. ")") or "0 (UNKNOWN, ungated)"
	end
	lines[#lines + 1] = string.format(
		"Quest gates: race bit %s, class bit %s",
		raceText,
		classBit == 0 and "0 (UNKNOWN, ungated)" or tostring(classBit)
	)

	local profile = ns.db and ns.db.profile
	if profile then
		lines[#lines + 1] = "Profile: " .. tostring(ns.db:GetCurrentProfile())
		local kinds = {}
		for _, kind in ipairs(ns.ERASE_KINDS) do
			kinds[#kinds + 1] = kind[1] .. "=" .. OnOff(ns:IsJunkKind(kind[1]))
		end
		lines[#lines + 1] = "Switches:"
		lines[#lines + 1] = "  Welcome message: " .. OnOff(profile.showWelcome)
		lines[#lines + 1] = "  Junk kinds: " .. table.concat(kinds, ", ")
		lines[#lines + 1] = string.format(
			"  Maximum value to erase: %s (%d gold)",
			OnOff(profile.valueCapEnabled),
			ns:GetValueCapGold()
		)
		lines[#lines + 1] = "  Erase confirmation: " .. OnOff(profile.eraseConfirmEnabled)
		local tint = profile.tintColor
		lines[#lines + 1] = string.format(
			"  Tint junk: %s (r %.2f, g %.2f, b %.2f, a %.2f)",
			OnOff(profile.tintJunkEnabled),
			tint.r,
			tint.g,
			tint.b,
			tint.a
		)
		lines[#lines + 1] = "  Quest item alerts: " .. OnOff(profile.questAlertsEnabled)
		lines[#lines + 1] =
			string.format("  Item tooltips: %s, through %s", OnOff(profile.tooltipsEnabled), ItemTooltipRoute())
		lines[#lines + 1] = string.format(
			"  Manual Delete: auto-fill %s, no-value only %s",
			OnOff(profile.manualDeleteAutoFillEnabled),
			OnOff(profile.manualDeleteNoValueOnly)
		)
	else
		lines[#lines + 1] = "Switches: (database not loaded)"
	end
	-- Missing either read, the white-gear rule keeps every white item.
	lines[#lines + 1] = string.format(
		"White-gear rule reads: GetItemSpell %s, GetItemStats %s",
		type(C_Item.GetItemSpell) == "function" and "present" or "MISSING",
		type(ns.GetItemStats) == "function" and "present" or "MISSING"
	)
	lines[#lines + 1] = "Crafted check pattern: " .. (ns:GetCraftedLinePattern() or "MISSING (every white is kept)")
	lines[#lines + 1] = "Known-item check: " .. KnownItemReadout()
	lines[#lines + 1] = "Holidays: " .. HolidayReadout()

	lines[#lines + 1] = "Key bindings:"
	for _, bindingName in ipairs(BINDING_NAMES) do
		lines[#lines + 1] = string.format("  %s: %s", bindingName, tostring(GetBindingKey(bindingName) or "not bound"))
	end
	local tintAdapters = ns:GetTintAdapterNames()
	lines[#lines + 1] = "Tint hooks: " .. (tintAdapters[1] and table.concat(tintAdapters, ", ") or "none installed")
	-- None drawn with a bag open means the hook never fired.
	lines[#lines + 1] = string.format("Tint buttons: %d drawn, %d tinted", ns:GetTintButtonCounts())
	lines[#lines + 1] = "Bag add-ons loaded: " .. BagAddOnsReadout()
	-- The route ns:OpenOptionsPanel takes for /eraser and the menu's Options row.
	local settingsRoute = type(Settings) == "table" and Settings.OpenToCategory and ns.generalCategoryID
	lines[#lines + 1] = string.format(
		"Options panel: category id %s, opened through %s",
		tostring(ns.generalCategoryID),
		settingsRoute and "Settings.OpenToCategory" or "AceConfigDialog:Open"
	)
	lines[#lines + 1] = string.format("Quest starters announced this session: %d", ns:CountAnnouncedQuestStarters())
	lines[#lines + 1] = "Manual Delete instruction pattern: "
		.. (ns:GetManualDeleteInstructionPattern() and "found" or "NIL")
	lines[#lines + 1] = "Delete prompt: " .. DeletePromptReadout()

	local bags = TallyContainers(ns.CARRIED_BAGS)
	local retries, maxRetries, retryPending = ns:GetScanRetryState()
	lines[#lines + 1] = string.format(
		"Bags: %d stacks; %d protected, %d still loading item data (retries %d of %d, retry pending %s)",
		bags.stacks,
		bags.protected,
		bags.loading,
		retries,
		maxRetries,
		retryPending and "yes" or "no"
	)
	lines[#lines + 1] = string.format(
		"  Flagged: %d (%s), %d of them over the value cap, %d the game won't destroy",
		bags.flagged,
		ReasonBreakdown(bags),
		bags.overCap,
		bags.undestroyable
	)
	lines[#lines + 1] = CraftedSlotsLine("  White weapons and armor", TallyCraftedSlots(ns.CARRIED_BAGS))

	--[[
	    Both scopes, because protection is additive: an unexpectedly skipped item
	    may be on either list, and the character's own list alone would not say so.
	]]
	lines[#lines + 1] = string.format(
		"Ignore list: character=%d, global=%d",
		CountKeys(ns:GetIgnoreList()),
		CountKeys(ns:GetGlobalIgnoreList())
	)
	--[[
	    Both scopes again, and the seed marker with them: "why is Fish Oil not on
	    my list" is answered by whether this character was ever seeded, which the
	    counts alone cannot say.
	]]
	lines[#lines + 1] = string.format(
		"Erase list: character=%d, global=%d, seeded=%s",
		CountKeys(ns:GetEraseList()),
		CountKeys(ns:GetGlobalEraseList()),
		tostring((ns.db and ns.db.char.eraseListSeeded) and true or false)
	)
	lines[#lines + 1] = string.format(
		"Databases: quest=%d, questStarting=%d, consumables=%d, meatFish=%d, ammo=%d, keepEquipment=%d, undestroyable=%d, holidayToys=%d",
		CountKeys(ns.ALLOWED_DELETE_QUEST_ITEMS),
		CountKeys(ns.ALLOWED_DELETE_QUEST_STARTING_ITEMS),
		CountKeys(ns.ALLOWED_DELETE_CONSUMABLES),
		CountKeys(ns.ALLOWED_DELETE_MEAT_FISH),
		CountKeys(ns.ALLOWED_DELETE_AMMO),
		CountKeys(ns.KEEP_EQUIPMENT),
		CountKeys(ns.UNDESTROYABLE_ITEMS),
		CountKeys(ns.HOLIDAY_TOYS)
	)
	-- Seed data only. Nothing filters on this at scan time; see ns.CLASS_REAGENTS.
	local reagents = ns.CLASS_REAGENTS and ns.CLASS_REAGENTS[class]
	lines[#lines + 1] = string.format("Class reagents (%s): %d", tostring(class), CountKeys(reagents))

	-- The same gates as the Erase Lowest window (Features/Loot-Make-Room.lua).
	local lootOpen = type(LootFrame) == "table" and LootFrame:IsShown() and true or false
	local lootWindow = _G[ADDON_NAME .. "LootMakeRoom"]
	local lootVerdict = "yes"
	if not ns.db then
		lootVerdict = "no (database not loaded)"
	elseif not lootOpen then
		lootVerdict = "no (loot window closed, or a loot add-on replaces it)"
	elseif InCombatLockdown() then
		lootVerdict = "no (in combat)"
	elseif lootWindow and lootWindow.dismissed then
		lootVerdict = "no (closed with its X)"
	elseif not ns:CountFreeBagSlots() then
		lootVerdict = "no (free bag slots unknown)"
	elseif ns:CountFreeBagSlots() > 0 then
		lootVerdict = "no (a bag slot is free)"
	elseif not ns:FindItemToDelete() then
		lootVerdict = "no (nothing to erase)"
	end
	lines[#lines + 1] = string.format(
		"Erase Lowest window: loot window open %s, window shown %s, would show now %s",
		lootOpen and "yes" or "no",
		(lootWindow and lootWindow:IsShown()) and "yes" or "no",
		lootVerdict
	)

	lines[#lines + 1] = ""
	local item = ns:FindItemToDelete()
	if item then
		lines[#lines + 1] = "Current erase candidate:"
		lines[#lines + 1] = "  link     = " .. (tostring(item.link):gsub("|", "||"))
		lines[#lines + 1] = string.format("  itemId   = %s", tostring(item.itemId))
		lines[#lines + 1] = string.format("  reason   = %s", tostring(item.deleteReason))
		lines[#lines + 1] = string.format("  value    = %d copper (x%d)", item.value or 0, item.count or 1)
		lines[#lines + 1] = string.format("  bag/slot = %s/%s", tostring(item.bag), tostring(item.slot))
		local tooltipLines, problem = TooltipLines("item", item.itemId)
		if problem then
			lines[#lines + 1] = "  tooltip  = (read failed: " .. (problem:gsub("|", "||")) .. ")"
		end
		for _, tooltipLine in ipairs(tooltipLines) do
			lines[#lines + 1] = "  tooltip  = " .. (tooltipLine:gsub("|", "||"))
		end
	else
		lines[#lines + 1] = "Current erase candidate: (none -- nothing flagged above that the eraser can take)"
	end

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Bag Items
--------------------------------------------------------------------------------

--[[
    One line per carried stack with the verdict every feature shares and the
    facts behind it, for "why won't it erase this" and "why did it erase that":
    the lists first, then the rules' reason (ns:GetRuleDeleteReason) and
    whether its kind is unchecked, else the data row or read that kept it.
    Quests print as done or not done, levels beside the rules level in the
    header. Read only: nothing is requested, so an item still loading says so.
]]
local function QuestState(questId)
	return string.format("%d %s", questId, ns:IsQuestCompleted(questId) and "done" or "not done")
end

local function QuestFacts(starterRow, questRow)
	local parts = {}
	if starterRow then
		parts[#parts + 1] = string.format(
			"starts quest %s (race mask %s, class mask %s)",
			QuestState(starterRow[1]),
			tostring(starterRow[2] or "none"),
			tostring(starterRow[3] or "none")
		)
	end
	if questRow then
		local states = {}
		for _, questId in ipairs(questRow) do
			states[#states + 1] = QuestState(questId)
		end
		parts[#parts + 1] = "junk once any of these quests is done: " .. table.concat(states, ", ")
	end
	return table.concat(parts, "; ")
end

-- reason is the rules' own, nil when they kept the item.
local function WhiteGearFacts(itemId, reason)
	if reason then
		return "white gear"
	elseif (ns.KEEP_EQUIPMENT or {})[itemId] then
		return "white gear on the always-keep list"
	end
	local verdict = ns:GetWhiteGearVerdict(itemId)
	if verdict == nil then
		return "white, its stats still loading"
	elseif verdict then
		return "white gear, its slot tooltip unreadable"
	end
	return "white, but not gear the white-gear rule takes"
end

-- The known-item check's kinds and answers (GetKnownSlotState in Features/Known-Items.lua), in words.
local KNOWN_KIND_TEXT = { knownRecipe = "recipe", knownCollectible = "toy, mount or pet" }
local KNOWN_STATE_TEXT = {
	spent = "already known and soulbound",
	notSoulbound = "not soulbound",
	notKnown = "soulbound, its tooltip doesn't say it's known",
	learnable = "a pet you can learn again",
	tradeable = "still tradeable to the group",
	refundable = "still refundable",
	unreadable = "its slot tooltip unreadable",
}

local function KnownItemFacts(itemId, sellPrice, kind, state)
	local facts = KNOWN_KIND_TEXT[kind] .. ", " .. KNOWN_STATE_TEXT[state]
	if (ns.UNDESTROYABLE_ITEMS or {})[itemId] then
		facts = facts .. ", the game won't destroy it"
		if (sellPrice or 0) == 0 then
			facts = facts .. " and no merchant buys it"
		end
	end
	return facts
end

-- What the rules read about an item, in the order they read it (GetRuleDeleteReason in Features/Junk-Rules.lua).
local function RuleFacts(itemId, rarity, sellPrice, reason, bag, slot)
	local knownKind, knownState = ns:GetKnownItemState(itemId, bag, slot)
	local starterRow = (ns.ALLOWED_DELETE_QUEST_STARTING_ITEMS or {})[itemId]
	local questRow = (ns.ALLOWED_DELETE_QUEST_ITEMS or {})[itemId]
	local meatFishRow = (ns.ALLOWED_DELETE_MEAT_FISH or {})[itemId]
	local consumableRow = (ns.ALLOWED_DELETE_CONSUMABLES or {})[itemId]
	local ammoRow = (ns.ALLOWED_DELETE_AMMO or {})[itemId]
	local holidayRow = (ns.HOLIDAY_TOYS or {})[itemId]
	if starterRow or questRow then
		return QuestFacts(starterRow, questRow)
	elseif meatFishRow then
		return "meat or fish, level " .. tostring(meatFishRow[1])
	elseif consumableRow then
		return string.format(
			"food or drink, use level %s%s",
			tostring(consumableRow[1]),
			consumableRow[2] and ", always kept" or ""
		)
	elseif ammoRow then
		return "ammo, next vendor tier at level " .. tostring(ammoRow[2] or "none")
	elseif holidayRow then
		return string.format(
			"holiday toy, %s %s%s",
			holidayRow[1],
			ns:IsHolidayRunning(holidayRow[1]) and "running now" or "not running",
			holidayRow[2] and ", expires on its own" or ""
		)
	elseif knownKind and (not reason or reason == knownKind) then
		-- A gray one the known-item check keeps can still go as a gray, so that falls through.
		return KnownItemFacts(itemId, sellPrice, knownKind, knownState)
	elseif (rarity == 0 or rarity == 1) and (sellPrice or 0) == 0 then
		return "no vendor price"
	elseif rarity == 1 then
		return WhiteGearFacts(itemId, reason)
	elseif rarity == 0 then
		return "gray"
	end
	return "no rule covers it"
end

local function StackVerdict(info, bag, slot)
	local itemId = info.itemID
	if ns:IsIgnored(itemId) then
		return "PROTECTED (Protect List)"
	end
	local name, _, rarity, _, _, _, _, _, _, _, sellPrice = C_Item.GetItemInfo(info.hyperlink)
	if not name then
		return "LOADING (item data not here yet)"
	end
	local reason = ns:GetRuleDeleteReason(itemId, rarity, sellPrice, bag, slot)
	local isUndestroyable = (ns.UNDESTROYABLE_ITEMS or {})[itemId]
	if reason == "manual" then
		return isUndestroyable and "JUNK manual, never erased because the game won't destroy it (Erase List)"
			or "JUNK manual (Erase List)"
	end
	local facts = RuleFacts(itemId, rarity, sellPrice, reason, bag, slot)
	if not reason then
		return "KEPT (" .. facts .. ")"
	elseif not ns:IsJunkKind(reason) then
		return string.format("KEPT (%s is unchecked; %s)", reason, facts)
	elseif isUndestroyable then
		return string.format("JUNK %s, sold but never erased (%s)", reason, facts)
	elseif ns:IsOverValueCap((sellPrice or 0) * (info.stackCount or 1), reason) then
		return string.format("JUNK %s, over the value cap so never erased (%s)", reason, facts)
	end
	return string.format("JUNK %s (%s)", reason, facts)
end

function ns:BuildBagItemsReport()
	local lines = { GetClientHeader(), "" }
	if not ns.db then
		lines[#lines + 1] = "(database not loaded)"
		return table.concat(lines, "\n")
	end
	lines[#lines + 1] = string.format("Rules level: %d", ns:GetJunkRulesLevel())
	lines[#lines + 1] = "bag:slot, item, count, quality, vendor price each, verdict"
	for _, bag in ipairs(ns.CARRIED_BAGS) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.hyperlink then
				local name, _, rarity, _, _, _, _, _, _, _, sellPrice = C_Item.GetItemInfo(info.hyperlink)
				lines[#lines + 1] = string.format(
					"%d:%d %s (%s) x%d, quality %s, %s copper: %s",
					bag,
					slot,
					(tostring(name or "?"):gsub("|", "||")),
					tostring(info.itemID),
					info.stackCount or 1,
					tostring(rarity or info.quality),
					tostring(sellPrice or "?"),
					StackVerdict(info, bag, slot)
				)
			end
		end
	end
	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Merchant & Bank Context
--------------------------------------------------------------------------------

local function YesNo(value)
	return value and "yes" or "no"
end

local function ChatReport(profile)
	if not profile.autoVendMessagesEnabled then
		return "none"
	end
	return profile.autoVendSummaryEnabled and "summary" or "every sale"
end

local function WindowOpen(frame)
	return YesNo(frame and frame.IsShown and frame:IsShown())
end

--[[
    The state behind a "Bank Retrieval moved nothing", "the bag warning never
    fires", "Auto-Vend stopped" or "Auto-Repair didn't repair" report: each
    feature's switches, the window it waits on, the Shift key that skips a
    merchant visit, whether this merchant repairs and the cost against your
    money, the pass it may
    have in flight, what each would act on right now, the crafted check's
    reading of the bank's white gear, the free bag slots both bag features budget from, the move budget
    left after the warning threshold, and the warning's baseline and
    post-loading-screen hold. Existence/value reads only.
]]
function ns:BuildMerchantBankContextReport()
	local lines = { GetClientHeader(), "" }
	local profile = ns.db and ns.db.profile
	if not profile then
		lines[#lines + 1] = "(database not loaded)"
		return table.concat(lines, "\n")
	end

	lines[#lines + 1] = "In combat: " .. YesNo(InCombatLockdown())
	local free = ns:CountFreeBagSlots()
	lines[#lines + 1] = "Free general bag slots: " .. (free and tostring(free) or "unknown")

	local selling, vendPending, vendPasses, maxVendPasses = ns:GetAutoVendState()
	lines[#lines + 1] = ""
	lines[#lines + 1] = "Auto-Vend:"
	lines[#lines + 1] = "  Enabled: " .. YesNo(profile.autoVendEnabled)
	lines[#lines + 1] = "  Chat report: " .. ChatReport(profile)
	lines[#lines + 1] = "  Merchant window open: " .. WindowOpen(MerchantFrame)
	-- Shift held as the merchant opens skips that visit (ns:VendAtMerchant).
	lines[#lines + 1] = "  Shift held now: " .. YesNo(IsShiftKeyDown())
	lines[#lines + 1] = "  Selling: " .. YesNo(selling)
	lines[#lines + 1] = "  Waiting for combat to end: " .. YesNo(vendPending)
	lines[#lines + 1] = string.format("  Passes used: %d of %d", vendPasses, maxVendPasses)
	lines[#lines + 1] = string.format("  Item-data retries used: %d of %d", ns:GetAutoVendRetryState())
	-- With the switch on, a visit stops once this many distinct sales would push the first off the buyback tab.
	local visitSales, buybackCap = ns:GetBuybackSafeState()
	lines[#lines + 1] = string.format(
		"  Buyback-Safe Selling: %s, tried to sell this visit %d of %d",
		YesNo(profile.autoVendBuybackSafeEnabled),
		visitSales,
		buybackCap
	)
	-- Tries with nothing confirmed is a merchant that takes the call without buying.
	lines[#lines + 1] = "  Confirmed sold this visit: " .. ns:GetConfirmedSaleCount()
	local bags = TallyContainers(ns.CARRIED_BAGS)
	lines[#lines + 1] = string.format(
		"  Would sell now: %d stacks for %d copper; %d flagged stacks have no vendor price, %d still loading",
		bags.sellable,
		bags.sellValue,
		bags.noPrice,
		bags.loading
	)

	lines[#lines + 1] = ""
	lines[#lines + 1] = "Auto-Repair:"
	lines[#lines + 1] = "  Enabled: " .. YesNo(profile.autoRepairEnabled)
	local merchantRepairs = type(CanMerchantRepair) == "function" and CanMerchantRepair() and true or false
	local repairCost, canRepair
	if type(GetRepairAllCost) == "function" then
		repairCost, canRepair = GetRepairAllCost()
	end
	local money = type(GetMoney) == "function" and GetMoney() or nil
	lines[#lines + 1] = "  Merchant repairs: " .. YesNo(merchantRepairs)
	lines[#lines + 1] = string.format(
		"  Repair cost now: %s copper (anything to repair: %s), your money: %s copper",
		tostring(repairCost),
		YesNo(canRepair),
		tostring(money)
	)
	-- The same gates, in the same order, as ns:RepairAtMerchant.
	local repairVerdict = "yes"
	if not profile.autoRepairEnabled then
		repairVerdict = "no (off)"
	elseif IsShiftKeyDown() then
		repairVerdict = "no (Shift held)"
	elseif not merchantRepairs then
		repairVerdict = "no (no repairing merchant open)"
	elseif not (canRepair and repairCost and repairCost > 0) then
		repairVerdict = "no (nothing to repair)"
	elseif not (money and repairCost <= money) then
		repairVerdict = "no (short of the full cost)"
	end
	lines[#lines + 1] = "  Would repair now: " .. repairVerdict

	lines[#lines + 1] = ""
	lines[#lines + 1] = "Bank Retrieval:"
	lines[#lines + 1] = "  Enabled: " .. YesNo(profile.bankRetrievalEnabled)
	-- The event flag every bank feature reads (ns:IsBankOpen), not BankFrame, which a bag add-on may keep hidden.
	local bankOpen = ns:IsBankOpen()
	lines[#lines + 1] = "  Bank window open: " .. YesNo(bankOpen)
	lines[#lines + 1] = "  Retrieving: " .. YesNo(ns:IsBankRetrieving())
	lines[#lines + 1] = string.format("  Item-data retries used: %d of %d", ns:GetBankRetryState())
	-- The threshold is held back only while Bag-Space Warnings are on; see GetMoveBudget.
	lines[#lines + 1] = string.format(
		"  Move budget now: %d (free bag slots %s, less %d held for the bag-space warning)",
		ns:GetBankMoveBudget(),
		tostring(free),
		profile.bagsFullNudgeEnabled and (profile.bagsFullThreshold or 0) or 0
	)
	--[[
	    The bank's slots read empty while its window is closed, so the count
	    only means something with it open. Protected like the container dump
	    below, since a bank index this client numbers differently may throw.
	]]
	local bankOk, bank = pcall(TallyContainers, ns.BANK_CONTAINERS)
	if bankOk then
		lines[#lines + 1] = string.format(
			"  Would move now: %d flagged stacks; %d protected, %d still loading%s",
			bank.flagged,
			bank.protected,
			bank.loading,
			bankOpen and "" or " (bank window closed)"
		)
	else
		lines[#lines + 1] = "  Would move now: (read failed: " .. (tostring(bank):gsub("|", "||")) .. ")"
	end
	local craftedOk, crafted = pcall(TallyCraftedSlots, ns.BANK_CONTAINERS)
	if craftedOk then
		lines[#lines + 1] = CraftedSlotsLine("  White weapons and armor in the bank", crafted)
	else
		lines[#lines + 1] = "  White weapons and armor in the bank: (read failed: "
			.. (tostring(crafted):gsub("|", "||"))
			.. ")"
	end

	local baseline, heldUntil = ns:GetBagWarningState()
	lines[#lines + 1] = ""
	lines[#lines + 1] = "Bag-Space Warnings:"
	lines[#lines + 1] = "  Enabled: " .. YesNo(profile.bagsFullNudgeEnabled)
	lines[#lines + 1] = "  Threshold: " .. tostring(profile.bagsFullThreshold)
	lines[#lines + 1] = "  Baseline: " .. (baseline and tostring(baseline) or "unset")
	lines[#lines + 1] =
		string.format("  Held after a loading screen for another %.1fs", math.max(0, (heldUntil or 0) - GetTime()))
	lines[#lines + 1] = "  A merchant, mailbox or bank window open: " .. YesNo(ns:IsBagWindowOpen())

	lines[#lines + 1] = ""
	--[[
	    Bank Retrieval scans ns.BANK_CONTAINERS, built from the client's character
	    bank tabs where it has them and from these globals where it does not, so
	    printing both beside every container's slot count shows a client whose
	    bank is laid out differently without a bank window open. A missing global
	    prints nil. ns.CARRIED_BAGS is listed too, so a report shows whether the
	    reagent bag is among the bags every scan walks.
	]]
	lines[#lines + 1] = "Bank layout:"
	lines[#lines + 1] = string.format(
		"  NUM_BAG_SLOTS=%s, BANK_CONTAINER=%s, NUM_BANKBAGSLOTS=%s, LAST_BAG_INDEX=%s",
		tostring(NUM_BAG_SLOTS),
		tostring(BANK_CONTAINER),
		tostring(NUM_BANKBAGSLOTS),
		tostring(ns.LAST_BAG_INDEX)
	)
	lines[#lines + 1] = "  Carried bags scanned: " .. table.concat(ns.CARRIED_BAGS, ", ")
	lines[#lines + 1] = "  Bank Retrieval scans: " .. table.concat(ns.BANK_CONTAINERS, ", ")
	local bagIndex = Enum.BagIndex
	if type(bagIndex) == "table" then
		local entries = {}
		for name, value in pairs(bagIndex) do
			entries[#entries + 1] = { name = tostring(name), value = value }
		end
		table.sort(entries, function(a, b)
			if a.value == b.value then
				return a.name < b.name
			end
			return (tonumber(a.value) or 0) < (tonumber(b.value) or 0)
		end)
		lines[#lines + 1] = "  Enum.BagIndex:"
		for _, entry in ipairs(entries) do
			lines[#lines + 1] = string.format("    %s = %s", entry.name, tostring(entry.value))
		end
	else
		lines[#lines + 1] = "  Enum.BagIndex: (absent)"
	end
	--[[
	    pcall because an index this client does not define may throw rather
	    than answer 0. A carried bag adds its free slots and bag family: only
	    family 0 counts toward the warning and the move budget.
	]]
	local lastIndex = math.max(ns.LAST_BAG_INDEX + 8, ns.BANK_CONTAINERS[#ns.BANK_CONTAINERS] or 0)
	for index = -1, lastIndex do
		local ok, slots = pcall(C_Container.GetContainerNumSlots, index)
		local text = ok and (tostring(slots) .. " slots") or "error"
		if ok and ns.IS_CARRIED_BAG[index] then
			local freeOk, bagFree, bagFamily = pcall(C_Container.GetContainerNumFreeSlots, index)
			if freeOk then
				text = string.format("%s, %s free, family %s", text, tostring(bagFree), tostring(bagFamily))
			end
		end
		lines[#lines + 1] = string.format("  container %d: %s", index, text)
	end

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Display Context
--------------------------------------------------------------------------------

--[[
    Answers "the mini-map button is gone / off-screen" and "hovering the button
    shows nothing" reports: screen size, UI scale, the button's saved placement,
    and whether its menu loaded and is wired to the button. Read-only.
]]

-- True when Escape's list of frames to close holds the menu (Features/Minimap-Menu.lua).
local function MenuClosesOnEscape()
	local menuName = ADDON_NAME .. "Menu"
	for _, name in ipairs(type(UISpecialFrames) == "table" and UISpecialFrames or {}) do
		if name == menuName then
			return true
		end
	end
	return false
end

function ns:BuildDisplayContextReport()
	local lines = { GetClientHeader(), "" }

	local width, height = GetPhysicalScreenSize()
	lines[#lines + 1] = string.format("Physical screen size: %s x %s", tostring(width), tostring(height))
	lines[#lines + 1] = string.format("UIParent scale: %s", tostring(UIParent and UIParent:GetScale()))
	lines[#lines + 1] = string.format("uiScale CVar: %s", tostring(GetCVar("uiScale")))

	lines[#lines + 1] = ""
	local LibDBIcon = LibStub("LibDBIcon-1.0")
	local button = LibDBIcon:GetMinimapButton(ADDON_NAME)
	-- Without the data object, login never registers a button and every repaint returns early.
	lines[#lines + 1] = string.format("Data broker object: %s", ns.dataBrokerObject and "present" or "MISSING")
	lines[#lines + 1] = string.format("Minimap button created: %s", button and "yes" or "no")
	if button then
		lines[#lines + 1] = string.format(
			"Minimap button shown: %s, visible: %s",
			tostring(button:IsShown() and true or false),
			tostring(button:IsVisible() and true or false)
		)
	end

	local minimap = ns.db and ns.db.profile.minimap
	if type(minimap) == "table" then
		lines[#lines + 1] = string.format("Minimap button hidden: %s", tostring(minimap.hide or false))
		lines[#lines + 1] = string.format("Minimap saved angle: %s", tostring(minimap.minimapPos))
	else
		lines[#lines + 1] = "Minimap saved position: (none yet)"
	end

	--[[
	    The menu opens from the data object's OnEnter through ns.ShowMenu, which
	    returns early until the database is open; a TOC missing the menu's files
	    leaves ns.ShowMenu nil and the hover does nothing.
	]]
	local broker = ns.dataBrokerObject
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format(
		"Menu loaded: %s, database open: %s",
		type(ns.ShowMenu) == "function" and "yes" or "MISSING",
		ns.db and "yes" or "no"
	)
	lines[#lines + 1] = string.format(
		"Button hover opens menu: %s, click runs menu clicks: %s",
		tostring(type(broker) == "table" and type(broker.OnEnter) == "function"),
		tostring(
			type(broker) == "table" and type(broker.OnClick) == "function" and type(ns.RunButtonClick) == "function"
		)
	)
	lines[#lines + 1] = string.format(
		"Menu open now: %s, closes on Escape: %s",
		tostring(type(ns.IsMenuShown) == "function" and ns.IsMenuShown() or false),
		tostring(MenuClosesOnEscape())
	)
	lines[#lines + 1] = string.format("More Features rows: %d", #(ns.FEATURES or {}))

	--[[
	    Where a dragged position lives, link by link: LibDBIcon's drag handler
	    computes the angle with math.atan2 every frame and writes it into the
	    button's db, which has to be the very table AceDB saves, and the raw
	    SavedVariables value is what the client writes at logout.
	]]
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("math.atan2 present: %s", tostring(type(math.atan2) == "function"))
	lines[#lines + 1] = string.format("LibDBIcon-1.0 minor: %s", tostring(LibStub.minors["LibDBIcon-1.0"]))
	if button then
		lines[#lines + 1] = string.format("Button db present: %s", tostring(button.db ~= nil))
		lines[#lines + 1] = string.format(
			"Button db is ns.db.profile.minimap: %s",
			tostring(button.db ~= nil and minimap ~= nil and button.db == minimap)
		)
		lines[#lines + 1] = string.format("Button db.minimapPos: %s", tostring(button.db and button.db.minimapPos))
	end
	local saved = _G[ns.SAVED_VARIABLES_NAME]
	local profileName = ns.db and ns.db:GetCurrentProfile() or "Default"
	local savedProfiles = type(saved) == "table" and saved.profiles
	local savedProfile = type(savedProfiles) == "table" and savedProfiles[profileName]
	local savedMinimap = type(savedProfile) == "table" and savedProfile.minimap
	lines[#lines + 1] = string.format(
		"%s.profiles[%q].minimap.minimapPos: %s",
		ns.SAVED_VARIABLES_NAME,
		profileName,
		tostring(type(savedMinimap) == "table" and savedMinimap.minimapPos or nil)
	)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Settings Reports
--------------------------------------------------------------------------------

-- The Settings tab's own reports, ahead of the kit's Saved Variables and Other Add-ons.
ns.DIAGNOSTIC_REPORTS_OWN = {
	settings = {
		{
			id = "eraser",
			title = "Eraser Context",
			description = "Shows your character and profile, every switch that can stop an erase, how item tooltips hook in, which holidays are running, your key bindings, what your bags hold, list sizes and the item the eraser would take next.",
			build = function()
				return ns:BuildEraserContextReport()
			end,
		},
		{
			id = "bagItems",
			title = "Bag Items",
			description = "Shows every stack in your bags with whether it counts as junk and why. Best for 'why won't it erase this' reports.",
			build = function()
				return ns:BuildBagItemsReport()
			end,
		},
		{
			id = "merchantBank",
			title = "Merchant & Bank Context",
			description = "Shows where Auto-Vend, Auto-Repair, Bank Retrieval and Bag-Space Warnings stand: their switches, what each would act on now, free bag slots, open windows and bag layout.",
			build = function()
				return ns:BuildMerchantBankContextReport()
			end,
		},
		{
			id = "display",
			title = "Display Context",
			description = "Shows your screen size, UI scale, the mini-map button's saved position and whether its menu can open.",
			build = function()
				return ns:BuildDisplayContextReport()
			end,
		},
	},
}

--------------------------------------------------------------------------------
-- Name Lookups
--------------------------------------------------------------------------------

--[[
    Every record Magic Eraser shows or matches by the name this client gives
    it, for the Localization tab's Game Names report. Each row reads the name
    exactly as the features do. The client strings are Blizzard UI labels, so
    each one's id is its own constant name. TYPE_IT_OUT_LINE is the line Manual
    Delete Assistance cuts out of DELETE_GOOD_ITEM: NIL there means this
    locale's prompt keeps its "type DELETE" instruction. CRAFTED_LINE_PATTERN
    is the crafted check's pattern built from ITEM_CREATED_BY: NIL there means
    this locale keeps every white weapon and armor piece. EXAMPLE_JUNK_ITEM_ID
    is the item the Auto-Vend example line sells, read with the same
    C_Item.GetItemInfo call ns.ExampleItemLink makes. A row whose name loads
    late (an item or a spell) adds request, which the report calls and polls.
]]
local function UiLabel(constant)
	return {
		constant = constant,
		kind = "uiLabel",
		id = constant,
		lookup = function()
			return _G[constant]
		end,
	}
end

ns.DIAGNOSTIC_NAME_LOOKUPS = {
	-- { constant, kind, id, lookup, request }
	UiLabel("DELETE_GOOD_ITEM"),
	UiLabel("DELETE_ITEM_CONFIRM_STRING"),
	UiLabel("ITEM_CREATED_BY"),
	UiLabel("ITEM_SOULBOUND"),
	UiLabel("ITEM_SPELL_KNOWN"),
	UiLabel("ITEM_PET_KNOWN"),
	UiLabel("BIND_TRADE_TIME_REMAINING"),
	UiLabel("REFUND_TIME_REMAINING"),
	UiLabel("ITEM_QUALITY3_DESC"),
	UiLabel("KEY_BINDINGS"),
	UiLabel("SETTINGS_KEYBINDINGS_LABEL"),
	UiLabel("GAMEMENU_OPTIONS"),
	UiLabel("NOT_BOUND"),
	UiLabel("YES"),
	UiLabel("NO"),
	UiLabel("GOLD_AMOUNT"),
	{
		constant = "TYPE_IT_OUT_LINE",
		kind = "derived",
		id = "DELETE_GOOD_ITEM",
		lookup = function()
			return ns:GetManualDeleteInstructionPattern()
		end,
	},
	{
		constant = "CRAFTED_LINE_PATTERN",
		kind = "derived",
		id = "ITEM_CREATED_BY",
		lookup = function()
			return ns:GetCraftedLinePattern()
		end,
	},
	{
		constant = "EXAMPLE_JUNK_ITEM_ID",
		kind = "item",
		id = ns.EXAMPLE_JUNK_ITEM_ID,
		lookup = function()
			return (C_Item.GetItemInfo(ns.EXAMPLE_JUNK_ITEM_ID))
		end,
		request = function()
			C_Item.RequestLoadItemDataByID(ns.EXAMPLE_JUNK_ITEM_ID)
		end,
	},
}

--------------------------------------------------------------------------------
-- Validate Data Sources
--------------------------------------------------------------------------------

--[[
    One entry per data file, and one report row per entry on the Data tab
    (Diagnostics/Diagnostics-Kit.lua). Each entry's label is the table-name part of
    its file name, so ns.DataSourceFileName can name the file this client's
    folder built. Each source names the static table on ns, or a single-ID
    constant, and its kind: "item", "quest", or "other" for a table with no ids
    to look up, which reports its row count alone. Ids are reached through rowId(key, row) over the table's pairs, or through collect(tbl) for a table not keyed by the id it
    holds, which returns { id, key, row } entries. dataColumns carries the
    shipped row's own values as { header, getter(key, row) }, so the export sets
    what the file says beside what the client says. Adding a data file adds an
    entry here, and the panel and the validator pick it up with no second list.
]]
local function KeyIsId(key)
	return key
end

local function RowField(position)
	return function(_, row)
		return type(row) == "table" and row[position] or nil
	end
end

local function RowJoined(_, row)
	return type(row) == "table" and table.concat(row, ",") or nil
end

local function KeyValue(key)
	return key
end

local function RowValue(_, row)
	return row
end

local function CollectClassReagents(reagentsByClass)
	local entries = {}
	for classToken, reagents in pairs(reagentsByClass) do
		for itemId, row in pairs(reagents) do
			entries[#entries + 1] = { id = itemId, key = classToken, row = row }
		end
	end
	return entries
end

--[[
    Quest ids live inside item rows, so a quest source walks the item table and
    answers once per quest, its row the sorted list of item ids that point at it.
]]
local function QuestCollector(questIdsOf)
	return function(itemRows)
		local itemsByQuest = {}
		for itemId, row in pairs(itemRows) do
			if type(row) == "table" then
				for _, questId in ipairs(questIdsOf(row)) do
					if type(questId) == "number" then
						itemsByQuest[questId] = itemsByQuest[questId] or {}
						itemsByQuest[questId][#itemsByQuest[questId] + 1] = itemId
					end
				end
			end
		end
		local entries = {}
		for questId, itemIds in pairs(itemsByQuest) do
			table.sort(itemIds)
			entries[#entries + 1] = { id = questId, key = questId, row = itemIds }
		end
		return entries
	end
end

local CollectItemQuests = QuestCollector(function(row)
	return row
end)

local CollectStarterQuests = QuestCollector(function(row)
	return { row[1] }
end)

local QUEST_ITEM_IDS_COLUMN = { "DATA_ITEM_IDS", RowJoined }

ns.DIAGNOSTIC_DATA_SOURCES = {
	-- { label, sources = { { table, kind, rowId or collect, dataColumns } } }
	{
		label = "Quest-Items",
		sources = {
			{
				table = "ALLOWED_DELETE_QUEST_ITEMS",
				kind = "item",
				rowId = KeyIsId,
				dataColumns = { { "DATA_QUEST_IDS", RowJoined } },
			},
			{
				table = "ALLOWED_DELETE_QUEST_ITEMS",
				kind = "quest",
				collect = CollectItemQuests,
				dataColumns = { QUEST_ITEM_IDS_COLUMN },
			},
		},
	},
	{
		label = "Quest-Starting-Items",
		sources = {
			{
				table = "ALLOWED_DELETE_QUEST_STARTING_ITEMS",
				kind = "item",
				rowId = KeyIsId,
				dataColumns = {
					{ "DATA_QUEST_ID", RowField(1) },
					{ "DATA_RACE_MASK", RowField(2) },
					{ "DATA_CLASS_MASK", RowField(3) },
				},
			},
			{
				table = "ALLOWED_DELETE_QUEST_STARTING_ITEMS",
				kind = "quest",
				collect = CollectStarterQuests,
				dataColumns = { QUEST_ITEM_IDS_COLUMN },
			},
		},
	},
	{
		label = "Consumables",
		sources = {
			{
				table = "ALLOWED_DELETE_CONSUMABLES",
				kind = "item",
				rowId = KeyIsId,
				dataColumns = {
					{ "DATA_USE_LEVEL", RowField(1) },
					{ "DATA_ALWAYS_KEPT", RowField(2) },
				},
			},
		},
	},
	{
		label = "Meat-Fish",
		sources = {
			{
				table = "ALLOWED_DELETE_MEAT_FISH",
				kind = "item",
				rowId = KeyIsId,
				dataColumns = { { "DATA_LEVEL", RowField(1) } },
			},
		},
	},
	{
		label = "Ammo",
		sources = {
			{
				table = "ALLOWED_DELETE_AMMO",
				kind = "item",
				rowId = KeyIsId,
				dataColumns = {
					{ "DATA_USE_LEVEL", RowField(1) },
					{ "DATA_NEXT_TIER_LEVEL", RowField(2) },
				},
			},
		},
	},
	{
		label = "Equipment",
		sources = { { table = "KEEP_EQUIPMENT", kind = "item", rowId = KeyIsId } },
	},
	{
		label = "Undestroyable",
		sources = { { table = "UNDESTROYABLE_ITEMS", kind = "item", rowId = KeyIsId } },
	},
	{
		label = "Holiday-Toys",
		sources = {
			{
				table = "HOLIDAY_TOYS",
				kind = "item",
				rowId = KeyIsId,
				dataColumns = {
					{ "DATA_HOLIDAY", RowField(1) },
					{ "DATA_IS_TIMED", RowField(2) },
				},
			},
			{ table = "HOLIDAY_DATES", kind = "other" },
		},
	},
	{
		label = "Class-Reagents",
		sources = {
			{
				table = "CLASS_REAGENTS",
				kind = "item",
				collect = CollectClassReagents,
				dataColumns = { { "DATA_CLASS", KeyValue } },
			},
		},
	},
	-- One constant, not a table: the validator reads it as one row keyed by its own name.
	{
		label = "Game-IDs",
		sources = {
			{
				table = "EXAMPLE_JUNK_ITEM_ID",
				kind = "item",
				rowId = RowValue,
				dataColumns = { { "DATA_CONSTANT", KeyValue } },
			},
		},
	},
}
