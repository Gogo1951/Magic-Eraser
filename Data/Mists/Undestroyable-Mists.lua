local _, ns = ...

-- [itemId] = true, -- Item Name
ns.UNDESTROYABLE_ITEMS = {
	[1144] = true, -- Libram: Divine Shield
	[1146] = true, -- Libram: Resurrection
	[6897] = true, -- Manual: Path of the Berserker
	[6619] = true, -- Manual: The Path of Defense
}

--[[
How We Got the Data

Last Validated
	2026-12-26, wago.tools, Mists of Pandaria Classic 5.5.4.71317

Notes
	- Soulbound recipes, class books, mounts and pets the game won't let a player destroy. Once known they would count as junk, and the eraser would pick the same one forever, printing that it was erased each time.
	- The eraser never picks one (ForEachCandidate in Features/Eraser.lua). One a merchant buys is still sold; one no merchant buys isn't junk at all (GetKnownItemReason in Features/Known-Items.lua).
	- Only kinds the known-item rule judges are listed. Other items the game protects, such as quest items, aren't.
	- Found as binds-when-picked-up items of item class 9 (Recipe), or class 15 subclass 2 or 5 (pets and mounts), carrying the "can't be destroyed by the player" flag, ItemSparse.Flags_0 bit 0x20. No mount or pet has it.
	- This client's toys haven't been checked for the flag. Check them before this folder ships.
	- Only Libram: Divine Shield sells. The rest have no price.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=5.5.4.71317
	https://wago.tools/db2/ItemSparse?build=5.5.4.71317

QuestieDB
	None.
]]
