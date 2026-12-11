local ADDON_NAME, ns = ...
local L = ns.L
local Kit = ns.MenuKit
local GetColor = ns.GetColor

local format = string.format
local GetItemInfo = C_Item.GetItemInfo

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

--[[
    The Protect List sits last of the reports because it is the only one whose
    length varies, so nothing above it moves as it grows. Every row is a plain
    click, so a controller's cursor reaches all of it.

    The kit's menu (Kit.CreateMenu) opens, closes and hands over like every
    Gogo menu, and publishes ns.ShowMenu, ns.HideMenu, ns.RefreshMenu,
    ns.IsMenuShown, ns.IsMenuFrame and ns.OpenFlyout for the rest of the add-on.
]]

Kit.SetText({
	on = L["MENU_ON"],
	off = L["MENU_OFF"],
	toggle = L["MENU_TOGGLE"],
	more = L["MENU_MORE"],
	moreFeatures = L["MENU_MORE_FEATURES"],
	featuresOn = L["MENU_FEATURE_COUNT_ON"],
	featuresOff = L["MENU_FEATURE_COUNT_OFF"],
	loading = L["LOADING_ITEM"],
	clicks = { RightButton = L["MENU_CLICK_RIGHT"] },
})

--------------------------------------------------------------------------------
-- Actions
--------------------------------------------------------------------------------

-- Same path and chat line as the Add Hovered Item to Protect List binding.
local function ProtectLowestValueItem()
	local item = ns:FindItemToDelete()
	if not item then
		return
	end
	local outcome = ns:AddToIgnoreList(item.itemId)
	if outcome then
		ns:PrintMessage(format(L[ns.IGNORE_LIST_MESSAGE_KEYS[outcome]], item.link))
	end
end

-- click is the button's kept click that does the same job, named gray on the row's right.
local function ActionRow(label, run, click)
	return { kind = "action", left = label, onClick = run, click = click }
end

local function RunEraser()
	ns:RunEraser()
end

local function ToggleAutoVend()
	ns.db.profile.autoVendEnabled = not ns.db.profile.autoVendEnabled
end

local function ClearProtectList()
	ns:ConfirmClearIgnoreList()
end

--------------------------------------------------------------------------------
-- Rows
--------------------------------------------------------------------------------

local function AddLowestValueItem(entries, item)
	if not item then
		entries[#entries + 1] = { kind = "description", left = L["BAGS_CLEAN_CONGRATS"], leftColor = "ON" }
		entries[#entries + 1] = { kind = "note", left = L["BAGS_CLEAN_HINT"] }
		return
	end

	entries[#entries + 1] = { kind = "status", left = L["LOWEST_VALUE_ITEM"] }

	local right, rightColor = L["NO_VALUE"], "MUTED"
	if item.value > 0 then
		right, rightColor = ns:FormatCoins(item.value), "TEXT"
	end
	entries[#entries + 1] = {
		kind = "item",
		itemID = item.itemId,
		count = item.count > 1 and item.count or nil,
		right = right,
		rightColor = rightColor,
	}

	entries[#entries + 1] = ActionRow(L["ACTION_ERASE"], RunEraser, "RightButton")
	entries[#entries + 1] = ActionRow(L["ACTION_PROTECT"], ProtectLowestValueItem)
end

local function AddAutoVend(entries)
	local enabled = ns.db.profile.autoVendEnabled
	local state, stateColor = Kit.OnOff(enabled)
	-- The title opens the chat report flyout only while Auto-Vend is on; off, it's a plain heading.
	Kit.FeatureBlock(entries, {
		key = enabled and "autoVendReport" or nil,
		title = L["AUTO_VEND"],
		state = state,
		stateColor = stateColor,
		description = L["AUTO_VEND_DESCRIPTION"],
		toggle = { flip = ToggleAutoVend },
	})
end

local function AddClutterReport(entries, item)
	if not item then
		return
	end

	entries[#entries + 1] = { kind = "status", left = L["CLUTTER_REPORT"] }

	local slots, items, value = ns:GetReclaimSummary()
	local slotsLabel = (slots == 1) and L["CLUTTER_SLOTS_ONE"]
		or format(L["CLUTTER_SLOTS"], ns:FormatCommaNumber(slots))
	local itemsLabel = (items == 1) and L["CLUTTER_ITEMS_ONE"]
		or format(L["CLUTTER_ITEMS"], ns:FormatCommaNumber(items))
	entries[#entries + 1] = {
		kind = "value",
		left = GetColor("TEXT") .. slotsLabel .. "|r " .. GetColor("MUTED") .. itemsLabel .. "|r",
		right = ns:FormatCoins(value),
	}
end

-- No tooltip (no menu row has one): the note under the heading says a click removes it. The remove
-- icon shows only on hover, but is always measured, so nothing shifts.
local function UnprotectRow(itemId)
	return {
		kind = "item",
		itemID = itemId,
		right = Kit.REMOVE_ICON,
		rightOnHover = true,
		onClick = function()
			if ns:RemoveFromIgnoreList(itemId) then
				local _, link = GetItemInfo(itemId)
				ns:PrintMessage(format(L["PROTECT_LIST_REMOVED"], link or format(L["LOADING_ITEM"], itemId)))
			end
		end,
	}
end

-- This character's list only, so Clear Protect List clears exactly what is shown. Loaded names first, A to Z.
local function ProtectListRows()
	local named, loading = {}, {}
	for itemId in pairs(ns:GetIgnoreList() or {}) do
		local name = GetItemInfo(itemId)
		if name then
			named[#named + 1] = { itemId = itemId, name = name }
		else
			loading[#loading + 1] = itemId
		end
	end
	table.sort(named, function(a, b)
		return a.name < b.name
	end)
	table.sort(loading)

	local rows = {}
	for _, data in ipairs(named) do
		rows[#rows + 1] = UnprotectRow(data.itemId)
	end
	for _, itemId in ipairs(loading) do
		rows[#rows + 1] = UnprotectRow(itemId)
	end
	return rows
end

local function AddProtectList(entries)
	local rows = ProtectListRows()
	if #rows == 0 then
		return
	end
	entries[#entries + 1] = { kind = "status", left = L["TAB_PROTECT_LIST"] }
	entries[#entries + 1] = { kind = "note", left = L["MENU_UNPROTECT_NOTE"] }
	Kit.List(entries, rows, Kit.LIST_MAX)
	entries[#entries + 1] = ActionRow(L["ACTION_CLEAR_PROTECT_LIST"], ClearProtectList)
end

--------------------------------------------------------------------------------
-- Flyouts
--------------------------------------------------------------------------------

-- Each flyout's rows by its submenu key; a submenu row opens the flyout its key names.
local FLYOUTS = {}

-- Auto-Vend's chat report, the same three choices as Merchant & Bank. A pick keeps the menu open.
function FLYOUTS.autoVendReport()
	local mode = ns:GetAutoVendReportMode()
	local rows = {}
	for _, value in ipairs(ns.AUTO_VEND_REPORT_SORTING) do
		rows[#rows + 1] = {
			kind = "choice",
			left = ns.AUTO_VEND_REPORT_VALUES[value],
			selected = (mode == value),
			onClick = function()
				ns:SetAutoVendReportMode(value)
			end,
		}
	end
	return rows
end

local function BuildMainEntries()
	local entries = {
		{ kind = "header", left = ns.ADDON_TITLE, right = ns.Version or "" },
		{ kind = "spacer" },
	}
	if not ns.db then
		return entries
	end

	local item = ns:FindItemToDelete()
	AddLowestValueItem(entries, item)
	AddAutoVend(entries)
	AddClutterReport(entries, item)
	AddProtectList(entries)
	-- "3 Off | 6 On" (Off gray, bar white, On green), and its flyout of switches: every ns.FEATURES entry
	-- that isn't a block, written through its apply where it has one.
	Kit.MoreFeatures(entries)
	Kit.OptionsRow(entries, L["MENU_OPTIONS"])
	return entries
end

--------------------------------------------------------------------------------
-- The Menu
--------------------------------------------------------------------------------

-- Every row click and button click ends in ns.RefreshSettings, so an open options page follows.
local menu = Kit.CreateMenu({
	name = ADDON_NAME .. "Menu",
	build = BuildMainEntries,
	flyouts = FLYOUTS,
	afterChange = function()
		ns.RefreshSettings()
	end,
	-- With clean bags there's no Erase row, so Right-Click runs the eraser itself for its chat line.
	fallback = { RightButton = RunEraser },
})

--------------------------------------------------------------------------------
-- Button Clicks
--------------------------------------------------------------------------------

--[[
    Left-Click toggles the menu. Right-Click erases the Lowest-Value Item, the
    one the icon shows, through the Erase row's click, so it takes the row's
    path: combat lockout, the erase confirmation. With nothing to erase there
    is no Erase row, and the menu's fallback runs the same eraser, which
    prints the clean-bags message.
]]
function ns.RunButtonClick(button, anchor)
	return menu:HandleClick(anchor, button)
end
