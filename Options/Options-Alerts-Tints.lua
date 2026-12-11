local _, ns = ...
local L = ns.L

local Kit = ns.OptionsKit

--------------------------------------------------------------------------------
-- Alerts & Tints Panel
--------------------------------------------------------------------------------

--[[
    What Magic Eraser tells the player on its own, none of which changes what
    gets erased: the junk tint in the bags at 10, quest item alerts at 20, the
    bag-space countdown at 30, and item tooltips at 40. Every one of them has
    its switch here and again in the root panel's Features section.

    Registered as its builder function (Kit.RegisterPanel), so every repaint
    rebuilds it.
]]
local ALERTS_SECTIONS = {
	"BuildTintJunkOptions",
	"BuildQuestItemAlertsOptions",
	"BuildBagWarningsOptions",
	"BuildItemTooltipsOptions",
}

function ns.BuildAlertsTintsOptions()
	local args = {
		descIntro = Kit.Desc(L["TAB_ALERTS_DESCRIPTION"], 1),
	}

	for _, builder in ipairs(ALERTS_SECTIONS) do
		ns[builder](args)
	end

	return {
		type = "group",
		name = L["TAB_ALERTS"],
		args = args,
	}
end
