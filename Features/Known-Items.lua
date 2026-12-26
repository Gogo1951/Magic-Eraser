local _, ns = ...

--------------------------------------------------------------------------------
-- Locals
--------------------------------------------------------------------------------

local GetItemInfoInstant = C_Item.GetItemInfoInstant
local ipairs = ipairs

--------------------------------------------------------------------------------
-- Known Items
--------------------------------------------------------------------------------

--[[
    A recipe, toy, mount or pet this player has already learned, on a copy that
    is soulbound: it can't be learned again, traded or mailed, so all that is
    left is to sell it, or erase it where no merchant pays. Any quality counts.

    Both halves are read off the stack's own tooltip, in the client's own
    words, so no list of recipes or toys is kept: ITEM_SOULBOUND, and
    ITEM_SPELL_KNOWN ("Already known"). The answer is never remembered, because
    dropping a profession makes its recipes worth keeping again.

    What is kept, each because someone could still want the copy:

      - Anything without the Soulbound line, account-bound copies included: an
        alt can take it.
      - Loot the group can still be traded, and a purchase a merchant still
        refunds in full. Both count down on the tooltip, and the copy is junk
        once the line is gone.
      - A pet below its limit. Its "Collected (1/3)" line decides ahead of
        "Already known", so a pet that can be learned again stays.
      - Anything unreadable: no slot, no tooltip, or a client string missing.

    Toys, mounts and pets count only where the client has a collection to learn
    them into (ns.HAS_COLLECTIONS). On Classic Era and TBC Anniversary the item
    in the bag is the mount or the pet itself.
]]
local ITEM_CLASS_RECIPE = 9
local ITEM_CLASS_MISCELLANEOUS = 15
local MISCELLANEOUS_PET = 2
local MISCELLANEOUS_MOUNT = 5

local TRADE_TIME_PATTERN = ns.BuildLinePattern(BIND_TRADE_TIME_REMAINING, ".+")
local REFUND_TIME_PATTERN = ns.BuildLinePattern(REFUND_TIME_REMAINING, ".+")
local PET_COUNT_PATTERN = ns.BuildLinePattern(ITEM_PET_KNOWN, "(%d+)")

-- Toys share no item class, so an owned one is told by the Toy Box.
local function GetKnownItemKind(itemId)
	local _, _, _, _, _, classId, subclassId = GetItemInfoInstant(itemId)
	if classId == ITEM_CLASS_RECIPE then
		return "knownRecipe"
	end
	if not ns.HAS_COLLECTIONS then
		return nil
	end
	local isCompanion = classId == ITEM_CLASS_MISCELLANEOUS
		and (subclassId == MISCELLANEOUS_PET or subclassId == MISCELLANEOUS_MOUNT)
	if isCompanion or (PlayerHasToy and PlayerHasToy(itemId)) then
		return "knownCollectible"
	end
	return nil
end

-- A second way to tell a learned mount, for a client whose mount tooltip doesn't say "Already known".
local function IsMountCollected(itemId)
	if not (C_MountJournal and C_MountJournal.GetMountFromItem and C_MountJournal.GetMountInfoByID) then
		return false
	end
	local mountId = C_MountJournal.GetMountFromItem(itemId)
	return mountId ~= nil and select(11, C_MountJournal.GetMountInfoByID(mountId)) == true
end

--[[
    Why the copy in this slot is or isn't spent: "spent", or the reason it is
    kept. A recipe's tooltip goes on to show the item it makes, whose name
    opens with a line break, and that item may be a pet or toy with a known
    line of its own. So a recipe's Soulbound and known lines count only above
    that break, and a pet count never counts for a recipe.
]]
local function GetKnownSlotState(kind, itemId, bag, slot)
	if not (ITEM_SOULBOUND and ITEM_SPELL_KNOWN and TRADE_TIME_PATTERN and REFUND_TIME_PATTERN) then
		return "unreadable"
	end
	local lines = ns.ReadSlotLines(bag, slot)
	if not lines then
		return "unreadable"
	end

	local isRecipe = kind == "knownRecipe"
	local isSoulbound, isKnown, isBelowPetLimit, isMadeItem = false, false, false, false
	for index, line in ipairs(lines) do
		if line:find(TRADE_TIME_PATTERN) then
			return "tradeable"
		elseif line:find(REFUND_TIME_PATTERN) then
			return "refundable"
		end
		if isRecipe and index > 1 and line:find("^[\r\n]") then
			isMadeItem = true
		end
		if not isMadeItem then
			if line == ITEM_SOULBOUND then
				isSoulbound = true
			elseif line == ITEM_SPELL_KNOWN then
				isKnown = true
			elseif not isRecipe and PET_COUNT_PATTERN then
				local owned, limit = line:match(PET_COUNT_PATTERN)
				if owned then
					isKnown = true
					isBelowPetLimit = tonumber(owned) < tonumber(limit)
				end
			end
		end
	end

	if not isSoulbound then
		return "notSoulbound"
	elseif isBelowPetLimit then
		return "learnable"
	elseif isKnown or (not isRecipe and IsMountCollected(itemId)) then
		return "spent"
	end
	return "notKnown"
end

--[[
    The game refuses to destroy a few recipes (ns.UNDESTROYABLE_ITEMS), so one
    of those no merchant buys isn't junk: nothing could be done with it. One
    that sells is, and Features/Eraser.lua leaves it to Auto-Vend.
]]
function ns:GetKnownItemReason(itemId, sellPrice, bag, slot)
	if (sellPrice or 0) == 0 and (ns.UNDESTROYABLE_ITEMS or {})[itemId] then
		return nil
	end
	local kind = GetKnownItemKind(itemId)
	if kind and GetKnownSlotState(kind, itemId, bag, slot) == "spent" then
		return kind
	end
	return nil
end

-- The known-item check's kind and its answer for one slot, for the Diagnostic Tools Bag Items report.
function ns:GetKnownItemState(itemId, bag, slot)
	local kind = GetKnownItemKind(itemId)
	return kind, kind and GetKnownSlotState(kind, itemId, bag, slot)
end

--[[
    A newly learned recipe can turn a spare copy already in the bags into junk,
    and one learned from a trainer brings no bag update. Toys, mounts and pets
    are learned from the bag item itself, but the spare's tooltip can catch up
    after that bag update, so each has its event too. Nothing to do before the
    database opens: login repaints once it has.
]]
local function RefreshKnownItems()
	if ns.db then
		ns:RefreshWhenOutOfCombat()
	end
end

function ns:OnNewRecipeLearned()
	RefreshKnownItems()
end

function ns:OnNewToyAdded()
	RefreshKnownItems()
end

function ns:OnNewMountAdded()
	RefreshKnownItems()
end

function ns:OnNewPetAdded()
	RefreshKnownItems()
end
