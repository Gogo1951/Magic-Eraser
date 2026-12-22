local _, ns = ...

-- [itemId] = { questId, racesMask, classesMask }, -- Item Name
ns.ALLOWED_DELETE_QUEST_STARTING_ITEMS = {
	--------------------------------------------------------------------------------
	-- 01. World of Warcraft
	--------------------------------------------------------------------------------

	[22970] = { 9301 }, -- A Bloodstained Envelope
	[22972] = { 9299 }, -- A Careworn Note
	[22973] = { 9302 }, -- A Crumpled Missive
	[11446] = { 4264 }, -- A Crumpled Up Note
	[22723] = { 9247 }, -- A Letter from the Keeper of the Rolls
	[2839] = { 361, 690, 0 }, -- A Letter to Yvette
	[22974] = { 9300 }, -- A Ragged Page
	[22975] = { 9304 }, -- A Smudged Document
	[3317] = { 460, 690, 0 }, -- A Talking Head
	[22977] = { 9295 }, -- A Torn Letter
	[280438] = { 97288, 690, 0 }, -- Abominable Head
	[4881] = { 830, 690, 0 }, -- Aged Envelope
	[2794] = { 337, 1101, 0 }, -- An Old History Book
	[2874] = { 373, 1101, 0 }, -- An Unsent Letter
	[21230] = { 8784 }, -- Ancient Qiraji Artifact
	[3668] = { 522, 1101, 0 }, -- Assassin's Contract
	[12564] = { 4881, 690, 0 }, -- Assassination Note
	[18987] = { 7761 }, -- Blackhand's Command
	[13140] = { 5202 }, -- Blood Red Key
	[251270] = { 92415, 1101, 0 }, -- Blood-Stained Parchment
	[268535] = { 95195, 1101, 0 }, -- Bloodied Insignia
	[219930] = { 81766, 1101, 2 }, -- Bloody Missive
	[273658] = { 96294, 690, 0 }, -- Bloody Parchment
	[226526] = { 96524 }, -- Busted Gizmo
	[280390] = { 87451, 690, 0 }, -- Carved Stone Trinket
	[14650] = { 5844, 32, 0 }, -- Camp Narache Gift Voucher
	[12558] = { 4882, 690, 0 }, -- Blue-feathered Necklace
	[5352] = { 968, 1101, 0 }, -- Book: The Powers Below
	[20461] = { 8308 }, -- Brann Bronzebeard's Lost Letter
	[20460] = { 8308 }, -- Brann Bronzebeard's Lost Letter
	[259893] = { 93574 }, -- Corpsefeeder's Carapace
	[4613] = { 708, 1101, 0 }, -- Corroded Black Box
	[277154] = { 96265 }, -- Corrupted Gemstone
	[268579] = { 95189, 1101, 0 }, -- Crest of Lordaeron
	[275521] = { 95204 }, -- Crest of Lordaeron
	[247826] = { 91740, 1101, 0 }, -- Croaky's Head
	[280459] = { 87494 }, -- Crystal Infused Scale
	[274268] = { 96391 }, -- Dark Iron Map
	[14651] = { 5847, 16, 0 }, -- Deathknell Gift Voucher
	[18950] = { 7704 }, -- Chambermaid Pillaclencher's Pillow
	[4926] = { 819, 690, 0 }, -- Chen's Empty Keg
	[5877] = { 1148, 690, 0 }, -- Cracked Silithid Carapace
	[12842] = { 5123 }, -- Crudely-written Log
	[16790] = { 6564, 690, 0 }, -- Damp Note
	[20741] = { 8470 }, -- Deadwood Ritual Totem
	[4854] = { 770, 690, 0 }, -- Demon Scarred Cloak
	[4851] = { 781, 690, 0 }, -- Dirt-stained Map
	[277661] = { 97281 }, -- Dull Storm Orb
	[247862] = { 91746, 1101, 0 }, -- Elmpaw's Head
	[268548] = { 95213 }, -- Empty Powder Keg
	[278049] = { 86613, 1101, 0 }, -- Excavation Tools
	[277190] = { 97236 }, -- Fang of Githyiss
	[263930] = { 93971, 690, 0 }, -- Farholde Scouting Report
	[249698] = { 92070 }, -- Feathered Charm Necklace
	[266427] = { 94885, 1101, 0 }, -- Field Marshal's Log
	[274800] = { 96561 }, -- Fishing Trip
	[23184] = { 9332, 690, 0 }, -- Flame of Darnassus
	[23183] = { 9331, 690, 0 }, -- Flame of Ironforge
	[23179] = { 9324, 1101, 0 }, -- Flame of Orgrimmar
	[23182] = { 9330, 690, 0 }, -- Flame of Stormwind
	[23181] = { 9326, 1101, 0 }, -- Flame of the Undercity
	[23180] = { 9325, 1101, 0 }, -- Flame of Thunder Bluff
	[260247] = { 93609 }, -- Forlorn Necklace
	[253711] = { 92707, 690, 0 }, -- Goliath's Wristguards
	[281147] = { 79362, 1101, 0 }, -- Grant's Shield
	[275723] = { 96877, 690, 0 }, -- Halikor's Hoof
	[271612] = { 95935, 1101, 0 }, -- Head of Scaldaron
	[271613] = { 95936, 690, 0 }, -- Head of Scaldaron
	[13920] = { 5582 }, -- Healthy Dragon Scale
	[243203] = { 90813, 1101, 0 }, -- Humongous Crystal
	[246888] = { 91607, 690, 0 }, -- Humongous Crystal
	[281143] = { 96137, 1101, 0 }, -- Ira's Dagger
	[266889] = { 94926, 1101, 0 }, -- Komuk's Warmaul
	[267137] = { 94973, 690, 0 }, -- Krol'dok Moulding
	[267138] = { 94980, 1101, 0 }, -- Krol'dok Moulding
	[251520] = { 92415, 1101, 0 }, -- Last Scrawlings of Edward Heartweaver
	[6172] = { 1423, 1101, 0 }, -- Lost Supplies
	[281142] = { 96138, 1101, 0 }, -- Merrick's Bow
	[281330] = { 98471, 1101, 0 }, -- Message from the Supreme Magister
	[285963] = { 99043 }, -- Mote of Corruption
	[281031] = { 98424, 690, 0 }, -- Mulgore Expansion Plans
	[227796] = { 95560 }, -- Mysterious 'Darnassian' Scroll
	[247834] = { 91741 }, -- Nibbled-On Book
	[271343] = { 95884 }, -- Note Scrap
	[221497] = { 95599 }, -- Old Key
	[22719] = { 9233 }, -- Omarion's Handbook
	[215468] = { 79945, 1101, 2 }, -- Orders from the Grand Crusader
	[213127] = { 95384 }, -- Partial Mystical Notes
	[259461] = { 93568 }, -- Partially Digested Collar
	[18972] = { 7738 }, -- Perfect Yeti Hide
	[10590] = { 3482 }, -- Pocked Black Box
	[255155] = { 92910 }, -- Precessive Autocognition Assembly
	[211269] = { 78823 }, -- Primitive Drawing
	[18969] = { 7735 }, -- Pristine Yeti Hide
	[269777] = { 95503 }, -- Quicklatch Sparker
	[265476] = { 94490 }, -- Ripped Missive
	[257215] = { 93173 }, -- Rusty Gadget
	[19443] = { 7944 }, -- Sayge's Fortune #25
	[14648] = { 5842, 8, 0 }, -- Shadowglen Gift Voucher
	[17126] = { 6681, 0, 8 }, -- Elegant Letter
	[12771] = { 5083 }, -- Empty Firewater Flask
	[3706] = { 551, 1101, 0 }, -- Ensorcelled Parchment
	[4903] = { 832, 690, 0 }, -- Eye of Burning Shadow
	[20310] = { 1480, 690, 0 }, -- Flayed Demon Skin
	[11668] = { 939, 1101, 0 }, -- Flute of Xavaric
	[12780] = { 5089, 1101, 0 }, -- General Drakkisath's Command
	[1962] = { 178, 1101, 0 }, -- Glowing Shadowhide Pendant
	[10441] = { 6981 }, -- Glowing Shard
	[1307] = { 123, 1101, 0 }, -- Gold Pickup Schedule
	[14646] = { 5805, 1, 0 }, -- Northshire Gift Voucher
	[9370] = { 2978, 690, 0 }, -- Gordunni Scroll
	[9326] = { 2945 }, -- Grime-Encrusted Ring
	[5138] = { 897, 690, 0 }, -- Harvester's Head
	[13250] = { 5262 }, -- Head of Balnazzar
	[227911] = { 84377, 1101, 0 }, -- Head of Rend Blackhand
	[5099] = { 883, 690, 0 }, -- Hoof of Lakota'mani
	[14647] = { 5841, 1101, 0 }, -- Coldridge Valley Gift Voucher
	[20949] = { 8575 }, -- Magical Ledger
	[10000] = { 3181, 1101, 0 }, -- Margol's Horn
	[5179] = { 927, 1101, 0 }, -- Moss-twined Heart
	[6196] = { 1392 }, -- Noboru's Cudgel
	[10589] = { 3374 }, -- Oathstone of Ysera's Dragonflight
	[5102] = { 884, 690, 0 }, -- Owatanka's Tailspike
	[280179] = { 98247, 1101, 0 }, -- Shipping Label
	[280180] = { 98248, 690, 0 }, -- Shipping Label
	[281145] = { 79363, 1101, 0 }, -- Silvia's Sword
	[213421] = { 95534 }, -- Singed Note
	[260347] = { 93644 }, -- Tattered Journal
	[251900] = { 92454 }, -- Thendal Grove Gift Voucher
	[270865] = { 95810, 1101, 0 }, -- Titan Relic
	[270866] = { 95664, 690, 0 }, -- Titan Relic
	[217161] = { 95385 }, -- Torn Mystical Scroll
	[281030] = { 98423, 1101, 0 }, -- Treaty of Understanding
	[275722] = { 96876, 690, 0 }, -- Ukor's Lost Pack
	[14649] = { 5843, 130, 0 }, -- Valley of Trials Gift Voucher
	[10621] = { 3513, 690, 0 }, -- Runed Scroll
	[19423] = { 7937 }, -- Sayge's Fortune #23
	[19424] = { 7938 }, -- Sayge's Fortune #24
	[19452] = { 7945 }, -- Sayge's Fortune #27
	[9250] = { 2876 }, -- Ship Schedule
	[17008] = { 6522, 690, 0 }, -- Small Scroll
	[17115] = { 6661, 1101, 0 }, -- Squirrel Token
	[17116] = { 6662, 1101, 0 }, -- Squirrel Token
	[6775] = { 1642, 1, 2 }, -- Tome of Divinity
	[6916] = { 1646, 4, 2 }, -- Tome of Divinity
	[6776] = { 1649, 1101, 2 }, -- Tome of Valor
	[12563] = { 4903, 690, 0 }, -- Warlord Goretooth's Command
	[5103] = { 885, 690, 0 }, -- Washte Pawne's Feather
	[4433] = { 637, 1101, 0 }, -- Waterlogged Envelope
	[1972] = { 184, 1101, 0 }, -- Westfall Deed
	[268812] = { 95328, 690, 0 }, -- Whispering Horror Residue
	[20742] = { 8471 }, -- Winterfall Ritual Totem
}

--[[
How We Got the Data

Last Validated
	2026-12-22, wago.tools, WoW Forever 1.60.1.71542

Notes
	- Items that hand you a quest when you right-click them. Unlike Quest-Items, which a turn-in consumes, these create the quest, so they're safe to erase for two separate reasons:
		- The quest they start is flagged complete, so the item is spent. If the item also has a row in Quest-Items-Camelot.lua, that row decides instead, since a later quest can still need it: Ensorcelled Parchment starts 551 and is carried on to 554.
		- The player's race or class can never take that quest, so the item is dead weight the moment it drops (an Alliance-only starter in a Horde player's bags, a Paladin tome on a Rogue). That needs no quest state at all.
	- questId is the quest the item starts. racesMask and classesMask are that quest's race and class limits (quest_template.RequiredRaces and RequiredClasses), left off when it has none.
		- Race bits: Human 1, Orc 2, Dwarf 4, NightElf 8, Undead 16, Tauren 32, Gnome 64, Troll 128, BloodElf 512, Draenei 1024. Alliance = 1101, Horde = 690, 0 = no restriction.
		- Skyborne's bits (2^32 Alliance, 2^33 Horde) are left off: the client's bit library holds 32 bits. A Skyborne character is gated by its faction instead, so only a mask naming none of its side's races makes a starter erasable for it (Features/Junk-Rules.lua).
		- Class bits: Warrior 1, Paladin 2, Hunter 4, Rogue 8, Priest 16, DeathKnight 32, Shaman 64, Mage 128, Warlock 256, Druid 1024.
	- Repeatable, daily and weekly quests are left out: their starter can come back, so a completed flag proves nothing. The repeatable flag has gaps (five Craftsman's Writs lack it while the other nineteen in the family have it); the bind rule catches all five.
	- Only starters bound to the looter (bind on pickup, or quest item) are kept. One that doesn't bind can be handed to an alt or another player who does qualify, so deleting it destroys something still useful: Carefully Folded Note and Captain Sanders' Treasure Map, and the five unflagged Writs are unbound too.
	- Poor and common quality only. Plenty of quest starters are epics and legendaries (Dormant Wind Kissed Blade, Frame of Atiesh, Shattered Fragments of Val'anyr, Battered Hilt), and none may ever be erased. Relax the cap only after reading every row.
	- Disabled quests, quest 1 (a dev test entry), and dev-marked or placeholder quests and items are left out.
	- Rows outside the query were added from wago.tools builds 1.60.1.70205 and 1.60.1.70938.
	- Eleven Forever starters came from build 1.60.1.70938: Bloody Missive, Busted Gizmo, Field Marshal's Log, Fishing Trip, Krol'dok Moulding, Mysterious 'Darnassian' Scroll, Orders from the Grand Crusader, Partial Mystical Notes, Partially Digested Collar, Tattered Journal and Torn Mystical Scroll. Each has an ItemSparse.StartQuestID, poor or common quality and a Bonding of 1 or 4, and QuestieDB lists a drop or the client has a spell that creates it. Their race and class limits come from QuestieDB's Forever quest data, since the client's tables don't carry them. QuestieDB doesn't know the quests behind Busted Gizmo and the Mysterious 'Darnassian' Scroll, so those rows have none. It doesn't record whether any of these quests repeat either, and a repeatable quest's row can only fire on race or class.
	- Old Key (221497) came from build 1.60.1.70959: it starts 95599 The Old Key, is poor or common and bound, and QuestieDB's Forever items list an object it drops from. That quest has no race or class limit.
	- Three came on 2026-12-01 (build 1.60.1.71139), once QuestieDB's Forever items listed an NPC each drops from: Feathered Charm Necklace (249698) starts 92070 A Lost Memento, with no race limit (QuestieDB's Forever fixes); Komuk's Warmaul (266889) starts 94926 Drop the Hammer, Alliance only; and Krol'dok Moulding (267137) starts 94973 Krol'dok Moulding, Horde only, the twin of 267138's Alliance quest.
	- Eleven came on 2026-12-10 (build 1.60.1.71346), all poor or common and bound, each listed as likely unobtainable until then. Six because QuestieDB's Forever items now list an NPC or object each drops from: Humongous Crystal (243203, 246888), starting 90813 Pay Dirt! for the Alliance and 91607 for the Horde; Quicklatch Sparker (269777), starting 95503; Carved Stone Trinket (280390), starting 87451 Memories of Rockard, Horde only; Crystal Infused Scale (280459), starting 87494 Microcrystal Contamination, with no race limit (QuestieDB's Forever fixes); and Mote of Corruption (285963), starting 99043. QuestieDB doesn't know the quests behind Quicklatch Sparker and Mote of Corruption, so those rows have no limits. Five because their Wowhead pages list a source (Dropped by, or Reward from for the Forlorn Necklace): Corpsefeeder's Carapace (259893), starting 93574; Forlorn Necklace (260247), starting 93609; Farholde Scouting Report (263930), starting 93971, Horde only; and Head of Scaldaron (271612, 271613), starting 95935 Hail the Dragonslayer for the Alliance and 95936 for the Horde. Race limits come from QuestieDB's Forever quest data, matching EG Link's quest race masks.
	- Corrupted Gemstone (277154) came on 2026-12-10 too, poor or common and bound: its Wowhead page lists the spell Combining Shards (1301752) that makes it from five shards, and it starts 96265 Secret of the Barrow Deeps, which Wowhead shows as one-time with no faction limit. QuestieDB doesn't know the item or the quest, so the row has no limits.
	- Left out as likely unobtainable, because QuestieDB lists no source, no spell in the client's tables creates them, and their Wowhead pages (read 2026-12-10) list none: Forgotten Ashes (247684), Fel-Tainted Remains (254695), Heart of the Obliterator (257126), Bottle of Whispers (268825), Ashen Infused Crystal (269233), Lump of Coal (271870), Neutralizing Concoction (272314), Uninfected Root Sample (274776), Windshaper Ritual Dagger (281331) and Patrol Orders (281629). Also left out: Simple Parchment (6497), which starts dev quest 1, and Book of Deathstones: Mask of Death (191550) and Mud-covered notebook (202641), which QuestieDB has no source or quest for.
	- Head of Rend Blackhand (227911) came on 2026-12-22: EG Link's loot for build 1.60.1.71346 shows it dropping from Warchief Rend Blackhand (10429), and it starts 84377 End of the Dark Horde, Alliance only.
	- Faction limits were added to twenty-eight rows on 2026-12-22, each where QuestieDB and EG Link's quest race masks (build 1.60.1.71542) both name the same faction. Message from the Supreme Magister (281330) is for Alliance Skyborne only, so it holds the Alliance mask.
		- Four rows stay without one because the two sources disagree, QuestieDB saying Alliance and EG Link saying everyone: Dark Iron Map (274268), Empty Powder Keg (268548), Fang of Githyiss (277190) and Nibbled-On Book (247834). Crest of Lordaeron (275521) is the same with Horde. A missing limit only keeps an item longer.
	- EG Link: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Facts only: quest race masks and loot sources, race masks converted to this file's bits. Source: https://github.com/JIVESCORP/eg-link-output-wowf, read 2026-12-22.
	- Read by Features/Junk-Rules.lua and Features/Quest-Item-Alerts.lua.

SQL (CMaNGOS)
	CMaNGOS WotLK world DB (wotlk-db), MySQL 8. item_template.startquest holds the quest an item hands you.

	-- Bonding: 0 = no bind, 1 = bind on pickup, 2 = bind on equip, 3 = bind on use,
	-- 4 = quest item (bound). Only 1 and 4 can never reach another character.
	-- If your schema names the flags differently, check with
	--   SHOW COLUMNS FROM quest_template LIKE '%Flags%';

	WITH starter AS (
	  SELECT it.entry AS item, it.name, it.Quality, it.class, it.subclass,
	         it.SellPrice, it.Bonding,
	         q.entry AS quest, q.Title, q.QuestLevel, q.MinLevel,
	         q.RequiredRaces, q.RequiredClasses
	  FROM item_template it
	  JOIN quest_template q ON q.entry = it.startquest
	  WHERE it.startquest > 0
	    AND q.Method <> 0                 -- skip disabled quests
	    AND (q.SpecialFlags &     1) = 0  -- not repeatable
	    AND (q.QuestFlags   &  4096) = 0  -- not daily
	    AND (q.QuestFlags   & 32768) = 0  -- not weekly
	    AND it.Quality <= 1               -- see header before relaxing this
	    AND it.Bonding IN (1, 4)          -- bound to the looter, see header
	    AND q.entry <> 1                  -- quest 1 is a dev test entry
	    AND q.Title NOT LIKE '%[PH]%'
	    AND q.Title NOT LIKE '%<%'        -- <NYI> and <TXT> dev markers
	    AND q.Title NOT LIKE '%Blahblah%'
	    AND it.name NOT LIKE '%Test%'
	    AND it.name NOT LIKE '%[PH]%'
	    AND it.name NOT LIKE '%UNUSED%'
	    AND it.name NOT LIKE '%DEPRECATED%'
	    AND it.name NOT LIKE 'OLD %'
	    AND it.name NOT LIKE '%(old%'
	)
	SELECT
	  CASE WHEN item < 22500 THEN '01 WoW'
	       WHEN item < 33117 THEN '02 TBC'
	       ELSE '03 WotLK' END                                      AS section,
	  CASE WHEN RequiredRaces = 0                THEN 'Both'
	       WHEN (RequiredRaces &  690) = 0       THEN 'Alliance'
	       WHEN (RequiredRaces & 1101) = 0       THEN 'Horde'
	       ELSE 'Both' END                                          AS faction,
	  item, name, quest, Title AS quest_title,
	  RequiredRaces AS races_mask, RequiredClasses AS classes_mask,
	  CONCAT_WS(',',
	    IF(RequiredRaces &    1, 'Human',    NULL), IF(RequiredRaces &    2, 'Orc',      NULL),
	    IF(RequiredRaces &    4, 'Dwarf',    NULL), IF(RequiredRaces &    8, 'NightElf', NULL),
	    IF(RequiredRaces &   16, 'Undead',   NULL), IF(RequiredRaces &   32, 'Tauren',   NULL),
	    IF(RequiredRaces &   64, 'Gnome',    NULL), IF(RequiredRaces &  128, 'Troll',    NULL),
	    IF(RequiredRaces &  512, 'BloodElf', NULL), IF(RequiredRaces & 1024, 'Draenei',  NULL))
	                                                                AS races,
	  CONCAT_WS(',',
	    IF(RequiredClasses &    1, 'Warrior', NULL), IF(RequiredClasses &   2, 'Paladin', NULL),
	    IF(RequiredClasses &    4, 'Hunter',  NULL), IF(RequiredClasses &   8, 'Rogue',   NULL),
	    IF(RequiredClasses &   16, 'Priest',  NULL), IF(RequiredClasses &  32, 'DK',      NULL),
	    IF(RequiredClasses &   64, 'Shaman',  NULL), IF(RequiredClasses & 128, 'Mage',    NULL),
	    IF(RequiredClasses &  256, 'Warlock', NULL), IF(RequiredClasses &1024, 'Druid',   NULL))
	                                                                AS classes,
	  Quality AS quality, class, SellPrice AS sell_price, Bonding AS bind,
	  QuestLevel AS quest_level,
	  -- [itemId] = { questId, racesMask, classesMask } and masks are omitted when both are 0
	  CONCAT('\t[', item, '] = { ', quest,
	         CASE WHEN RequiredRaces = 0 AND RequiredClasses = 0 THEN ''
	              ELSE CONCAT(', ', RequiredRaces, ', ', RequiredClasses) END,
	         ' }, -- ', name)                                       AS lua_line
	FROM starter
	ORDER BY faction, section, name;

	-- How wide the repeatable-flag gap is: look for families with counts in both columns.

	WITH st AS (
	  SELECT it.entry AS item, it.name, q.entry AS quest, q.SpecialFlags,
	         SUBSTRING_INDEX(it.name, ' - ', 1) AS family
	  FROM item_template it
	  JOIN quest_template q ON q.entry = it.startquest
	  WHERE it.startquest > 0 AND q.Method <> 0 AND it.Quality <= 1)
	SELECT family, COUNT(*) AS items,
	       SUM((SpecialFlags & 1) <> 0) AS flagged_repeatable,
	       SUM((SpecialFlags & 1) =  0) AS not_flagged,
	       GROUP_CONCAT(DISTINCT SpecialFlags ORDER BY SpecialFlags) AS flags_seen
	FROM st GROUP BY family
	HAVING items > 1 AND flagged_repeatable > 0 AND not_flagged > 0
	ORDER BY not_flagged DESC, family;

Wowhead
	https://www.wowhead.com/forever/item=247684
	https://www.wowhead.com/forever/item=254695
	https://www.wowhead.com/forever/item=257126
	https://www.wowhead.com/forever/item=259893
	https://www.wowhead.com/forever/item=260247
	https://www.wowhead.com/forever/item=263930
	https://www.wowhead.com/forever/item=268825
	https://www.wowhead.com/forever/item=269233
	https://www.wowhead.com/forever/item=271612
	https://www.wowhead.com/forever/item=271613
	https://www.wowhead.com/forever/item=271870
	https://www.wowhead.com/forever/item=272314
	https://www.wowhead.com/forever/item=274776
	https://www.wowhead.com/forever/item=277154
	https://www.wowhead.com/forever/item=281331
	https://www.wowhead.com/forever/item=281629
	https://www.wowhead.com/forever/quest=96265

wago.tools
	https://wago.tools/db2/ItemSparse?build=1.60.1.71542
	https://wago.tools/db2/QuestV2?build=1.60.1.71542
	https://wago.tools/db2/SpellEffect?build=1.60.1.71542
	https://wago.tools/db2/Item?build=1.60.1.71542

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Forever/foreverQuestDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Forever/foreverItemDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseQuest.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseItem.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/foreverQuestFixes.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/foreverItemFixes.lua
]]
