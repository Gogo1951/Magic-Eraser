local _, ns = ...

-- [itemId] = true, -- Item Name
ns.UNDESTROYABLE_ITEMS = {
	[194106] = true, -- Highland Drake
	[185965] = true, -- Memories of Sunless Skies
	[220766] = true, -- Reins of the August Phoenix
	[187560] = true, -- Rockin' Rollin' Racer Pack
}

--[[
How We Got the Data

Last Validated
	2026-12-26, wago.tools, World of Warcraft 12.1.7.71586

Notes
	- Soulbound recipes, mounts and pets the game won't let a player destroy. Once known they would count as junk, and the eraser would pick the same one forever, printing that it was erased each time.
	- The eraser never picks one (ForEachCandidate in Features/Eraser.lua). One a merchant buys is still sold; one no merchant buys isn't junk at all (GetKnownItemReason in Features/Known-Items.lua).
	- Only kinds the known-item rule judges are listed. Other items the game protects, such as quest items, aren't.
	- Found as binds-when-picked-up items of item class 9 (Recipe), or class 15 subclass 2 or 5 (pets and mounts), carrying the "can't be destroyed by the player" flag, ItemSparse.Flags_0 bit 0x20.
	- This client's toys haven't been checked for the flag. Check them before this folder ships.
	- Only Highland Drake sells. The rest have no price.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=12.1.7.71586
	https://wago.tools/db2/ItemSparse?build=12.1.7.71586

QuestieDB
	None.
]]
