local _, ns = ...
local L = ns.L
local Tip = ns.TooltipKit

--------------------------------------------------------------------------------
-- Junk Item Tooltips
--------------------------------------------------------------------------------

-- The verdict is the eraser's own scan (ns:GetJunkReason), so tooltip, tint and eraser always agree.

local KIND_LABELS = { manual = "TAB_ERASE_LIST" }
for _, kind in ipairs(ns.ERASE_KINDS) do
	KIND_LABELS[kind[1]] = kind[2]
end

local function TooltipsOn()
	return ns.db and ns.db.profile.tooltipsEnabled
end

-- The list that protects it, this character's first, as ns:IsIgnored checks.
local function ProtectedBy(itemId)
	local list = ns:GetIgnoreList()
	if list and list[itemId] then
		return L["TOOLTIP_PROTECTED_CHARACTER"]
	end
	return L["TOOLTIP_PROTECTED_GLOBAL"]
end

--[[
    Junk the eraser's scan skips because the stack is over Maximum Value to
    Erase still sells at the next merchant: Auto-Vend's rule has no cap. Read
    without bag and slot, so white weapons and armor (the crafted check) get no
    line. Erase List entries are never capped, so they show above already.
]]
local function SoldNotErasedLabel(itemId)
	local profile = ns.db.profile
	if not (profile.autoVendEnabled and profile.valueCapEnabled) then
		return nil
	end
	local name, _, rarity, _, _, _, _, _, _, _, sellPrice = C_Item.GetItemInfo(itemId)
	if not name or not sellPrice or sellPrice <= 0 then
		return nil
	end
	local reason = ns:GetItemDeleteReason(itemId, rarity, sellPrice)
	if reason == "manual" then
		return nil
	end
	return reason and KIND_LABELS[reason]
end

Tip.OnItem(function(block, itemId)
	if not TooltipsOn() then
		return
	end

	if ns:IsIgnored(itemId) then
		block:Header(L["TOOLTIP_PROTECTED"]):Row(ProtectedBy(itemId))
		return
	end

	local reason = ns:GetJunkReason(itemId)
	local label = reason and KIND_LABELS[reason]
	if not label then
		local soldLabel = SoldNotErasedLabel(itemId)
		if soldLabel then
			block:Header(L["TOOLTIP_JUNK"]):Row(L[soldLabel], L["TOOLTIP_SOLD_NOT_ERASED"])
		end
		return
	end
	local nextItem = ns:FindItemToDelete()
	local erasedNext = nextItem and nextItem.itemId == itemId
	block:Header(L["TOOLTIP_JUNK"]):Row(L[label], erasedNext and L["TOOLTIP_ERASED_NEXT"] or nil)
end, { bagsOnly = true })
