local _, ns = ...

-- [itemId] = true, -- Item Name
ns.KEEP_EQUIPMENT = {
	--------------------------------------------------------------------------------
	-- FORMAL WEAR AND EFFECTS
	--------------------------------------------------------------------------------

	[6834] = true, -- Black Tuxedo
	[23323] = true, -- Crown of the Fire Festival
	[6836] = true, -- Dress Shoes
	[23324] = true, -- Mantle of the Fire Festival
	[10053] = true, -- Simple Black Dress
	[6786] = true, -- Simple Dress
	[10036] = true, -- Tuxedo Jacket
	[10035] = true, -- Tuxedo Pants
	[10040] = true, -- White Wedding Dress
	[7996] = true, -- Worn Fishing Hat

	--------------------------------------------------------------------------------
	-- QUEST TURN-INS
	--------------------------------------------------------------------------------

	[5092] = true, -- Charred Razormane Wand
	[2845] = true, -- Copper Axe
	[5093] = true, -- Razormane Backstabber
	[5094] = true, -- Razormane War Shield
	[4616] = true, -- Ryedol's Lucky Pick
	[3421] = true, -- Simple Wildflowers
	[2314] = true, -- Toughened Leather Armor
}

--[[
How We Got the Data

Last Validated
	2026-12-26, wago.tools, WoW Forever 1.60.1.71619

Notes
	- White weapons and armor are judged by rule in Features/Junk-Rules.lua, the way grays are, so this file lists no junk at all: only the white gear that rule would wrongly erase. The rule checks this table before anything else.
	- A kept item is left alone by the eraser, Auto-Vend and Bank Retrieval alike. A player who wants one gone anyway puts it on the Erase List, which is checked ahead of every rule.
	- FORMAL WEAR AND EFFECTS: gear with real armor and nothing else to go on, or an Equip: effect GetItemSpell doesn't report, like the Worn Fishing Hat's fishing bonus. Borrowed Broom needs no row: its on-use spell already keeps it.
	- QUEST TURN-INS: the rule can't see quest data, so a white item a quest takes back would be erased or sold before the player hands it in. A row here keeps it for good. One Quest-Items also lists still goes once its quest is done: that check runs first, so this table never sees it.
	- The QUEST TURN-INS rows are Wowhead's white quest turn-in gear with a sell price for this client, from the listing below, read 2026-10-02.
	- Rechecked 2026-11-14 against the tables below and QuestieDB's Forever quests: white gear the rule would judge (its weapon and armor subclasses, item level above 1, no quest binding, no Use: spell) that a quest takes as an objective and that sells, or that has an Equip: effect. It finds nothing this table lacks.
	- Simple Dress (6786) and Simple Black Dress (10053) added 2026-12-01: build 1.60.1.71139 moved them from armor subclass 0 (Miscellaneous) to 1 (Cloth), so the rule judges them for the first time. Like the White Wedding Dress, each is white cloth formal wear that sells, with no spell and no quest to go on.
	- Exotic Silk Dress (7066) is white cloth formal wear the rule would judge, and is left out as likely unobtainable: QuestieDB, EG Link and its Wowhead page (read 2026-12-22) list no source, and no spell in the tables creates it.
	- Tuxedo Jacket moved from QUEST TURN-INS to FORMAL WEAR AND EFFECTS on 2026-12-22: no quest takes it, and its Equip: effect (Sharp Dresser) is why it's kept.
	- Toughened Leather Armor (2314) is green on this client (ItemSparse.OverallQualityID 2), so the white-gear rule never judges it. Its row stays, harmless, in case a later build turns it white again.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	https://www.wowhead.com/forever/items/quality:1/slot:16:5:8:10:1:23:7:21:2:22:13:15:26:14:3:17:6:9?filter=85%3A1
	https://www.wowhead.com/forever/item=7066

wago.tools
	https://wago.tools/db2/Item?build=1.60.1.71619
	https://wago.tools/db2/ItemSparse?build=1.60.1.71619
	https://wago.tools/db2/SpellEffect?build=1.60.1.71619
	https://wago.tools/db2/ItemEffect?build=1.60.1.71619
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71619

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Forever/foreverQuestDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseQuest.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseItem.lua
]]
