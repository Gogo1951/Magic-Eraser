local _, ns = ...

--------------------------------------------------------------------------------
-- Default Configuration
--------------------------------------------------------------------------------

--[[
    AceDB-3.0 defaults. AceDB copies these into the saved table itself when a
    scope is first touched (no hand-rolled merge, and explicit false survives).
    Only wildcard defaults resolve lazily through metatables, and there are none
    here.

    Three scopes, each for one kind of data:

      - profile holds every setting. Core.lua opens ns.db with the shared-Default
        flag, so every character on the account lands on the one Default
        profile: a setting changed once applies everywhere. A player who wants a
        one-off, such as a bank alt with Auto-Vend off, makes a new profile by
        hand in the Profiles panel. minimap, the button's position and its
        Enable Mini-map Button switch, is a setting like the rest, so a profile
        switch or reset moves the button too.
      - char holds what belongs to one character whatever profile it is on: its
        own Protect List (ignoreList) and Erase List (eraseList), and
        eraseListSeeded, the marker that ns:SeedEraseList has run for it. The
        marker has to be stored rather than inferred, because an empty erase
        list cannot tell "the player cleared it out" from "never seeded" and
        every login would put the rows back. classToken records the
        character's class at each login, so the list panels can color its name
        while another character is being played.
      - global holds the All Characters twins of both lists, which apply on
        every character at once.

    Both pairs of lists are additive: ns:IsIgnored and ns:IsOnEraseList answer
    for both scopes.
]]
ns.DATABASE_DEFAULTS = {
	profile = {
		showWelcome = true,
		tintJunkEnabled = true,
		-- #0080FF at half opacity.
		tintColor = { r = 0, g = 128 / 255, b = 1, a = 0.5 },
		autoVendEnabled = true,
		autoVendMessagesEnabled = true,
		autoVendSummaryEnabled = true,
		autoVendBuybackSafeEnabled = false,
		valueCapEnabled = false,
		valueCapGold = 5,
		bagsFullNudgeEnabled = false,
		bagsFullThreshold = 4,
		bankRetrievalEnabled = true,
		autoRepairEnabled = false,
		questAlertsEnabled = true,
		tooltipsEnabled = true,
		junkKinds = {
			quest = true,
			questIneligible = true,
			consumable = true,
			ammo = true,
			equipment = true,
			-- Off: gear a player crafted, usually for an alt, is kept unless asked.
			crafted = false,
			gray = true,
			-- Off: a fisher or cook keeps the meat and fish they gather unless asked.
			meatFish = false,
			knownRecipe = true,
			knownCollectible = true,
			-- Off: many players keep their holiday toys for next year.
			holidayToy = false,
		},
		eraseConfirmEnabled = false,
		manualDeleteAutoFillEnabled = true,
		manualDeleteNoValueOnly = true,
		minimap = {},
	},
	char = {
		ignoreList = {},
		eraseList = {},
		eraseListSeeded = false,
		classToken = false,
	},
	global = {
		ignoreList = {},
		eraseList = {},
	},
}
