local ADDON_NAME, ns = ...
local L = ns.L

local format = string.format

--------------------------------------------------------------------------------
-- Make Room From the Loot Window
--------------------------------------------------------------------------------

--[[
    While the loot window is open and the bags are full, the Erase Lowest
    window docks to its right side, or its left when the screen has no room.
    Its one button names the Lowest-Value Item ("Erase Ruined Pelt x3"); a
    click erases it through ns:RunEraser, the menu's Erase path (combat
    lockout, the erase confirmation, the chat line), so the loot fits with one
    more click. Hidden in combat, once there's a free slot, and by its X until
    the next loot. Built on LootFrame only: a loot add-on that replaces the
    window gets nothing.
]]

local BUTTON_PADDING = 16 -- Room either side of the label
local TITLE_GAP = 8 -- From the title to the close X, as Kit.AddWindowHeader leaves it

local window

-- Parented to UIParent, never LootFrame: a child of a Blizzard panel stays protected for good. LOOT_CLOSED hides it.
local function Create()
	local Kit = ns.MenuKit -- Read here, not at the top: Menu-Kit.lua loads after this file

	window = CreateFrame("Frame", ADDON_NAME .. "LootMakeRoom", UIParent)
	window:Hide()
	window:SetFrameStrata(LootFrame:GetFrameStrata())
	window:EnableMouse(true)
	window:SetHeight(Kit.WindowHeight(-(Kit.WINDOW_BUTTON_BODY_TOP + Kit.WINDOW_BUTTON_HEIGHT), true))
	Kit.AddPlate(window)
	Kit.AddWindowHeader(window, L["LOOT_ERASE_TITLE"], function()
		window.dismissed = true
		window:Hide()
	end)

	-- The header's own title is anchored on both sides, so it can report a cut-off width.
	local measure = window:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	measure:Hide()
	measure:SetText(Kit.WindowTitle(L["LOOT_ERASE_TITLE"]))
	window.headerWidth = measure:GetStringWidth() + TITLE_GAP + Kit.WINDOW_HEADER_HEIGHT

	local button = CreateFrame("Button", nil, window, "UIPanelButtonTemplate")
	button:SetHeight(Kit.WINDOW_BUTTON_HEIGHT)
	button:SetPoint("TOPLEFT", window, "TOPLEFT", Kit.WINDOW_EDGE, -Kit.WINDOW_BUTTON_BODY_TOP)
	button:SetPoint("TOPRIGHT", window, "TOPRIGHT", -Kit.WINDOW_EDGE, -Kit.WINDOW_BUTTON_BODY_TOP)
	button:SetScript("OnClick", function()
		ns:RunEraser()
		ns:RefreshLootMakeRoom()
	end)
	window.button = button
end

-- Frames can differ in scale, so the edges are compared in screen units.
local function FitsOnRight()
	local lootRight = LootFrame:GetRight()
	if not lootRight then
		return true
	end
	local right = lootRight * LootFrame:GetEffectiveScale() + window:GetWidth() * window:GetEffectiveScale()
	return right <= UIParent:GetRight() * UIParent:GetEffectiveScale()
end

local function Place()
	window:ClearAllPoints()
	if FitsOnRight() then
		window:SetPoint("TOPLEFT", LootFrame, "TOPRIGHT", 0, 0)
	else
		window:SetPoint("TOPRIGHT", LootFrame, "TOPLEFT", 0, 0)
	end
end

local function ItemToErase()
	if not (ns.db and LootFrame and LootFrame:IsShown()) or InCombatLockdown() then
		return nil
	end
	if ns:CountFreeBagSlots() ~= 0 then
		return nil
	end
	return ns:FindItemToDelete()
end

local function HideWindow()
	if window then
		window:Hide()
	end
end

function ns:RefreshLootMakeRoom()
	if window and window.dismissed then
		HideWindow()
		return
	end
	local item = ItemToErase()
	if not item then
		HideWindow()
		return
	end
	if not window then
		Create()
	end
	local name = ns:StripLinkBrackets(item.link)
	if item.count > 1 then
		name = name .. " x" .. item.count
	end
	local button = window.button
	button:SetText(format(L["LOOT_ERASE_BUTTON"], name))
	local labelWidth = button:GetFontString():GetStringWidth() + BUTTON_PADDING * 2
	window:SetWidth(ns.MenuKit.WindowWidth(math.max(labelWidth, window.headerWidth)))
	Place()
	window:Show()
end

-- The X lasts for one loot window.
local function ClearDismissed()
	if window then
		window.dismissed = nil
	end
end

function ns:OnLootOpened()
	ClearDismissed()
	ns:RefreshLootMakeRoom()
end

function ns:OnLootClosed()
	ClearDismissed()
	HideWindow()
end

function ns:OnPlayerRegenDisabled()
	HideWindow()
end
