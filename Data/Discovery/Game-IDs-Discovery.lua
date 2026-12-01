local _, ns = ...

if not ns.IS_DISCOVERY then
	return
end

-- Item ID -- Item Name
ns.EXAMPLE_JUNK_ITEM_ID = 4865 -- Ruined Pelt

--[[
How We Got the Data

Last Validated
	2026-12-01, wago.tools, Season of Discovery 1.15.9.70576

Notes
	- EXAMPLE_JUNK_ITEM_ID is the item the Auto-Vend example on the Merchant & Bank panel sells (Options/Options-Auto-Vend.lua): Ruined Pelt, a gray drop from beasts, so the example shows the kind of junk a merchant visit really sells.
	- Hand-picked, not pulled from a table. The quest-item examples take theirs from this folder's quest-item tables instead (Options/Options-Quest-Item-Alerts.lua).

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=1.15.9.70576
	https://wago.tools/db2/ItemSparse?build=1.15.9.70576

QuestieDB
	None.
]]
