local _, ns = ...

-- [holiday] = { firstDay, lastDay, [year] = { firstDay, lastDay } }, each day as month * 100 + day -- Holiday Name
ns.HOLIDAY_DATES = {
	WINTER_VEIL = { 1215, 102 }, -- Feast of Winter Veil
	LUNAR_FESTIVAL = { 114, 313, [2027] = { 202, 226 } }, -- Lunar Festival
	LOVE_IS_IN_THE_AIR = { 203, 223 }, -- Love is in the Air
	MIDSUMMER = { 621, 705 }, -- Midsummer Fire Festival
	BREWFEST = { 913, 1009 }, -- Brewfest
	HALLOWS_END = { 1018, 1102 }, -- Hallow's End
}

-- [itemId] = { holiday, isTimed }, -- Item Name
ns.HOLIDAY_TOYS = {
	--------------------------------------------------------------------------------
	-- WINTER VEIL
	--------------------------------------------------------------------------------

	[17303] = { "WINTER_VEIL" }, -- Blue Ribboned Wrapping Paper
	[21212] = { "WINTER_VEIL", true }, -- Fresh Holly
	[17304] = { "WINTER_VEIL" }, -- Green Ribboned Wrapping Paper
	[34191] = { "WINTER_VEIL", true }, -- Handful of Snowflakes
	[21519] = { "WINTER_VEIL" }, -- Mistletoe
	[21213] = { "WINTER_VEIL" }, -- Preserved Holly
	[17307] = { "WINTER_VEIL" }, -- Purple Ribboned Wrapping Paper
	[21328] = { "WINTER_VEIL", true }, -- Wand of Holiday Cheer

	--------------------------------------------------------------------------------
	-- LUNAR FESTIVAL
	--------------------------------------------------------------------------------

	[21571] = { "LUNAR_FESTIVAL" }, -- Blue Rocket Cluster
	[21570] = { "LUNAR_FESTIVAL" }, -- Cluster Launcher
	[21745] = { "LUNAR_FESTIVAL" }, -- Elder's Moonstone
	[21536] = { "LUNAR_FESTIVAL" }, -- Elune Stone
	[21713] = { "LUNAR_FESTIVAL" }, -- Elune's Candle
	[21747] = { "LUNAR_FESTIVAL" }, -- Festival Firecracker
	[21569] = { "LUNAR_FESTIVAL" }, -- Firework Launcher
	[21574] = { "LUNAR_FESTIVAL" }, -- Green Rocket Cluster
	[21589] = { "LUNAR_FESTIVAL" }, -- Large Blue Rocket
	[21714] = { "LUNAR_FESTIVAL" }, -- Large Blue Rocket Cluster
	[21590] = { "LUNAR_FESTIVAL" }, -- Large Green Rocket
	[21716] = { "LUNAR_FESTIVAL" }, -- Large Green Rocket Cluster
	[21592] = { "LUNAR_FESTIVAL" }, -- Large Red Rocket
	[21718] = { "LUNAR_FESTIVAL" }, -- Large Red Rocket Cluster
	[21593] = { "LUNAR_FESTIVAL" }, -- Large White Rocket
	[21595] = { "LUNAR_FESTIVAL" }, -- Large Yellow Rocket
	[21744] = { "LUNAR_FESTIVAL" }, -- Lucky Rocket Cluster
	[21576] = { "LUNAR_FESTIVAL" }, -- Red Rocket Cluster
	[21558] = { "LUNAR_FESTIVAL" }, -- Small Blue Rocket
	[21559] = { "LUNAR_FESTIVAL" }, -- Small Green Rocket
	[21557] = { "LUNAR_FESTIVAL" }, -- Small Red Rocket
	[21561] = { "LUNAR_FESTIVAL" }, -- Small White Rocket
	[21562] = { "LUNAR_FESTIVAL" }, -- Small Yellow Rocket

	--------------------------------------------------------------------------------
	-- LOVE IS IN THE AIR
	--------------------------------------------------------------------------------

	[21833] = { "LOVE_IS_IN_THE_AIR" }, -- Cologne Bottle
	[22260] = { "LOVE_IS_IN_THE_AIR" }, -- Friendship Bracelet
	[22218] = { "LOVE_IS_IN_THE_AIR", true }, -- Handful of Rose Petals
	[34258] = { "LOVE_IS_IN_THE_AIR", true }, -- Love Rocket
	[21829] = { "LOVE_IS_IN_THE_AIR" }, -- Perfume Bottle
	[22200] = { "LOVE_IS_IN_THE_AIR", true }, -- Silver Shafted Arrow
	[22259] = { "LOVE_IS_IN_THE_AIR" }, -- Unbestowed Friendship Bracelet

	--------------------------------------------------------------------------------
	-- MIDSUMMER FIRE FESTIVAL
	--------------------------------------------------------------------------------

	[34684] = { "MIDSUMMER", true }, -- Handful of Summer Petals
	[34599] = { "MIDSUMMER", true }, -- Juggling Torch
	[34850] = { "MIDSUMMER" }, -- Midsummer Ground Flower

	--------------------------------------------------------------------------------
	-- BREWFEST
	--------------------------------------------------------------------------------

	[37750] = { "BREWFEST", true }, -- Fresh Brewfest Hops
	[39477] = { "BREWFEST", true }, -- Fresh Dwarven Brewfest Hops
	[39476] = { "BREWFEST", true }, -- Fresh Goblin Brewfest Hops
	[37816] = { "BREWFEST" }, -- Preserved Brewfest Hops

	--------------------------------------------------------------------------------
	-- HALLOW'S END
	--------------------------------------------------------------------------------

	[20410] = { "HALLOWS_END" }, -- Hallowed Wand - Bat
	[20409] = { "HALLOWS_END" }, -- Hallowed Wand - Ghost
	[20399] = { "HALLOWS_END" }, -- Hallowed Wand - Leper Gnome
	[20398] = { "HALLOWS_END" }, -- Hallowed Wand - Ninja
	[20397] = { "HALLOWS_END" }, -- Hallowed Wand - Pirate
	[20413] = { "HALLOWS_END" }, -- Hallowed Wand - Random
	[20411] = { "HALLOWS_END" }, -- Hallowed Wand - Skeleton
	[20414] = { "HALLOWS_END" }, -- Hallowed Wand - Wisp
	[34068] = { "HALLOWS_END" }, -- Weighted Jack-o'-Lantern
}

--[[
How We Got the Data

Last Validated
	2026-12-26, wago.tools, TBC Anniversary 2.5.6.71321

Notes
	- Holiday items that are only for show: wands, fireworks, petals, perfume, mistletoe and gift wrap. Each is junk once its holiday is over (GetHolidayToyReason in Features/Junk-Rules.lua), and only when the player checks Holiday Toys.
	- isTimed marks an item that expires on its own (ItemSparse.DurationInInventory above 0). It's junk right away, holiday or not, on the maintainer's ruling of 2026-12-26: a Wand of Holiday Cheer lasts 10 days, so waiting for Winter Veil to end would leave it in the bags for nearly all of them.
	- Kept, so not listed, on the same ruling:
		- Snowballs of every kind. The Snowman Kit, the Helper Boxes and the Winter Veil Disguise Kit each need one.
		- Pets, mounts, clothes, masks, food and drink, and unopened gifts. 17302, 17305 and 17308 are presents a player wrapped, with their item still inside, so they must never be listed. The empty paper is.
		- Anything with a combat use: Love is in the Air chocolates, Midsummer food, Toasting Goblet, Bubbly Beverage, Mechanical Greench, Cinder Bracers and Love Fool.
		- Anything handed in or traded: Coin of Ancestry, Love Token, Burning Blossom, Holiday Spices, and Love is in the Air's cards, pledges and gifts.
		- Toys with no charges that work all year, such as Elune's Lantern and the Winter Veil Disguise Kit. WoW Forever keeps both in the Toy Box.
	- Fireworks a merchant sells all year, such as Red Firework, belong to no holiday and aren't listed.
	- Rockets QuestieDB has no row for are left out as likely unobtainable: the purple ones (21560, 21575, 21591, 21717), and White and Yellow Rocket Cluster, small and large (21577, 21578, 21719, 21720). So are Performer's Wand (23163) and Festival of Nian Firework (20908).
		- Wowhead's Classic pages for the four purple rockets and 20908 (read 2026-12-26) list no source either. It refused the other five (21577, 21578, 21719, 21720, 23163), so those are out on QuestieDB's word alone.
	- HOLIDAY_DATES is when each holiday runs. A toy is safe from firstDay to lastDay, both included, and junk the rest of the year. Where sources disagree the widest dates win, since a few days late costs nothing and a day early erases a toy the player can still use.
	- Winter Veil and Hallow's End start on the same day every year in the Holidays table. Love is in the Air is February 11 to 16 in WoW Forever's table, but ran February 9 to 23 in 2026, and Retail's table starts it as early as February 3.
	- Lunar Festival moves with the Lunar New Year, so a year the tables list has its own dates. 2027 is the last: it starts February 2 in WoW Forever's table and ends as late as February 26 in Wrath's. Any year with no dates of its own uses January 14 to March 13, which covers every date the Lunar New Year can fall on, so a missing year only means the rockets stay longer.
	- Midsummer runs June 21 to July 5 in the WoW Forever, Mists and Retail tables.
	- Brewfest ran September 20 to October 6 in 2026, and to October 9 in an earlier year. The tables start it September 13.
	- Huge Snowball and Pocket Full of Snow are Snowballs and are kept. The brooms and Brewfest rams and kodos are mounts. Brewfest Prize Tokens are money.
	- QuestieDB names no source for the Brewfest hops, Handful of Snowflakes, Juggling Torch or Midsummer Ground Flower, only that they exist. They stay: a row for an item nobody carries does nothing.
	- This client's own Holidays table lists none of these holidays, so the dates come from the other clients' tables below.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	https://www.wowhead.com/classic/item=20908
	https://www.wowhead.com/classic/item=21560
	https://www.wowhead.com/classic/item=21575
	https://www.wowhead.com/classic/item=21591
	https://www.wowhead.com/classic/item=21717

wago.tools
	https://wago.tools/db2/Item?build=2.5.6.71321
	https://wago.tools/db2/ItemSparse?build=2.5.6.71321
	https://wago.tools/db2/ItemEffect?build=2.5.6.71321
	https://wago.tools/db2/Spell?build=2.5.6.71321
	https://wago.tools/db2/Holidays?build=1.60.1.71619
	https://wago.tools/db2/Holidays?build=3.80.2.71312
	https://wago.tools/db2/Holidays?build=5.5.4.71317
	https://wago.tools/db2/Holidays?build=12.1.7.71586

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/TBC/tbcItemDB.lua
]]
