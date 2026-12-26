local _, ns = ...

--------------------------------------------------------------------------------
-- Locals
--------------------------------------------------------------------------------

local GetItemInfo = C_Item.GetItemInfo
local GetItemSpell = C_Item.GetItemSpell
local GetItemStats = ns.GetItemStats
local ipairs = ipairs

--[[
    What counts as junk: the verdict the eraser, the junk tint, Auto-Vend,
    Bank Retrieval and the quest alerts all share. Features/Eraser.lua finds and
    erases the next item; this file only answers whether an item qualifies.
]]

--------------------------------------------------------------------------------
-- Quest State
--------------------------------------------------------------------------------

function ns:IsQuestCompleted(questId)
	return C_QuestLog.IsQuestFlaggedCompleted(questId)
end

--[[
    A quest-starting item is spent for one of two reasons, and the second needs
    no quest state at all: either the quest it hands out is already flagged
    complete, or this character's race or class can never take that quest, which
    makes the item dead weight from the moment it drops. A Goldshire Gift
    Voucher on a Tauren is the cheap case, a Paladin-only Tome of Divinity on a
    Rogue the other.

    The first reason gives way when the item also has a row in
    ALLOWED_DELETE_QUEST_ITEMS: that row is keyed to the last quest that still
    needs the item, which can come after the one it starts. Ensorcelled
    Parchment starts 551 but is carried on to 554.

    Masks come from quest_template and are omitted from the data when the quest
    is unrestricted, so a nil or 0 mask always means "no gate here" rather than
    "nobody qualifies".

    A race or class with no bit in Data/Data.lua must never read as shut out
    of every gated quest. A race without one (WoW Forever's Skyborne) is gated
    by faction alone: only a mask naming none of its side's races, an
    other-faction quest, keeps it out. A class without one is never gated.
]]
local playerRaceBit, playerClassBit, playerSideBits

local function GetPlayerBits()
	if not playerRaceBit then
		local _, raceToken = UnitRace("player")
		local _, classToken = UnitClass("player")
		playerRaceBit = (raceToken and ns.RACE_BITS[raceToken]) or 0
		playerClassBit = (classToken and ns.CLASS_BITS[classToken]) or 0
	end
	if playerRaceBit == 0 and not playerSideBits then
		-- Not cached until the faction answers: nil leaves the race ungated meanwhile.
		playerSideBits = ns.SIDE_RACE_BITS[UnitFactionGroup("player") or ""]
	end
	return playerRaceBit, playerClassBit, playerSideBits
end

--[[
    The bits the quest-starter gate compares, for the Diagnostic Tools Eraser
    Context. The third, the player's side, is set only for a race with no bit
    of its own.
]]
function ns:GetPlayerQuestBits()
	return GetPlayerBits()
end

local function IsGatedOut(mask, playerBit)
	return mask and mask ~= 0 and playerBit ~= 0 and bit.band(mask, playerBit) == 0
end

local function IsRaceGatedOut(mask, raceBit, sideBits)
	if raceBit ~= 0 then
		return IsGatedOut(mask, raceBit)
	end
	return IsGatedOut(mask, sideBits or 0)
end

function ns:GetQuestStarterReason(itemId)
	local entry = (ns.ALLOWED_DELETE_QUEST_STARTING_ITEMS or {})[itemId]
	if not entry then
		return nil
	end

	local raceBit, classBit, sideBits = GetPlayerBits()
	if IsRaceGatedOut(entry[2], raceBit, sideBits) or IsGatedOut(entry[3], classBit) then
		return "questIneligible"
	end

	if not (ns.ALLOWED_DELETE_QUEST_ITEMS or {})[itemId] and self:IsQuestCompleted(entry[1]) then
		return "quest"
	end

	return nil
end

--------------------------------------------------------------------------------
-- Evaluation
--------------------------------------------------------------------------------

--[[
    The player level at which a consumable counts as outgrown. Normally ten
    levels past the item's own use level; the starter food and drink usable below
    level 5 are the exception, and go at 5 flat rather than lingering in the bags
    until 11 -- by 5 the player has already replaced them.

    The use level is read from the flavor folder's Consumables file
    ([itemId] = { useLevel, alwaysKept }), never from the item info's
    requiredLevel: static data answers on a cold item cache and does not shift
    between client versions (Style Guide → DATA).

    alwaysKept marks the best water, food of each type and food-and-water the
    client's vendors sell, and the best its mages conjure, which never count as
    outgrown. Each Consumables file's notes say how its best were found.

    No row carries a zone: zone-limited food such as the Arathi Basin and
    Warsong Gulch rations is outgrown by level like any other food, and a
    zone-limited quest item goes when its quest does.
]]
local CONSUMABLE_OUTGROWN_DELTA = 10
local CONSUMABLE_STARTER_LEVEL = 5

local function GetConsumableEraseLevel(useLevel)
	if useLevel < CONSUMABLE_STARTER_LEVEL then
		return CONSUMABLE_STARTER_LEVEL
	end
	return useLevel + CONSUMABLE_OUTGROWN_DELTA
end

--[[
    Meat and fish a cooking recipe uses outgrow the same way food does, ten
    levels on (five flat for the lowest), from the level in the flavor
    folder's Meat-Fish file ([itemId] = { level }): the use level for raw fish
    you can eat as caught, the item level for meat you can only cook. Their
    own kind, unchecked by default, so a fisher or cook keeps what they gather.
]]
local GetMeatFishEraseLevel = GetConsumableEraseLevel

--[[
    The player level at which an arrow or bullet counts as outgrown: the moment
    the player can use a better kind a vendor sells, with no ten-level wait the
    way food has. A hunter buys the new tier on the spot, so the old stack is
    dead weight from that level on. Where nothing a vendor sells is better, as
    with Jagged Arrows on Classic Era, there is no such level and the row is
    never junk.

    The level comes from the flavor folder's Ammo file
    ([itemId] = { useLevel, nextTierLevel }), for the same cold-cache reason
    as the consumable use level. The use level is carried for Validate Data
    and is not part of the rule.
]]
local function GetAmmoEraseLevel(nextTierLevel)
	return nextTierLevel
end

-- The level PLAYER_LEVEL_UP reported, since UnitLevel may lag the event itself.
local levelUpLevel = 0

function ns:NoteLevelUp(level)
	if type(level) == "number" then
		levelUpLevel = level
	end
end

--[[
    Consumable and ammo eligibility is gated on the player's level (see
    GetConsumableEraseLevel and GetAmmoEraseLevel above), so leveling up can
    newly qualify outgrown food or ammo, and a ding brings no bag update. The
    rescan uses the event's own level, because UnitLevel may not be updated yet
    when the event fires. A ding in combat waits for combat to end, as a bag
    update does.
]]
function ns:OnPlayerLevelUp(level)
	ns:NoteLevelUp(level)
	ns:RefreshWhenOutOfCombat()
end

-- The level the consumable and ammo rules compare against.
function ns:GetJunkRulesLevel()
	return math.max(UnitLevel("player"), levelUpLevel)
end

--[[
    White gear is decided by rule, the way grays are, rather than looked up in a
    list: a white weapon that deals damage, or a white piece of worn armor that
    carries armor. The rule reads the client the player is on, so it covers
    whites a world DB doesn't know and items whose quality differs between
    clients, with no rows to maintain.

    Every check fails toward keeping. An item the rule cannot place is kept, and
    so is anything that looks like more than trash:

      - Subclasses are allowlists, so one a later client adds or repurposes is
        kept rather than erased: armor subclass 5 is the unused Buckler in the
        WotLK DB and Cosmetic on modern clients. Weapon subclass 14 holds the
        profession tools and 20 the fishing poles; armor subclass 0 holds rings,
        necks, trinkets, off-hand frills, shirts and tabards.
      - Shirt and tabard slots are vanity whatever subclass they carry.
      - An item level of 0, or none at all, is kept as unreadable. Item level
        1 is not a keep signal: every Classic starter boot and the Worn
        Wooden Shield and Buckler sit there. The ilvl-1 whites worth keeping
        (Black Tuxedo, Dress Shoes, the Fire Festival crown and mantle) are
        in ns.KEEP_EQUIPMENT with the rest of the formal wear.
      - Quest binding or an on-use spell (Borrowed Broom) marks an item as
        something other than trash.
      - The weapon has to deal damage and the armor has to carry armor, read
        through GetItemStats. That is what separates worn gear from costume
        pieces with none.

    What no structural signal can see is ns.KEEP_EQUIPMENT, in the flavor
    folder's Equipment file: formal wear with real armor values, an Equip:
    effect such as the Lucky Fishing Hat's (GetItemSpell reports Use: spells
    only), and whites a quest takes back at turn-in. A player who wants a kept
    item gone lists it; the Erase List is checked ahead of every rule.

    The verdict depends only on static item data, so it is worked out once per
    item id and remembered for the session: every scan asks again (the eraser,
    Auto-Vend, Bank Retrieval and each tint repaint), and GetItemStats builds
    a new table on every call.
    A read the item cache cannot answer yet is not remembered, so the item is
    asked about again rather than settled as kept.
]]
local ITEM_CLASS_WEAPON = 2
local ITEM_CLASS_ARMOR = 4
local BIND_TYPE_QUEST = 4

-- 11, 12 and 17 are left out as well: no real item uses them.
local WEAPON_SUBCLASSES = {
	[0] = true, -- One-Handed Axes
	[1] = true, -- Two-Handed Axes
	[2] = true, -- Bows
	[3] = true, -- Guns
	[4] = true, -- One-Handed Maces
	[5] = true, -- Two-Handed Maces
	[6] = true, -- Polearms
	[7] = true, -- One-Handed Swords
	[8] = true, -- Two-Handed Swords
	[9] = true, -- Warglaives
	[10] = true, -- Staves
	[13] = true, -- Fist Weapons
	[15] = true, -- Daggers
	[16] = true, -- Thrown
	[18] = true, -- Crossbows
	[19] = true, -- Wands
}

local ARMOR_SUBCLASSES = {
	[1] = true, -- Cloth
	[2] = true, -- Leather
	[3] = true, -- Mail
	[4] = true, -- Plate
	[6] = true, -- Shields
}

local VANITY_SLOTS = {
	INVTYPE_BODY = true, -- Shirt
	INVTYPE_TABARD = true,
}

local whiteGearVerdicts = {}

-- True or false once the item is placed; nil while its data is still loading.
local function ReadWhiteGearVerdict(itemId)
	if (ns.KEEP_EQUIPMENT or {})[itemId] or not (GetItemSpell and GetItemStats) then
		return false
	end

	local _, link, _, itemLevel, _, _, _, _, equipLoc, _, _, classId, subclassId, bindType = GetItemInfo(itemId)
	if not link then
		return nil
	end

	local isWeapon = classId == ITEM_CLASS_WEAPON and WEAPON_SUBCLASSES[subclassId]
	local isArmor = classId == ITEM_CLASS_ARMOR and ARMOR_SUBCLASSES[subclassId]
	if not (isWeapon or isArmor) or VANITY_SLOTS[equipLoc] then
		return false
	end
	if (itemLevel or 0) < 1 or bindType == BIND_TYPE_QUEST then
		return false
	end

	local spellName, spellId = GetItemSpell(itemId)
	if spellName or spellId then
		return false
	end

	local stats = GetItemStats(link)
	if not stats then
		return nil
	end
	if isWeapon then
		return (stats.ITEM_MOD_DAMAGE_PER_SECOND_SHORT or 0) > 0
	end
	return (stats.RESISTANCE0_NAME or 0) > 0
end

local function IsWhiteGearTrash(itemId)
	local verdict = whiteGearVerdicts[itemId]
	if verdict == nil then
		verdict = ReadWhiteGearVerdict(itemId)
		whiteGearVerdicts[itemId] = verdict
	end
	return verdict == true
end

--[[
    Crafted gear is the white-gear rule's match that someone made with a
    profession: the stack's own tooltip carries the client's <Made by %s>
    line (ITEM_CREATED_BY). Low tailoring, leatherworking and blacksmithing
    gear is white, so without this split a Linen Cloak made for an alt reads
    as trash and sells the moment the crafter opens a vendor for more thread.
    The "crafted" kind is unchecked by default, so that gear is kept.

    The line belongs to one copy, not to the item id, so it is read off the
    bag slot (ns.ReadSlotLines) on every ask rather than remembered: the
    same slot can hold a crafted copy one moment and a looted one the next.
    Only items the white-gear rule already took are read, which is a handful
    per scan. The pattern comes from the client's own string, so every locale
    matches with no strings of ours.

    Every failure keeps the item: no pattern, no slot, a read that throws, or
    a tooltip that came back empty answers nil, and the rule then names no
    reason at all, so the item is kept until a later scan can read it.
]]
local CREATED_BY_PATTERN = ns.BuildLinePattern(ITEM_CREATED_BY, ".+")

-- The pattern the crafted check matches, for the Diagnostic Tools Eraser Context and Game Names report.
function ns:GetCraftedLinePattern()
	return CREATED_BY_PATTERN
end

-- True when the copy in this slot was crafted, false when it wasn't, nil when that can't be told yet.
local function IsCraftedSlot(bag, slot)
	local lines = CREATED_BY_PATTERN and ns.ReadSlotLines(bag, slot)
	if not lines then
		return nil
	end
	for _, line in ipairs(lines) do
		if line:find(CREATED_BY_PATTERN) then
			return true
		end
	end
	return false
end

--------------------------------------------------------------------------------
-- Holiday Toys
--------------------------------------------------------------------------------

--[[
    Holiday items that are only for show, from the flavor folder's Holiday-Toys
    file. One with a timer of its own is junk right away, since it's gone within
    days whatever the player does. Any other is junk only while its holiday
    isn't running, so last year's leftovers are safe again once it comes back.

    The dates are stored rather than asked of the in-game calendar, which has to
    be opened and answered before it knows anything. The day comes from the
    server's clock, read in the player's own time zone. A holiday with no dates
    reads as running, which keeps its toys.
]]
local function IsHolidayRunning(holiday)
	local dates = (ns.HOLIDAY_DATES or {})[holiday]
	if not dates then
		return true
	end
	local now = date("*t", GetServerTime())
	local range = dates[now.year] or dates
	local firstDay, lastDay = range[1], range[2]
	local today = now.month * 100 + now.day
	if firstDay > lastDay then
		-- Winter Veil runs past New Year.
		return today >= firstDay or today <= lastDay
	end
	return today >= firstDay and today <= lastDay
end

local function GetHolidayToyReason(itemId)
	local holiday, isTimed = unpack(ns.HOLIDAY_TOYS[itemId])
	if isTimed or not IsHolidayRunning(holiday) then
		return "holidayToy"
	end
	return nil
end

-- Whether a toy's holiday is running today, for the Diagnostic Tools Bag Items report.
function ns:IsHolidayRunning(holiday)
	return IsHolidayRunning(holiday)
end

--------------------------------------------------------------------------------
-- Junk Kinds
--------------------------------------------------------------------------------

local DEFAULT_JUNK_KINDS = ns.DATABASE_DEFAULTS.profile.junkKinds

--[[
    Whether the player counts one kind as junk, from the Erasing panel's
    checkboxes: see ns.ERASE_KINDS in Data/Data.lua. An Erase List entry has no
    checkbox and is always junk. A kind with no saved answer takes its default
    from Data/Default-Settings.lua, which is junk for every kind but "crafted",
    "meatFish" and "holidayToy", and anything else unreadable counts as junk.
]]
function ns:IsJunkKind(deleteReason)
	if deleteReason == "manual" then
		return true
	end
	local kinds = ns.db and ns.db.profile.junkKinds
	local isJunk = kinds and kinds[deleteReason]
	if isJunk == nil then
		isJunk = DEFAULT_JUNK_KINDS[deleteReason]
	end
	return isJunk ~= false
end

--[[
    The rules half of the verdict. ns:GetItemDeleteReason below drops the kinds
    the player unchecked, so this only ever answers what the curated data and
    the known-item, gray and white-gear rules say.
]]
local function GetRuleDeleteReason(itemId, rarity, sellPrice, bag, slot)
	--[[
	    The Erase List first, and outside the chain below rather than a branch in
	    it: a listed item is the player's own instruction, so it matches whatever
	    its rarity and whatever the curated databases do or do not say about it.
	    That is the entire point of the list. A white trade good that isn't meat
	    or fish matches no branch below -- not quest, not consumable, not ammo,
	    not equipment, and the gray fallback needs rarity 0 -- so this is the only
	    way one can ever be erased.

	    The Ignore List still wins, and not by a check here. All three scanners
	    gate on ns:IsIgnored before calling this, so an ignored item never
	    reaches this line at all.
	]]
	if ns:IsOnEraseList(itemId) then
		return "manual"
	end

	local playerLevel = ns:GetJunkRulesLevel()
	local questItemDatabase = ns.ALLOWED_DELETE_QUEST_ITEMS or {}
	local questStarterDatabase = ns.ALLOWED_DELETE_QUEST_STARTING_ITEMS or {}
	local consumableDatabase = ns.ALLOWED_DELETE_CONSUMABLES or {}
	local meatFishDatabase = ns.ALLOWED_DELETE_MEAT_FISH or {}
	local ammoDatabase = ns.ALLOWED_DELETE_AMMO or {}
	local holidayToyDatabase = ns.HOLIDAY_TOYS or {}
	-- Used below the data tables, so a quest item is never judged by it, and above the gray and white rules, whatever its quality.
	local knownReason = ns:GetKnownItemReason(itemId, sellPrice, bag, slot)

	--[[
	    Starters are checked alongside quest items rather than after them: most
	    of them appear in both tables, and only the starter entry carries the
	    race and class masks, so an elseif here would shadow the gate that makes
	    the wrong-faction case erasable at all. Either table matching also stops
	    the item falling through to the white-gear and gray rules below, which is
	    what keeps a quest item of either quality safe until its quest is done.
	]]
	if questStarterDatabase[itemId] or questItemDatabase[itemId] then
		local starterReason = ns:GetQuestStarterReason(itemId)
		if starterReason then
			return starterReason
		end
		for _, questId in ipairs(questItemDatabase[itemId] or {}) do
			if ns:IsQuestCompleted(questId) then
				return "quest"
			end
		end
	elseif meatFishDatabase[itemId] then
		local level = meatFishDatabase[itemId][1] or 1
		if playerLevel >= GetMeatFishEraseLevel(level) then
			return "meatFish"
		end
	elseif consumableDatabase[itemId] then
		local useLevel, alwaysKept = consumableDatabase[itemId][1] or 1, consumableDatabase[itemId][2]
		if not alwaysKept and playerLevel >= GetConsumableEraseLevel(useLevel) then
			return "consumable"
		end
	elseif ammoDatabase[itemId] then
		local eraseLevel = GetAmmoEraseLevel(ammoDatabase[itemId][2])
		if eraseLevel and playerLevel >= eraseLevel then
			return "ammo"
		end
	elseif holidayToyDatabase[itemId] then
		return GetHolidayToyReason(itemId)
	elseif knownReason then
		return knownReason
	elseif rarity == 1 and (sellPrice or 0) > 0 and IsWhiteGearTrash(itemId) then
		local isCrafted = IsCraftedSlot(bag, slot)
		if isCrafted == nil then
			return nil
		end
		return isCrafted and "crafted" or "equipment"
	elseif rarity == 0 and (sellPrice or 0) > 0 then
		return "gray"
	end

	return nil
end

-- The rules' verdict before unchecked kinds drop out, for the Diagnostic Tools Bag Items report.
function ns:GetRuleDeleteReason(itemId, rarity, sellPrice, bag, slot)
	return GetRuleDeleteReason(itemId, rarity, sellPrice, bag, slot)
end

-- The remembered white-gear verdict: true for trash, false for kept, nil while its data loads. Same report.
function ns:GetWhiteGearVerdict(itemId)
	return whiteGearVerdicts[itemId]
end

--[[
    The verdict every scanner, the junk tint and Auto-Vend share. A kind the
    player unchecked is not junk anywhere, so it drops out here rather than at
    each caller: never erased, never sold, never pulled from the bank, and
    never tinted in the bags.

    bag and slot name the container slot the item sits in. The crafted check
    and the known-item check read them. Asked about without them, a white
    weapon or armor piece is kept, since nothing else can tell a crafted copy
    from a looted one, and so is a known recipe, toy, mount or pet, since
    nothing else can tell a soulbound copy from one an alt could use.
]]
function ns:GetItemDeleteReason(itemId, rarity, sellPrice, bag, slot)
	local deleteReason = GetRuleDeleteReason(itemId, rarity, sellPrice, bag, slot)
	if deleteReason and not ns:IsJunkKind(deleteReason) then
		return nil
	end
	return deleteReason
end

--[[
    The cap in gold, always one of ns.VALUE_CAP_CHOICES. A saved amount the
    dropdown doesn't offer, such as 0, reads as the smallest choice at or above
    it (the largest if none is), so the dropdown never shows blank and the cap
    the eraser uses is the one it shows.
]]
function ns:GetValueCapGold()
	local saved = (ns.db and ns.db.profile.valueCapGold) or 0
	for _, gold in ipairs(ns.VALUE_CAP_CHOICES) do
		if gold >= saved then
			return gold
		end
	end
	return ns.VALUE_CAP_CHOICES[#ns.VALUE_CAP_CHOICES]
end

--[[
    Maximum Value to Erase. Off by default; switched on, anything worth more than
    the cap stops being an erase candidate, so it is never picked by the mini-map
    button, never counted in the Clutter Report, and never tinted in the bags.

    Judged on the stack's total value rather than the unit price, because the
    stack is what the eraser would actually destroy -- forty grays at two silver
    each is exactly the pile worth guarding, and each one alone never looks like
    much.

    Auto-Vend and Bank Retrieval deliberately do not consult this. The cap exists
    to stop the player losing gold, and selling an over-cap stack hands them that
    gold instead, so the two features that move an item rather than destroy it
    keep working on it.

    An Erase List entry is never capped either, which is why the delete reason is
    passed in. Everything else the cap guards is the add-on picking an item out by
    rule, and a rule can be wrong about what the player values; a listed item is
    not a guess. Capping one would leave the player watching a list they built do
    nothing, with no tint in the bags and no message in chat to say why.
]]
function ns:IsOverValueCap(totalValue, deleteReason)
	if deleteReason == "manual" then
		return false
	end
	if not (ns.db and ns.db.profile.valueCapEnabled) then
		return false
	end
	return (totalValue or 0) > ns:GetValueCapGold() * ns.COPPER_PER_GOLD
end
