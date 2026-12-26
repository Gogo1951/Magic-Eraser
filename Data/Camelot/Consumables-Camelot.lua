local _, ns = ...

-- [itemId] = { Item Use Level, Always Kept }, -- Item Name
ns.ALLOWED_DELETE_CONSUMABLES = {
	-- Food
	[8932] = { 45, true }, -- Alterac Swiss
	[16166] = { 1 }, -- Bean Soup
	[18635] = { 35 }, -- Bellara's Nutterbar
	[13546] = { 25 }, -- Bloodbelly Fish
	[1119] = { 15 }, -- Bottled Spirits
	[278119] = { 1 }, -- Bread with Butter
	[21031] = { 45, true }, -- Cabbage Kimchi
	[260623] = { 25 }, -- Candied Fruit Sampler
	[17344] = { 1 }, -- Candy Cane
	[278122] = { 45, true }, -- Carrot Salad
	[2679] = { 1 }, -- Charred Wolf Meat
	[1113] = { 5 }, -- Conjured Bread
	[22895] = { 55, true }, -- Conjured Cinnamon Roll
	[5349] = { 1 }, -- Conjured Muffin
	[1487] = { 25 }, -- Conjured Pumpernickel
	[1114] = { 15 }, -- Conjured Rye
	[8075] = { 35 }, -- Conjured Sourdough
	[8076] = { 45 }, -- Conjured Sweet Roll
	[19306] = { 35 }, -- Crunchy Frog
	[4599] = { 35 }, -- Cured Ham Steak
	[414] = { 5 }, -- Dalaran Sharp
	[19223] = { 1 }, -- Darkmoon Dog
	[12238] = { 5 }, -- Darkshore Grouper
	[2070] = { 1 }, -- Darnassian Bleu
	[21030] = { 35 }, -- Darnassus Kimchi Pie
	[19225] = { 45, true }, -- Deep Fried Candybar
	[8953] = { 45, true }, -- Deep Fried Plantains
	[17119] = { 5 }, -- Deeprun Rat Kabob
	[4607] = { 25 }, -- Delicious Cave Mold
	[1321] = { 5 }, -- Deprecated Broiled Sunfish
	[4418] = { 35 }, -- Deprecated Creeper Cakes
	[761] = { 1 }, -- Deprecated Elwynn Trout
	[5478] = { 15 }, -- Dig Rat Stew
	[8948] = { 45, true }, -- Dried King Bolete
	[422] = { 15 }, -- Dwarven Mild
	[251917] = { 1 }, -- Falorne's Homemade Tart
	[3927] = { 35 }, -- Fine Aged Cheddar
	[5066] = { 5 }, -- Fissure Plant
	[5845] = { 15 }, -- Flank of Meat
	[4604] = { 1 }, -- Forest Mushroom Cap
	[252028] = { 1 }, -- Fresh Gustberry Bread
	[4541] = { 5 }, -- Freshly Baked Bread
	[23160] = { 45, true }, -- Friendship Bread
	[6807] = { 25 }, -- Frog Leg Stew
	[278120] = { 25 }, -- Fruit Platter
	[252022] = { 1 }, -- Galestrider Jerky
	[267474] = { 1 }, -- Galeswept Forestshroom
	[260625] = { 35 }, -- Garnished Rice Cake
	[4539] = { 25 }, -- Goldenbark Apple
	[17407] = { 25 }, -- Graccu's Homemade Meat Pie
	[9681] = { 35 }, -- Grilled King Crawler Legs
	[11444] = { 45, true }, -- Grim Guzzler Boar
	[252026] = { 5 }, -- Gustberry Pie
	[278117] = { 5 }, -- Hard Boiled Eggs
	[2287] = { 5 }, -- Haunch of Meat
	[961] = { 1 }, -- Healing Herb
	[16168] = { 35 }, -- Heaven Peach
	[252029] = { 5 }, -- Hippogryph Flank
	[17406] = { 5 }, -- Holiday Cheesewheel
	[8950] = { 45, true }, -- Homemade Cherry Pie
	[249796] = { 45 }, -- Hyjal Berries
	[7097] = { 1 }, -- Leg Meat
	[248613] = { 15 }, -- Lightning in a Bottle
	[11415] = { 45 }, -- Mixed Berries
	[4542] = { 15 }, -- Moist Cornbread
	[4602] = { 35 }, -- Moon Harvest Pumpkin
	[18632] = { 25 }, -- Moonbrook Riot Taffy
	[4544] = { 25 }, -- Mulgore Spice Bread
	[3770] = { 15 }, -- Mutton Chop
	[278265] = { 1 }, -- Nutritious Slime Sludge
	[6458] = { 5 }, -- Oil Covered Fish
	[19305] = { 15 }, -- Pickled Kodo Foot
	[260624] = { 35 }, -- Pristine Peach
	[252030] = { 5 }, -- Pungent Skycheddar
	[21033] = { 45, true }, -- Radish Kimchi
	[4608] = { 35 }, -- Raw Black Truffle
	[252032] = { 5 }, -- Red Delicious Stormapple
	[19224] = { 25 }, -- Red Hot Wings
	[4605] = { 5 }, -- Red-speckled Mushroom
	[278118] = { 25 }, -- Rich Broth
	[5057] = { 1 }, -- Ripe Watermelon
	[8952] = { 45, true }, -- Roasted Quail
	[287963] = { 45 }, -- Roasted Quail
	[18255] = { 45 }, -- Runn Tum Tuber
	[1326] = { 5 }, -- Sauteed Sunfish
	[260627] = { 45 }, -- Savory Shen'dralar Steak
	[275893] = { 5 }, -- Searing Gourd
	[16171] = { 45, true }, -- Shinsollo
	[4536] = { 1 }, -- Shiny Red Apple
	[6299] = { 1 }, -- Sickly Looking Fish
	[240945] = { 1 }, -- Slice of Carrie's Apple Pie
	[4656] = { 1 }, -- Small Pumpkin
	[278121] = { 15 }, -- Smoked Sausage
	[4538] = { 15 }, -- Snapvine Watermelon
	[4601] = { 35 }, -- Soft Banana Bread
	[11109] = { 1 }, -- Special Chicken Feed
	[19304] = { 5 }, -- Spiced Beef Jerky
	[17408] = { 35 }, -- Spicy Beefstick
	[4606] = { 15 }, -- Spongy Morel
	[16170] = { 15 }, -- Steamed Mandu
	[1707] = { 25 }, -- Stormwind Brie
	[21552] = { 35, true }, -- Striped Yellowtail
	[260628] = { 45 }, -- Stuffed Pumpkin
	[18633] = { 5 }, -- Styleen's Sour Suckerpop
	[4537] = { 5 }, -- Tel'Abim Banana
	[7228] = { 15 }, -- Tigule's Strawberry Ice Cream
	[4540] = { 1 }, -- Tough Hunk of Bread
	[117] = { 1 }, -- Tough Jerky
	[12763] = { 45 }, -- Un'Goro Etherfruit
	[8543] = { 25 }, -- Underwater Mushroom Cap
	[16167] = { 5 }, -- Versicolor Treat
	[3771] = { 25 }, -- Wild Hog Shank
	[16169] = { 25 }, -- Wild Ricecake
	[22324] = { 45, true }, -- Winter Kimchi
	[278569] = { 1 }, -- Yesterday's Leftovers
	[252023] = { 1 }, -- Zaalanarr Sharp

	-- Water
	[17404] = { 5 }, -- Blended Bean Brew
	[19300] = { 35 }, -- Bottled Winterspring Water
	[9451] = { 15 }, -- Bubbling Water
	[8079] = { 55, true }, -- Conjured Crystal Water
	[2288] = { 5 }, -- Conjured Fresh Water
	[8077] = { 35 }, -- Conjured Mineral Water
	[2136] = { 15 }, -- Conjured Purified Water
	[8078] = { 45 }, -- Conjured Sparkling Water
	[3772] = { 25 }, -- Conjured Spring Water
	[5350] = { 1 }, -- Conjured Water
	[252031] = { 1 }, -- Crisp Spring Water
	[2071] = { 1 }, -- Deprecated Mountain Spring Water
	[3773] = { 35 }, -- Deprecated Murkwood Sap
	[4791] = { 25 }, -- Enchanted Water
	[19299] = { 15 }, -- Fizzy Faire Drink
	[23161] = { 45, true }, -- Freshly-Squeezed Lemonade
	[17405] = { 25 }, -- Green Garden Tea
	[252027] = { 5 }, -- Gustberry Juice
	[18300] = { 55 }, -- Hyjal Nectar
	[1179] = { 5 }, -- Ice Cold Milk
	[1205] = { 15 }, -- Melon Juice
	[1645] = { 35 }, -- Moonberry Juice
	[8766] = { 45, true }, -- Morning Glory Dew
	[287964] = { 45 }, -- Morning Glory Dew
	[231778] = { 55 }, -- Mountain Spring Water
	[159] = { 1 }, -- Refreshing Spring Water
	[1708] = { 25 }, -- Sweet Nectar
	[285359] = { 45, true }, -- Warm Apple Juice

	-- Both
	[19301] = { 51, true }, -- Alterac Manna Biscuit
	[20062] = { 45 }, -- Arathi Basin Enriched Ration
	[20063] = { 25 }, -- Arathi Basin Field Ration
	[20064] = { 35 }, -- Arathi Basin Iron Ration
	[272055] = { 45 }, -- Darkspear Islands Enriched Ration
	[272053] = { 25 }, -- Darkspear Islands Field Ration
	[272054] = { 35 }, -- Darkspear Islands Iron Ration
	[20222] = { 45 }, -- Defiler's Enriched Ration
	[20223] = { 25 }, -- Defiler's Field Ration
	[20224] = { 35 }, -- Defiler's Iron Ration
	[13724] = { 45 }, -- Enriched Manna Biscuit
	[20031] = { 55 }, -- Essence Mango
	[20225] = { 45 }, -- Highlander's Enriched Ration
	[20226] = { 25 }, -- Highlander's Field Ration
	[20227] = { 35 }, -- Highlander's Iron Ration
	[262433] = { 50 }, -- Ketharas' Hyjal Stew
	[3448] = { 5 }, -- Senggin Root
	[19060] = { 45 }, -- Warsong Gulch Enriched Ration
	[19062] = { 25 }, -- Warsong Gulch Field Ration
	[19061] = { 35 }, -- Warsong Gulch Iron Ration

	-- Alcohol
	[281282] = { 37 }, -- A Little Somethin'
	[260631] = { 5 }, -- Arcane Wine
	[2723] = { 1 }, -- Bottle of Dalaran Noir
	[19222] = { 1 }, -- Cheap Beer
	[4600] = { 25 }, -- Cherry Grog
	[9360] = { 1 }, -- Cuergo's Gold
	[9361] = { 1 }, -- Cuergo's Gold with Worm
	[12003] = { 45 }, -- Dark Dwarven Lager
	[19221] = { 1 }, -- Darkmoon Special Reserve
	[18287] = { 1 }, -- Evermurky
	[2594] = { 15 }, -- Flagon of Dwarven Honeymead
	[2593] = { 5 }, -- Flask of Stormwind Tawny
	[17402] = { 25 }, -- Greatfather's Winter Ale
	[17196] = { 1 }, -- Holiday Spirits
	[2595] = { 25 }, -- Jug of Badlands Bourbon
	[4595] = { 1 }, -- Junglevine Wine
	[18288] = { 1 }, -- Molasses Firewater
	[2894] = { 1 }, -- Rhapsody Malt
	[275892] = { 1 }, -- Short Stout
	[260633] = { 15 }, -- Sip of Lemonale
	[2596] = { 5 }, -- Skin of Dwarven Stout
	[260632] = { 5 }, -- Slushberry Brandy
	[3703] = { 1 }, -- Southshore Stout
	[260629] = { 1 }, -- Spectral Spirits
	[17403] = { 5 }, -- Steamwheedle Fizzy Spirits
	[2686] = { 1 }, -- Thunder Ale
	[247824] = { 1 }, -- Thunder Applejack
	[9260] = { 1 }, -- Volatile Rum
	[11846] = { 5 }, -- Wizbang's Special Brew
}

--[[
How We Got the Data

Last Validated
	2026-12-26, wago.tools, WoW Forever 1.60.1.71619

Notes
	- Food, water, food-and-water, and alcohol, one section each: items whose use only restores health or mana, or makes you drunk, so outgrowing one costs nothing. Test and placeholder items are left out.
	- Forever's cooked food gives a Well Fed buff and bonus XP from kills, so it's left out: buff food stays worth eating.
		- Boiled Clams (5525), Clam Chowder (5526), Undermine Clam Chowder (16766) and Clam Linguine (250081) left on 2026-12-01: build 1.60.1.71139 moved them to the Nutritious Food spells, which add Well Fed.
	- Item Use Level is the item level minus 10, never below 1. Where the game sets a required level, the row holds that instead.
	- Raw fish a cooking recipe uses are in Meat-Fish-Camelot.lua instead, even though this query finds them: they go with the Outgrown Meat & Fish kind.
	- A consumable becomes junk ten levels past its use level, or at level 5 for anything under level 5 (GetConsumableEraseLevel in Features/Junk-Rules.lua). A row marked Always Kept never does.
	- Always Kept marks the best this client's vendors sell and, separately, the best its mages conjure, whatever the player's level: the best water, the best food of each type (bread, meat, cheese, fruit, mushroom, fish and so on, sorted by hand) and the best food-and-water, ties included. By the maintainer's choice (2026-12-22), an item that is neither vendor-sold nor conjured is never marked. Each expansion is judged on its own.
	- What an item restores is its use spell's health or mana per 5 seconds over the spell's length (SpellEffect, SpellMisc, SpellDuration).
		- Food: the best a vendor sells restores 2,688 health, the same for every type but fish. Mixed Berries, Un'Goro Etherfruit, Savory Shen'dralar Steak, Stuffed Pumpkin and the soulbound Roasted Quail (287963) tie, but no vendor is known to sell them.
		- Fish: Striped Yellowtail, use level 35, is the best a vendor is known to sell (one, in EG Link's build 1.60.1.71346). Spinefin Halibut (8957), the best on Classic Era, gives a Well Fed fishing buff here, so it's left out of this file like other buff food, and no vendor is known to sell it.
		- Water: the best a vendor sells restores 3,666 mana: Morning Glory Dew, Freshly-Squeezed Lemonade and Warm Apple Juice.
		- Conjured: Conjured Cinnamon Roll (3,978 health) and Conjured Crystal Water (5,250 mana). Mountain Spring Water (231778) restores more (6,378), but it's left over from Season of Discovery: Conjure Water Rank 8 makes it, and the book that teaches that rank there (231780) has no ItemSparse row on this client. Mages conjure no food-and-water here.
		- Both: Alterac Manna Biscuit is the best a vendor sells. Ketharas' Hyjal Stew restores more (5,514 health and mana), but no vendor is known to sell it.
		- Vendors: QuestieDB v1.1.15 and EG Link (https://github.com/JIVESCORP/eg-link-output-wowf, data from Efficient Games, CC BY 4.0), vendors.json for every build up to 1.60.1.71542, both read 2026-12-21.
	- Roasted Quail 287963 and Morning Glory Dew 287964, this client's soulbound copies of 8952 and 8766, hold 45 by hand like their twins: the game sets their required level to 1, which would make them junk at level 11.
		- Recomputed 2026-12-26 on build 1.60.1.71619, which raised the health Essence Mango (now 3,186) and the battleground Field and Iron Rations restore. No mark moves: Alterac Manna Biscuit restores 5,514.
	- Warm Apple Juice (285359) has an Item row but no ItemSparse row on this client, so its use level, 45, comes from QuestieDB's Forever items.
	- Rows outside the query were added from wago.tools builds 1.60.1.70205 and 1.60.1.70291.
	- Found in the wago.tools tables below: Item class 0 whose first use spell (ItemEffect, SpellEffect) only applies the eating or drinking aura (84 or 85), directly or through a spell it triggers, or makes you drunk (effect 100).
		- Green Garden Tea (17405) is item class 15 (Miscellaneous) on this client, so the class 0 test misses it. It's an ordinary drink the Winter Veil vendors sell, added 2026-12-22.
		- Short Stout (275892) and Searing Gourd (275893) are item class 15 too, added 2026-12-22: Dark Iron dwarves drop both (EG Link's loot for build 1.60.1.71139), and no quest wants either. Searing Gourd holds 5 by hand: its item level is 1, but it casts the same food spell as the level-5 rows (Freshly Baked Bread, Haunch of Meat).
	- Elixirs, flasks and scrolls the same test finds, because their buff restores mana (the Mageblood line, Scroll of Arcane Recovery), are left out: they're bought for their buff, not to eat or drink.
	- Deprecated Cask of Merlot and Deprecated Bottle of Moonshine are left out too: no player can get one.

SQL (CMaNGOS)
	CMaNGOS WotLK world DB (wotlk-db).

	WITH regen AS (
	  SELECT Id,
	    (84 IN (EffectApplyAuraName1, EffectApplyAuraName2, EffectApplyAuraName3)) AS is_food,
	    (85 IN (EffectApplyAuraName1, EffectApplyAuraName2, EffectApplyAuraName3)) AS is_drink,
	    (Effect1 IN (0,6) AND Effect2 IN (0,6) AND Effect3 IN (0,6)
	     AND EffectApplyAuraName1 IN (0,84,85,226)
	     AND EffectApplyAuraName2 IN (0,84,85,226)
	     AND EffectApplyAuraName3 IN (0,84,85,226)) AS is_pure
	  FROM spell_template
	  WHERE 84 IN (EffectApplyAuraName1, EffectApplyAuraName2, EffectApplyAuraName3)
	     OR 85 IN (EffectApplyAuraName1, EffectApplyAuraName2, EffectApplyAuraName3)
	),
	items AS (
	  SELECT x.entry, x.name,
	         GREATEST(CAST(x.ItemLevel AS SIGNED) - 10, 1) AS lvl,
	         CASE WHEN x.booze = 1                THEN 'Alcohol'
	              WHEN x.food = 1 AND x.drink = 1 THEN 'Both'
	              WHEN x.food = 1                 THEN 'Food'
	              WHEN x.drink = 1                THEN 'Water' END AS kind
	  FROM (
	    SELECT i.entry, i.name, i.ItemLevel,
	      (100 IN (s.Effect1, s.Effect2, s.Effect3)) AS booze,
	      GREATEST(84 IN (s.EffectApplyAuraName1, s.EffectApplyAuraName2, s.EffectApplyAuraName3),
	               COALESCE(t1.is_food,0), COALESCE(t2.is_food,0), COALESCE(t3.is_food,0)) AS food,
	      GREATEST(85 IN (s.EffectApplyAuraName1, s.EffectApplyAuraName2, s.EffectApplyAuraName3),
	               COALESCE(t1.is_drink,0), COALESCE(t2.is_drink,0), COALESCE(t3.is_drink,0)) AS drink,
	      (s.Effect1 IN (0,6,64,100) AND s.Effect2 IN (0,6,64,100) AND s.Effect3 IN (0,6,64,100)
	       AND s.EffectApplyAuraName1 IN (0,84,85,226)
	       AND s.EffectApplyAuraName2 IN (0,84,85,226)
	       AND s.EffectApplyAuraName3 IN (0,84,85,226)
	       AND (s.Effect1 <> 64 OR COALESCE(t1.is_pure,0) = 1)
	       AND (s.Effect2 <> 64 OR COALESCE(t2.is_pure,0) = 1)
	       AND (s.Effect3 <> 64 OR COALESCE(t3.is_pure,0) = 1)) AS clean
	    FROM item_template i
	    JOIN spell_template s ON s.Id = i.spellid_1
	    LEFT JOIN regen t1 ON s.Effect1 = 64 AND t1.Id = s.EffectTriggerSpell1
	    LEFT JOIN regen t2 ON s.Effect2 = 64 AND t2.Id = s.EffectTriggerSpell2
	    LEFT JOIN regen t3 ON s.Effect3 = 64 AND t3.Id = s.EffectTriggerSpell3
	    WHERE (i.class = 0 OR (i.class = 7 AND i.subclass = 8))
	      AND i.spellcategory_1 IN (11, 59)
	      AND i.name NOT LIKE '%Test%'
	      AND i.name NOT LIKE '%[PH]%'
	  ) x
	  WHERE x.clean = 1 AND (x.booze = 1 OR x.food = 1 OR x.drink = 1)
	)
	SELECT z.line
	FROM (
	  SELECT FIELD(kind, 'Food', 'Water', 'Both', 'Alcohol') AS grp, 0 AS ord, '' AS nm,
	         CONCAT('\n\t-- ', kind) AS line
	  FROM items GROUP BY kind
	  UNION ALL
	  SELECT FIELD(kind, 'Food', 'Water', 'Both', 'Alcohol'), 1, name,
	         CONCAT('\t[', entry, '] = {', lvl, '},  -- ', name)
	  FROM items
	) z
	ORDER BY z.grp, z.ord, z.nm;

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=1.60.1.71619
	https://wago.tools/db2/ItemSparse?build=1.60.1.71619
	https://wago.tools/db2/ItemEffect?build=1.60.1.71619
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71619
	https://wago.tools/db2/SpellEffect?build=1.60.1.71619
	https://wago.tools/db2/SpellMisc?build=1.60.1.71619
	https://wago.tools/db2/SpellDuration?build=1.60.1.71619

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseItem.lua
]]
