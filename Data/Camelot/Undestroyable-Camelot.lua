local _, ns = ...

-- [itemId] = true, -- Item Name
ns.UNDESTROYABLE_ITEMS = {
	[266134] = true, -- Formula: Wisplight Lantern
	[1144] = true, -- Libram: Divine Shield
	[1146] = true, -- Libram: Resurrection
	[6897] = true, -- Manual: Path of the Berserker
	[6619] = true, -- Manual: The Path of Defense
	[266136] = true, -- Pattern: Drums of Glory
	[266137] = true, -- Pattern: Shroud of Stars
	[266133] = true, -- Plans: Dark Iron Brazier
	[13517] = true, -- Recipe: Alchemist's Stone
	[266132] = true, -- Recipe: Blessed Moonwell Water
	[266135] = true, -- Schematic: Moongazer's Lens
}

--[[
How We Got the Data

Last Validated
	2026-12-26, wago.tools, WoW Forever 1.60.1.71619

Notes
	- Soulbound recipes, class books, toys, mounts and pets the game won't let a player destroy. Once known they would count as junk, and the eraser would pick the same one forever, printing that it was erased each time.
	- The eraser never picks one (ForEachCandidate in Features/Eraser.lua). One a merchant buys is still sold; one no merchant buys isn't junk at all (GetKnownItemReason in Features/Known-Items.lua).
	- Only kinds the known-item rule judges are listed. Other items the game protects, such as quest items, aren't.
	- Found as binds-when-picked-up items of those kinds carrying the "can't be destroyed by the player" flag, ItemSparse.Flags_0 bit 0x20. No toy, mount or pet on this client has it.
	- Only Libram: Divine Shield sells. The rest have no price.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=1.60.1.71619
	https://wago.tools/db2/ItemSparse?build=1.60.1.71619
	https://wago.tools/db2/Toy?build=1.60.1.71619

QuestieDB
	None.
]]
