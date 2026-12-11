local ADDON_NAME, ns = ...
local L = ns.L

--------------------------------------------------------------------------------
-- Locals
--------------------------------------------------------------------------------

local ipairs = ipairs

--------------------------------------------------------------------------------
-- Version
--------------------------------------------------------------------------------

local function GetVersion()
	local version = C_AddOns.GetAddOnMetadata(ADDON_NAME, "Version")
	if not version or version:find("@") then
		return "Dev"
	end
	return version
end

ns.Version = GetVersion()

--------------------------------------------------------------------------------
-- Events
--------------------------------------------------------------------------------

--[[
    The add-on's complete event surface: the dispatcher registers every name
    here, and the Diagnostic Tools panel reads the same list. Each event also
    needs a row in EVENT_HANDLERS below naming its ns:OnXxx handler, which Core
    or a feature file loaded after Core defines (Auto-Vend.lua defines
    ns:OnMerchantClosed); an event listed here without one is registered and
    logged but never handled.
]]
ns.EVENT_NAMES = {
	"ADDON_LOADED",
	"PLAYER_LOGIN",
	"PLAYER_ENTERING_WORLD",
	"PLAYER_LEVEL_UP",
	"BAG_UPDATE_DELAYED",
	"QUEST_TURNED_IN",
	"DELETE_ITEM_CONFIRM",
	"MERCHANT_SHOW",
	"MERCHANT_CLOSED",
	"MAIL_CLOSED",
	"BANKFRAME_OPENED",
	"BANKFRAME_CLOSED",
	"PLAYERBANKSLOTS_CHANGED",
	"PLAYER_REGEN_ENABLED",
	"PLAYER_REGEN_DISABLED",
	"LOOT_OPENED",
	"LOOT_CLOSED",
	"UPDATE_BINDINGS",
}

local EVENT_HANDLERS = {
	ADDON_LOADED = "OnAddonLoaded",
	PLAYER_LOGIN = "OnPlayerLogin",
	PLAYER_ENTERING_WORLD = "OnPlayerEnteringWorld",
	PLAYER_LEVEL_UP = "OnPlayerLevelUp",
	BAG_UPDATE_DELAYED = "OnBagUpdateDelayed",
	QUEST_TURNED_IN = "OnQuestTurnedIn",
	DELETE_ITEM_CONFIRM = "OnDeleteItemConfirm",
	MERCHANT_SHOW = "OnMerchantShow",
	MERCHANT_CLOSED = "OnMerchantClosed",
	MAIL_CLOSED = "OnMailClosed",
	BANKFRAME_OPENED = "OnBankframeOpened",
	BANKFRAME_CLOSED = "OnBankframeClosed",
	PLAYERBANKSLOTS_CHANGED = "OnPlayerbankslotsChanged",
	PLAYER_REGEN_ENABLED = "OnPlayerRegenEnabled",
	PLAYER_REGEN_DISABLED = "OnPlayerRegenDisabled",
	LOOT_OPENED = "OnLootOpened",
	LOOT_CLOSED = "OnLootClosed",
	UPDATE_BINDINGS = "OnUpdateBindings",
}

local updatePending = false
local refreshAfterCombat = false

-- Repair first, then Auto-Vend sells.
function ns:OnMerchantShow()
	ns:RepairAtMerchant()
	ns:VendAtMerchant()
end

function ns:PrintWelcome()
	if not ns.db.profile.showWelcome then
		return
	end
	ns:PrintMessage(L["CHAT_LOADED"]:format(ns.Version))
end

--------------------------------------------------------------------------------
-- Other-Client Characters
--------------------------------------------------------------------------------

--[[
    Characters from another game version, dropped without a word. AceDB keys
    a character "Name - Realm" on realm clients and "First Last" on the
    realm-free ones (WoW Forever), so a saved key shaped the other way from
    the one being played came from a copied WTF folder: its char section,
    its profile choice and, unless someone still uses it, its own profile go.
]]
local REALM_KEY_SEPARATOR = " - "

---@param characterKey any
---@param realmClient boolean
---@return boolean
local function IsOtherClientKey(characterKey, realmClient)
	if type(characterKey) ~= "string" then
		return true
	end
	return (characterKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil) ~= realmClient
end

---@param sv table # the saved table, or one of its namespaces
---@param realmClient boolean
---@param profilesInUse table<string, boolean>
---@return nil
local function PruneSavedTable(sv, realmClient, profilesInUse)
	local pruned = {}
	for _, section in ipairs({ "char", "profileKeys" }) do
		local characters = sv[section]
		if type(characters) == "table" then
			for characterKey in pairs(characters) do
				if IsOtherClientKey(characterKey, realmClient) then
					characters[characterKey] = nil
					pruned[characterKey] = true
				end
			end
		end
	end
	if type(sv.profiles) == "table" then
		for characterKey in pairs(pruned) do
			if not profilesInUse[characterKey] then
				sv.profiles[characterKey] = nil
			end
		end
	end
end

---@return nil
local function PruneOtherClientCharacters()
	local currentKey = ns.db.keys and ns.db.keys.char
	local sv = ns.db.sv
	if type(currentKey) ~= "string" or type(sv) ~= "table" then
		return
	end
	local realmClient = currentKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil
	local profilesInUse = { [ns.db.keys.profile or ""] = true }
	for characterKey, profileName in pairs(sv.profileKeys or {}) do
		if not IsOtherClientKey(characterKey, realmClient) then
			profilesInUse[profileName] = true
		end
	end
	PruneSavedTable(sv, realmClient, profilesInUse)
	for _, namespace in pairs(sv.namespaces or {}) do
		if type(namespace) == "table" then
			PruneSavedTable(namespace, realmClient, profilesInUse)
		end
	end
end

--------------------------------------------------------------------------------
-- Login
--------------------------------------------------------------------------------

-- MIGRATION (remove after 2026-12-14)
--[[
    Moves the mini-map button's position and its Enable Mini-map Button switch
    from global into the profile, so a profile switch or reset moves the button
    like every other setting. The saved placement is copied into every profile
    a character uses or the table holds, Default included, so whichever profile
    a character opens on finds the button where it was, and then cleared from
    global. A profile that somehow already has its own is left alone.

    Runs on the raw table, before AceDB opens it, whenever global.minimap is
    still there. A second run finds global.minimap gone and does nothing.
]]
local function MoveMinimapToProfiles(sv)
	local saved = sv.global.minimap
	sv.global.minimap = nil
	if type(saved) ~= "table" or next(saved) == nil then
		return
	end

	local names = { Default = true }
	for name in pairs(sv.profiles) do
		names[name] = true
	end
	for _, name in pairs(sv.profileKeys or {}) do
		if type(name) == "string" then
			names[name] = true
		end
	end

	for name in pairs(names) do
		local profile = sv.profiles[name]
		if profile == nil then
			profile = {}
			sv.profiles[name] = profile
		end
		if type(profile) == "table" and profile.minimap == nil then
			local copy = {}
			for key, value in pairs(saved) do
				copy[key] = value
			end
			profile.minimap = copy
		end
	end
end

function ns:OnPlayerLogin()
	-- MIGRATION (remove after 2026-12-14)
	local sv = MagicEraserDB
	if type(sv) == "table" and type(sv.global) == "table" and sv.global.minimap ~= nil then
		sv.profiles = sv.profiles or {}
		MoveMinimapToProfiles(sv)
	end

	--[[
	    The third argument puts every character on one shared Default profile,
	    so a setting changed once applies everywhere; a player who needs a
	    one-off makes a profile by hand. Each character's own lists live in
	    char, not the profile, so they stay per-character whatever profile is
	    active (see Data/Default-Settings.lua and README-Notes.md).
	]]
	ns.db = LibStub("AceDB-3.0"):New(ns.SAVED_VARIABLES_NAME, ns.DATABASE_DEFAULTS, true)
	PruneOtherClientCharacters()

	local _, classToken = UnitClass("player")
	ns.db.char.classToken = classToken or false

	ns:RegisterOptionsPanels()

	--[[
	    A profile holds the settings, so a reset, a switch and a Copy From all
	    mean the same thing here: the rules the erase candidate is computed from
	    may have just changed, so re-scan and repaint. None of the three touches
	    the item lists, which live in char and global, outside the profile scope
	    AceDB resets.
	]]
	for _, message in ipairs({ "OnProfileChanged", "OnProfileReset", "OnProfileCopied" }) do
		ns.db.RegisterCallback(ns, message, "ApplyProfile")
	end

	ns:RegisterMinimapButton()

	ns:PrintWelcome()

	--[[
	    Put another class's reagents on this character's Erase List, once, the
	    first time it plays. Ahead of the RefreshDisplay below so the first scan
	    of the session already accounts for them; the seed itself only drops the
	    cache and leaves the repaint to us. See ns:SeedEraseList.
	]]
	ns:SeedEraseList()

	--[[
	    Seed the bag-space warning baseline with the free count we log in with, so
	    the login-time BAG_UPDATE_DELAYED burst is treated as "already known" and
	    does not fire a warning on load -- only a slot lost while playing does.
	]]
	ns:SeedBagSpaceBaseline()

	--[[
	    Same reasoning for quest starters: everything already in the bags at
	    login counts as known, so the login BAG_UPDATE_DELAYED burst cannot
	    dump an alert for every one of them into chat on every load.
	]]
	ns:SeedQuestStarterAlerts()

	ns:RefreshDisplay()

	--[[
	    Hook the bag windows once every add-on has loaded, rather than at file
	    load, so a bag add-on that sorts after Magic Eraser is there to hook.
	    The extra C_Timer.After(0) lets each one's own PLAYER_LOGIN setup finish
	    first. A bag add-on loaded later on demand is caught by ADDON_LOADED.
	]]
	C_Timer.After(0, ns.SetupTintHooks)
end

function ns:OnAddonLoaded()
	if ns.db then
		ns.SetupTintHooks()
	end
end

--[[
    Every registered panel is repainted, so whatever is open redraws against the
    new profile's settings. The Erase List seed isn't involved: its marker lives
    in char with the list, so a profile change never re-seeds.
]]
function ns:ApplyProfile()
	ns:InvalidateCache()
	ns:ApplyMinimapButton()
	ns:RefreshDisplay()
	ns.RefreshSettings()
end

--[[
    The debounced half of BAG_UPDATE_DELAYED. Nothing can be erased in combat,
    so there the two full bag walks, the mini-map repaint and the quest-starter
    check, wait for PLAYER_REGEN_ENABLED; dropping the cache is enough meanwhile,
    because hovering the mini-map button rescans on demand. The bag tints are
    the one repaint that goes ahead, at the cost of a single bag walk, so loot
    taken mid-fight is marked as it lands. Asking the bag windows to redraw
    (ns:RedrawTintWindows) waits for combat to end with the rest.
]]
local function ProcessBagUpdate()
	updatePending = false
	ns:InvalidateCache()

	if InCombatLockdown() then
		refreshAfterCombat = true
		ns:RefreshTints()
	else
		ns:RefreshDisplay()
		ns:CheckQuestStarters()
		ns:RedrawTintWindows()
	end

	-- The loot window's make-room button follows the bags (hidden in combat, Loot-Make-Room.lua).
	ns:RefreshLootMakeRoom()

	--[[
	    Bag-space warning counts down (4, 3, 2, 1...) as the bags fill, but only
	    when no merchant, mailbox or bank window is open -- see
	    CheckBagsFullNudge and OnMerchantClosed/OnMailClosed/OnBankframeClosed,
	    which defer the check to when the window closes.
	]]
	if not ns:IsBagWindowOpen() then
		ns:CheckBagsFullNudge()
	end
end

function ns:OnBagUpdateDelayed()
	if not updatePending then
		updatePending = true
		C_Timer.After(0.1, ProcessBagUpdate)
	end
end

-- A change to one of the bank's own slots, which needs the same debounced repaint for the bank tints.
function ns:OnPlayerbankslotsChanged()
	ns:OnBagUpdateDelayed()
end

--[[
    A repaint that holds its bag walk for PLAYER_REGEN_ENABLED when asked in
    combat, the same way a bag update does, for the level-up, the quest
    turn-in and the item-data retry.
]]
function ns:RefreshWhenOutOfCombat()
	ns:InvalidateCache()
	if InCombatLockdown() then
		refreshAfterCombat = true
	else
		ns:RefreshDisplay()
	end
end

--[[
    PLAYER_REGEN_ENABLED. Replays the bag walks and the bag windows' redraw a
    fight held back, whether a bag update, a level-up, a quest turn-in or an
    item-data retry asked for them, then lets Auto-Vend
    resume a merchant pass that combat deferred.
]]
function ns:OnPlayerRegenEnabled()
	if refreshAfterCombat then
		refreshAfterCombat = false
		ns:RefreshDisplay()
		ns:CheckQuestStarters()
		ns:RedrawTintWindows()
	end
	ns:ResumeDeferredVend()
	ns:RefreshLootMakeRoom()
end

--[[
    Central dispatcher. Every registered event routes through here: it taps the
    diagnostics event log first (a single boolean check when logging is off, so
    it costs nothing) and then calls the event's handler, resolved by name at
    fire time so feature files loaded after Core can supply their own.
]]
local eventFrame = CreateFrame("Frame")

eventFrame:SetScript("OnEvent", function(self, event, ...)
	if ns.diagnostics.logging then
		ns:LogEvent(event, ...)
	end

	local handlerName = EVENT_HANDLERS[event]
	local handler = handlerName and ns[handlerName]
	if handler then
		handler(ns, ...)
	end
end)

for _, event in ipairs(ns.EVENT_NAMES) do
	eventFrame:RegisterEvent(event)
end
