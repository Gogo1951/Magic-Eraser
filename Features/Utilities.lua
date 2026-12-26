local _, ns = ...

--------------------------------------------------------------------------------
-- Colors
--------------------------------------------------------------------------------

--[[
    The raw hex palette lives in Data/Data.lua (ns.PALETTE); the derived escape
    strings and the accessor live here, because Data files hold no logic. COLORS
    is file-local -- consumers never read it directly; they call ns.GetColor(key)
    (aliased once per file as `local GetColor = ns.GetColor`). Color constants
    carry no |cff prefix -- it is prepended once here, and |r is appended at each
    call site.
]]
local COLOR_PREFIX = "|cff"

local COLORS = {}
for key, hex in pairs(ns.PALETTE) do
	COLORS[key] = COLOR_PREFIX .. hex
end

function ns.GetColor(key)
	return COLORS[key] or COLORS.TEXT
end

--------------------------------------------------------------------------------
-- Displayed Item
--------------------------------------------------------------------------------

--[[
    The item a tooltip is showing, as its name and link. WoW Forever ships
    TooltipUtil.GetDisplayedItem, and there GameTooltip:GetItem survives only as
    a wrapper around it that Blizzard has marked for removal. Classic Era and TBC
    Anniversary load no TooltipUtil and answer through GetItem itself. Resolved
    once at load, modern first; both halves are rows in the Diagnostic Tools API
    report.
]]
ns.GetDisplayedItem = (TooltipUtil and TooltipUtil.GetDisplayedItem) or function(tooltip)
	return tooltip:GetItem()
end

--------------------------------------------------------------------------------
-- Item Stats
--------------------------------------------------------------------------------

--[[
    An item's stat table from its link. WoW Forever ships C_Item.GetItemStats;
    Classic Era and TBC Anniversary have only the legacy global GetItemStats,
    which returns the same table. Resolved once at load, modern first; both are
    rows in the Diagnostic Tools API report.
]]
ns.GetItemStats = C_Item.GetItemStats or GetItemStats

--------------------------------------------------------------------------------
-- Tooltip Text
--------------------------------------------------------------------------------

--[[
    Tooltip text as plain lines, a right-hand column kept after " >> ". Color
    escapes are stripped so each line reads as its words.
]]
local SCAN_TOOLTIP_NAME = "MagicEraserScanTooltip"
local scanTooltip

local function PlainText(text)
	if type(text) ~= "string" then
		return nil
	end
	return (text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cn[^:]*:", ""):gsub("|r", ""))
end

local function JoinTooltipLine(left, right)
	left = PlainText(left) or ""
	right = PlainText(right)
	if right and right ~= "" then
		return left .. " >> " .. right
	end
	return left
end

local function CollectDataLines(data)
	local lines = {}
	for _, line in ipairs(data and data.lines or {}) do
		lines[#lines + 1] = JoinTooltipLine(line.leftText, line.rightText)
	end
	return lines
end

-- The hidden scan tooltip, cleared and ready for one Set* call.
local function PrepareScanTooltip()
	if not scanTooltip then
		scanTooltip = CreateFrame("GameTooltip", SCAN_TOOLTIP_NAME, nil, "GameTooltipTemplate")
	end
	scanTooltip:SetOwner(WorldFrame, "ANCHOR_NONE")
	scanTooltip:ClearLines()
	return scanTooltip
end

local function CollectScanLines()
	local lines = {}
	for index = 1, scanTooltip:NumLines() do
		local left = _G[SCAN_TOOLTIP_NAME .. "TextLeft" .. index]
		local right = _G[SCAN_TOOLTIP_NAME .. "TextRight" .. index]
		lines[#lines + 1] = JoinTooltipLine(left and left:GetText(), right and right:IsShown() and right:GetText())
	end
	scanTooltip:Hide()
	return lines
end

--[[
    One container slot's tooltip as plain lines, for what belongs to that one
    copy alone: the <Made by> line a crafted item carries is never on the item
    id's tooltip. C_TooltipInfo hands the lines over as data where the client
    ships GetBagItem (WoW Forever); elsewhere they are read off the hidden scan
    tooltip, which is never shown (Classic Era and TBC Anniversary).

    The one slot neither GetBagItem nor SetBagItem reaches is the main bank
    window on Classic Era and TBC Anniversary (ns.LEGACY_BANK_CONTAINER below),
    which the client reads as an inventory slot, the way its own BankFrame does.
    Returns nil when the slot cannot be read at all. Callers protect it.
]]
local GetBankInventorySlot = BankButtonIDToInvSlotID
local SLOT_DATA_GETTERS = C_TooltipInfo
	and C_TooltipInfo.GetBagItem
	and { bag = C_TooltipInfo.GetBagItem, inventory = C_TooltipInfo.GetInventoryItem }

function ns.GetSlotTooltipLines(bag, slot)
	local inventorySlot = bag == ns.LEGACY_BANK_CONTAINER and GetBankInventorySlot and GetBankInventorySlot(slot)
	if bag == ns.LEGACY_BANK_CONTAINER and not inventorySlot then
		return nil
	end

	if SLOT_DATA_GETTERS then
		if inventorySlot then
			local getInventory = SLOT_DATA_GETTERS.inventory
			return getInventory and CollectDataLines(getInventory("player", inventorySlot)) or nil
		end
		return CollectDataLines(SLOT_DATA_GETTERS.bag(bag, slot))
	end

	local tooltip = PrepareScanTooltip()
	if inventorySlot then
		tooltip:SetInventoryItem("player", inventorySlot)
	else
		tooltip:SetBagItem(bag, slot)
	end
	return CollectScanLines()
end

--[[
    A client tooltip string turned into a pattern that finds its line, each
    placeholder (%s, %d, %1$s) read as match. Nil when the client has no such
    string or it holds no placeholder, and whatever needs the pattern then
    keeps the item.
]]
local PLACEHOLDER = "%%%d?%$?[sd]"

function ns.BuildLinePattern(template, match)
	if type(template) ~= "string" or not template:find(PLACEHOLDER) then
		return nil
	end
	local pattern = template:gsub(PLACEHOLDER, "\001")
	pattern = pattern:gsub("[%^%$%(%)%.%[%]%*%+%-%?%%]", "%%%0")
	return (pattern:gsub("\001", function()
		return match
	end))
end

-- One slot's tooltip lines, or nil when they can't be read: no slot, a read that throws, or an empty tooltip.
function ns.ReadSlotLines(bag, slot)
	if not (bag and slot and ns.GetSlotTooltipLines) then
		return nil
	end
	local isRead, lines = pcall(ns.GetSlotTooltipLines, bag, slot)
	if not (isRead and type(lines) == "table" and lines[1] and lines[1] ~= "") then
		return nil
	end
	return lines
end

--------------------------------------------------------------------------------
-- Formatting
--------------------------------------------------------------------------------

local format, insert, floor = string.format, table.insert, math.floor

--[[
    An item link without the square brackets around its name, which is how
    Magic Eraser shows an item outside chat: the Erase Confirmation dialog
    and the Erase Lowest window. Chat lines keep the
    brackets (ns:PrintMessage). Only the brackets inside a hyperlink's
    |h...|h text go; the link itself still hovers, clicks and shift-clicks as
    before, and any other text passes through untouched.
]]
function ns:StripLinkBrackets(text)
	return (text:gsub("(|H[^|]*|h)%[(.-)%]|h", "%1%2|h"))
end

function ns:FormatCommaNumber(number)
	return (tostring(number):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

--[[
    Copper split into the coins shown, each with its digits. A whole amount of
    one coin stands alone (123g, 40s). Otherwise the first coin shown takes no
    leading zero, and every coin after it takes two digits (1g 05s 00c,
    1s 12c, 3c). Both money formats below draw from this.
]]
local function MoneyParts(rawValue)
	local value = math.max(rawValue or 0, 0)

	local gold = floor(value / 10000)
	local silver = floor((value % 10000) / 100)
	local copper = value % 100
	local parts = {}

	if gold > 0 then
		insert(parts, { "GOLD", ns:FormatCommaNumber(gold) })
		if silver == 0 and copper == 0 then
			return parts
		end
		insert(parts, { "SILVER", format("%02d", silver) })
	elseif silver > 0 then
		insert(parts, { "SILVER", format("%d", silver) })
		if copper == 0 then
			return parts
		end
	end

	if gold > 0 or silver > 0 then
		insert(parts, { "COPPER", format("%02d", copper) })
	else
		insert(parts, { "COPPER", format("%d", copper) })
	end

	return parts
end

local COIN_LETTERS = { GOLD = "g", SILVER = "s", COPPER = "c" }

-- Money for chat: white digits, then the coin's letter in its color.
function ns:FormatCurrency(rawValue)
	local out = {}
	for _, part in ipairs(MoneyParts(rawValue)) do
		local coin, digits = part[1], part[2]
		insert(out, format(COLORS.TEXT .. "%s|r|cff%s%s|r", digits, ns.CURRENCY_COLORS[coin], COIN_LETTERS[coin]))
	end
	return table.concat(out, " ")
end

local COIN_ICONS = {
	GOLD = "|TInterface\\MoneyFrame\\UI-GoldIcon:0|t",
	SILVER = "|TInterface\\MoneyFrame\\UI-SilverIcon:0|t",
	COPPER = "|TInterface\\MoneyFrame\\UI-CopperIcon:0|t",
}

-- Money for a window or menu: white digits, then the coin's icon at line height.
function ns:FormatCoins(rawValue)
	local out = {}
	for _, part in ipairs(MoneyParts(rawValue)) do
		insert(out, COLORS.TEXT .. part[2] .. "|r" .. COIN_ICONS[part[1]])
	end
	return table.concat(out, " ")
end

--------------------------------------------------------------------------------
-- Bag Space
--------------------------------------------------------------------------------

local GetContainerNumFreeSlots = C_Container.GetContainerNumFreeSlots
local GetContainerNumSlots = C_Container.GetContainerNumSlots

local BAG_SLOTS = ns.LAST_BAG_INDEX

--[[
    Free general-purpose bag slots, or nil when the container API has no data yet.

    Specialty bags -- soul bags, quivers, ammo pouches, profession bags -- are
    excluded: ordinary loot can't go there, so their free slots are useless to
    the callers. GogoLoot's Speedy-Loot budget is deliberately conservative in
    exactly the same way.

    Return nil, not 0, when no container has answered yet. Summing "(bagFree or
    0)" across bags can't tell "the API has no data yet" apart from "zero free
    slots": mid-loading-screen every container reads nil, so the total collapses
    to 0 and reads as bags-full. Reporting "unknown" instead lets the caller skip
    rather than act on space the player actually has.

    Readiness is judged from the data itself: the backpack always has slots and
    always answers once the inventory is loaded, so a zero slot total, or no bag
    answering at all, means nothing is loaded yet.

    Shared by the bag-space warning (Bag-Warnings.lua), the bank-retrieval
    budget (Bank-Retrieval.lua) and the Erase Lowest window
    (Loot-Make-Room.lua), which is what puts it here rather than in any one.
]]
function ns:CountFreeBagSlots()
	local free, totalSlots, answered = 0, 0, 0
	for bag = 0, BAG_SLOTS do
		totalSlots = totalSlots + (GetContainerNumSlots(bag) or 0)

		local bagFree, bagFamily = GetContainerNumFreeSlots(bag)
		-- 0 is truthy in Lua, so this rejects only a missing reading, never a full bag.
		if bagFree then
			answered = answered + 1
			if bagFamily == 0 or bagFamily == nil then
				free = free + bagFree
			end
		end
	end

	if totalSlots == 0 or answered == 0 then
		return nil
	end
	return free
end

--------------------------------------------------------------------------------
-- Carried Bags
--------------------------------------------------------------------------------

--[[
    Every container the player carries, built once at load: the backpack and
    the equippable bags, then the reagent bag on clients that number their bank
    as character bank tabs (WoW Forever, where container 5 is a reagent bag).
    Classic Era and TBC Anniversary define Enum.BagIndex.ReagentBag as 5 too,
    but their own BankFrame.lua numbers bank bag N as container N +
    NUM_BAG_SLOTS, so 5 there is the first bank bag and never carried. Every
    carried-bag scan walks this list, and ns.IS_CARRIED_BAG answers the range
    tests. ns:CountFreeBagSlots above stays on the general bags, since ordinary
    loot can't go in a reagent bag.
]]
ns.CARRIED_BAGS = {}
ns.IS_CARRIED_BAG = {}
do
	for bag = 0, BAG_SLOTS do
		ns.CARRIED_BAGS[#ns.CARRIED_BAGS + 1] = bag
	end
	local bagIndex = Enum.BagIndex
	local reagentBag = bagIndex and bagIndex.CharacterBankTab_1 and bagIndex.ReagentBag
	if reagentBag then
		ns.CARRIED_BAGS[#ns.CARRIED_BAGS + 1] = reagentBag
	end
	for _, bag in ipairs(ns.CARRIED_BAGS) do
		ns.IS_CARRIED_BAG[bag] = true
	end
end

--------------------------------------------------------------------------------
-- Bank Containers
--------------------------------------------------------------------------------

--[[
    The containers Bank Retrieval scans, built once at load. WoW Forever numbers
    its bank the modern way, as character bank tabs, and there -1 is the keyring
    and 5 the reagent bag; Classic Era and TBC Anniversary keep BANK_CONTAINER
    plus the bank bags right after the carried bags, with fallbacks for a client
    that never defined those globals. The account-wide Warband tabs are never
    included: Bank Retrieval pulls from the character's own bank only.
    ns.IS_BANK_BAG answers the same set as a lookup, for the junk tint.
]]
ns.BANK_CONTAINERS = {}
ns.IS_BANK_BAG = {}
do
	local bagIndex = Enum.BagIndex
	if bagIndex and bagIndex.CharacterBankTab_1 then
		local tab = 1
		while bagIndex["CharacterBankTab_" .. tab] do
			ns.BANK_CONTAINERS[tab] = bagIndex["CharacterBankTab_" .. tab]
			tab = tab + 1
		end
	else
		ns.LEGACY_BANK_CONTAINER = BANK_CONTAINER or -1
		ns.BANK_CONTAINERS[1] = ns.LEGACY_BANK_CONTAINER
		for bag = BAG_SLOTS + 1, BAG_SLOTS + (NUM_BANKBAGSLOTS or 6) do
			ns.BANK_CONTAINERS[#ns.BANK_CONTAINERS + 1] = bag
		end
	end
	for _, bag in ipairs(ns.BANK_CONTAINERS) do
		ns.IS_BANK_BAG[bag] = true
	end
end

--------------------------------------------------------------------------------
-- Character Lists
--------------------------------------------------------------------------------

--[[
    The Protect List and the Erase List are built to one shape, so both read
    and write through these, named by their saved key ("ignoreList" or
    "eraseList"). Each list has a per-character copy in char, AceDB's
    per-character scope, so it stays with the character whatever profile is
    active, and an account-wide twin in global. Both are created on first use,
    so a brand-new character simply starts empty, and both return nil only
    before the database exists.
]]
local function GetOrCreateList(scope, listKey)
	local list = scope[listKey]
	if type(list) ~= "table" then
		list = {}
		scope[listKey] = list
	end
	return list
end

function ns:GetCharacterList(listKey)
	return ns.db and GetOrCreateList(ns.db.char, listKey) or nil
end

function ns:GetAccountList(listKey)
	return ns.db and GetOrCreateList(ns.db.global, listKey) or nil
end

--[[
    One list looked up by the scope key the list panels use: the global
    sentinel (ns.LIST_SCOPE_GLOBAL), the character being played
    (ns.db.keys.char: "Name - Realm" on realm clients, "First Last" on WoW
    Forever), or any other character on the account.

    The character being played resolves through ns.db.char rather than the raw
    saved table, so an edit lands on the very list the eraser reads and applies
    live. Every other character is read straight out of ns.db.sv.char, because
    AceDB only materializes the character you are on -- and it strips
    default-valued tables at logout, so a character who never added an entry
    has no stored list. A read returns nil in those cases; a write passes
    createIfMissing and builds what it needs on the spot.
]]
function ns:GetCharacterListForScope(listKey, scopeKey, createIfMissing)
	if not (ns.db and scopeKey) then
		return nil
	end

	if scopeKey == ns.LIST_SCOPE_GLOBAL then
		return ns:GetAccountList(listKey)
	end

	if scopeKey == ns.db.keys.char then
		return ns:GetCharacterList(listKey)
	end

	local characters = ns.db.sv and ns.db.sv.char
	if not characters then
		return nil
	end

	local charData = characters[scopeKey]
	if type(charData) ~= "table" then
		if not createIfMissing then
			return nil
		end
		charData = {}
		characters[scopeKey] = charData
	end

	local list = charData[listKey]
	if type(list) ~= "table" then
		if not createIfMissing then
			return nil
		end
		list = {}
		charData[listKey] = list
	end

	return list
end

--[[
    Drop one item from every character's copy of a list, for an item that has
    just joined the account-wide twin. The live table behind ns.db.char is the
    same table as its sv.char entry, so the loop covers the current character
    too -- but only once AceDB has materialized it, hence the direct pass
    afterwards.
]]
function ns:ClearFromEveryCharacter(listKey, itemId)
	local characters = ns.db.sv and ns.db.sv.char
	if characters then
		for _, charData in pairs(characters) do
			if type(charData) == "table" and type(charData[listKey]) == "table" then
				charData[listKey][itemId] = nil
			end
		end
	end

	local list = ns:GetCharacterList(listKey)
	if list then
		list[itemId] = nil
	end
end

--------------------------------------------------------------------------------
-- Characters
--------------------------------------------------------------------------------

--[[
    Every character on the account that has per-character data, plus the one
    being played, as AceDB char keys ("Name - Realm" on realm clients, "First
    Last" on WoW Forever) sorted as plain strings. The list
    panels draw one tree node per key. Characters live in AceDB's char scope,
    not in profiles: every character shares the Default profile, so profile
    names say nothing about who has a list.
]]
function ns:GetCharacterKeys()
	local keys, seen = {}, {}
	local current = ns.db and ns.db.keys and ns.db.keys.char
	if current then
		keys[1] = current
		seen[current] = true
	end
	for charKey in pairs((ns.db and ns.db.sv and ns.db.sv.char) or {}) do
		if not seen[charKey] then
			seen[charKey] = true
			keys[#keys + 1] = charKey
		end
	end
	table.sort(keys)
	return keys
end

--[[
    A character key in its class color, for the list panels' trees. The
    character being played answers from UnitClass; any other one from the
    classToken it saved at its last login. A character that hasn't logged in
    since that was recorded keeps the tree's default color.
]]
function ns:GetCharacterDisplayName(charKey)
	local classToken
	if ns.db and charKey == ns.db.keys.char then
		local _, token = UnitClass("player")
		classToken = token
	else
		local charData = ns.db and ns.db.sv and ns.db.sv.char and ns.db.sv.char[charKey]
		classToken = type(charData) == "table" and charData.classToken or nil
	end
	local hex = classToken and ns.CLASS_COLORS[classToken]
	if not hex then
		return charKey
	end
	return COLOR_PREFIX .. hex .. charKey .. "|r"
end
