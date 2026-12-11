local _, ns = ...
local L = ns.L

local Kit = ns.OptionsKit

--------------------------------------------------------------------------------
-- Merchant & Bank Panel
--------------------------------------------------------------------------------

--[[
    The features that deal with junk at a merchant or the bank: Auto-Vend and
    Bank Retrieval move junk rather than destroy it, and share a rule -- neither
    consults Maximum Value to Erase, since selling an over-cap stack pays the
    player instead of costing them. Auto-Vend at 10, Bank Retrieval at 20,
    Auto-Repair at 30.

    Registered as its builder function (Kit.RegisterPanel), so every repaint
    rebuilds it.
]]
local MERCHANT_BANK_SECTIONS = {
	"BuildAutoVendOptions",
	"BuildBankRetrievalOptions",
	"BuildAutoRepairOptions",
}

function ns.BuildMerchantBankOptions()
	local args = {
		descIntro = Kit.Desc(L["TAB_MERCHANT_BANK_DESCRIPTION"], 1),
	}

	for _, builder in ipairs(MERCHANT_BANK_SECTIONS) do
		ns[builder](args)
	end

	return {
		type = "group",
		name = L["TAB_MERCHANT_BANK"],
		args = args,
	}
end
