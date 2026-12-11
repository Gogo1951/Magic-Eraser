local ADDON_NAME, ns = ...
local L = ns.L

local format = string.format

--------------------------------------------------------------------------------
-- Make Room From the Loot Window
--------------------------------------------------------------------------------

--[[
    While the loot window is open and the bags are full, a button under it
    names the Lowest-Value Item ("Erase Ruined Pelt x3"); a click erases it
    through ns:RunEraser, the menu's Erase path (combat lockout, the erase
    confirmation, the chat line), so the loot fits with one more click.
    Hidden in combat and once there's a free slot. Built on LootFrame only: a
    loot add-on that replaces the window gets nothing.
]]

local BUTTON_HEIGHT = 22
local BUTTON_PADDING = 24 -- Room either side of the label
local GAP = 4 -- From the loot window to the button, and from the title to the button

local button

-- Parented to UIParent, never LootFrame: a child of a Blizzard panel stays protected for good. LOOT_CLOSED hides it.
local function Create()
	button = CreateFrame("Button", ADDON_NAME .. "LootMakeRoom", UIParent, "UIPanelButtonTemplate")
	button:SetFrameStrata(LootFrame:GetFrameStrata())
	button:SetHeight(BUTTON_HEIGHT)
	button:SetPoint("TOP", LootFrame, "BOTTOM", 0, -GAP)
	button:SetScript("OnClick", function()
		ns:RunEraser()
		ns:RefreshLootMakeRoom()
	end)

	local title = button:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	title:SetPoint("RIGHT", button, "LEFT", -GAP, 0)
	title:SetText(ns.GetColor("INFO") .. ns.ADDON_TITLE .. "|r")

	button:Hide()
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

function ns:RefreshLootMakeRoom()
	local item = ItemToErase()
	if not item then
		if button then
			button:Hide()
		end
		return
	end
	if not button then
		Create()
	end
	local name = ns:StripLinkBrackets(item.link)
	if item.count > 1 then
		name = name .. " x" .. item.count
	end
	button:SetText(format(L["LOOT_ERASE_BUTTON"], name))
	button:SetWidth(button:GetFontString():GetStringWidth() + BUTTON_PADDING * 2)
	button:Show()
end

local function HideButton()
	if button then
		button:Hide()
	end
end

function ns:OnLootOpened()
	ns:RefreshLootMakeRoom()
end

function ns:OnLootClosed()
	HideButton()
end

function ns:OnPlayerRegenDisabled()
	HideButton()
end
