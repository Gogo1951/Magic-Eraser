local L = LibStub("AceLocale-3.0"):NewLocale("MagicEraser", "deDE")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Add-on Identity
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Magic Eraser"
L["ADDON_SHORT_NAME"] = "Magic Eraser"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- In "%s%s", the first %s is the item link and the second its stack count, such as " x20", or nothing for one item.

-- System
L["CHAT_LOADED"] =
	"Version %s. Einstellungen (einschließlich der Option, diese Nachricht zu deaktivieren) findest du unter Optionen > AddOns > Magic Eraser. Gefällt dir dieses Add-on? Erzähl einem Freund davon, markiere es auf CurseForge als Favorit oder gib ihm auf GitHub einen Stern. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Aus Sicherheitsgründen kann das Optionsfenster im Kampf nicht geöffnet werden."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "Aus Sicherheitsgründen kann die Tastaturbelegung im Kampf nicht geöffnet werden."
-- The two %s are the game's own Options and Key Bindings menu labels, in that order.
L["KEY_BINDINGS_LOCATION"] = "Öffne das Spielmenü, dann %s, dann %s, und suche den Abschnitt Magic Eraser."

-- Eraser
L["COMBAT_LOCKOUT"] = "Aus Sicherheitsgründen können im Kampf keine Gegenstände gelöscht werden."
L["CONFIRM_ERASE"] = "%s%s löschen?"
L["BAGS_FULL"] = "Deine Taschen sind voll!"
L["BAGS_FULL_NUDGE"] = "Deine Taschen sind fast voll. Du hast noch %d freie Plätze."
L["BAGS_FULL_NUDGE_ONE"] = "Deine Taschen sind fast voll. Du hast noch 1 freien Platz."
L["BAGS_FULL_JUNK"] =
	"Deine Taschen sind voll, aber %d Plätze sind mit Ramsch belegt. Rechtsklicke auf die Minikarten-Schaltfläche, um etwas davon zu löschen."
L["BAGS_FULL_JUNK_ONE"] =
	"Deine Taschen sind voll, aber 1 Platz ist mit Ramsch belegt. Rechtsklicke auf die Minikarten-Schaltfläche, um ihn zu löschen."
L["LOOT_ERASE_TITLE"] = "Geringsten Wert löschen"
L["LOOT_ERASE_BUTTON"] = "%s löschen"
L["CURSOR_TOO_FAST"] = "Langsamer! Du klickst schneller, als das Spiel Gegenstände löschen kann."
L["ERASE_CANDIDATE_CHANGED"] =
	"Dieser Gegenstand hat sich vor dem Löschen verändert, daher wurde nichts gelöscht. Sieh dir deinen Gegenstand mit geringstem Wert an und versuche es erneut."
L["ERASED_ITEM"] = "%s%s gelöscht."
L["QUEST_ITEM_READY"] =
	"%s%s kann jetzt sicher gelöscht werden. Der Gegenstand ist von einer Quest übrig, die du abgeschlossen hast."
L["QUEST_STARTER_UNAVAILABLE"] =
	"%s%s kann jetzt sicher gelöscht werden. Der Gegenstand startet eine Quest, die dein Volk oder deine Klasse niemals annehmen kann."

-- Auto-Vend
L["SOLD_ITEM"] = "%s%s verkauft, Wert %s."
L["SOLD_SUMMARY"] = "%s Gegenstände (%s Taschenplätze) verkauft, Wert %s."
L["SOLD_SUMMARY_ONE_SLOT"] = "%s Gegenstände (1 Taschenplatz) verkauft, Wert %s."
L["SOLD_SUMMARY_ONE_ITEM"] = "1 Gegenstand (1 Taschenplatz) verkauft, Wert %s."
L["AUTO_VEND_SHIFT_HINT"] =
	"Halte beim Öffnen eines Händlers Umschalt gedrückt, um den Auto-Verkauf zu überspringen."
L["AUTO_VEND_COMBAT_DEFERRED"] = "Auto-Verkauf wird ausgeführt, sobald der Kampf endet."

-- Auto-Repair
L["REPAIRED_GEAR"] = "Deine Ausrüstung wurde für %s repariert."
L["REPAIR_TOO_EXPENSIVE"] = "Die Reparatur kostet %s, mehr als du hast, daher wurde deine Ausrüstung nicht repariert."

-- Bank Retrieval
L["BANK_RETRIEVED"] = "%s Gegenstände (%s Taschenplätze) aus deiner Bank geholt, Wert %s."
L["BANK_RETRIEVED_ONE_SLOT"] = "%s Gegenstände (1 Taschenplatz) aus deiner Bank geholt, Wert %s."
L["BANK_RETRIEVED_ONE_ITEM"] = "1 Gegenstand (1 Taschenplatz) aus deiner Bank geholt, Wert %s."

-- Protect List & Erase List
L["PROTECT_LIST_ADDED"] = "%s zu deiner Schutzliste hinzugefügt."
L["PROTECT_LIST_MOVED"] = "%s von deiner Löschliste auf deine Schutzliste verschoben."
L["PROTECT_LIST_ALREADY"] = "%s steht bereits auf deiner Schutzliste."
L["PROTECT_LIST_REMOVED"] = "%s von deiner Schutzliste entfernt."
L["ERASE_LIST_ADDED"] = "%s zu deiner Löschliste hinzugefügt."
L["ERASE_LIST_ALREADY"] = "%s steht bereits auf deiner Löschliste."
L["ERASE_LIST_PROTECTED"] =
	"%s steht auf deiner Schutzliste, und die hat immer Vorrang. Entferne den Gegenstand zuerst dort."
L["NO_HOVERED_ITEM"] = "Fahre mit der Maus über einen Gegenstand und drücke die Taste dann erneut."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["LOWEST_VALUE_ITEM"] = "Gegenstand mit geringstem Wert"
L["CLUTTER_REPORT"] = "Ramsch-Bericht"
L["CLUTTER_ITEMS"] = "(%s Gegenstände)"
L["CLUTTER_ITEMS_ONE"] = "(1 Gegenstand)"
L["CLUTTER_SLOTS"] = "%s Taschenplätze"
L["CLUTTER_SLOTS_ONE"] = "1 Taschenplatz"
L["NO_VALUE"] = "Kein Wert"
L["MENU_TOGGLE"] = "Umschalten"
L["ACTION_ERASE"] = "Löschen"
L["ACTION_PROTECT"] = "Schützen"
L["ACTION_CLEAR_PROTECT_LIST"] = "Schutzliste leeren"
L["MENU_OPTIONS"] = "Magic Eraser Optionen"
L["MENU_ON"] = "An"
L["MENU_OFF"] = "Aus"
L["MENU_MORE"] = "%d weitere"
L["MENU_MORE_FEATURES"] = "Weitere Funktionen"
L["MENU_FEATURE_COUNT_ON"] = "%d an"
L["MENU_FEATURE_COUNT_OFF"] = "%d aus"
L["MENU_CLICK_RIGHT"] = "Rechtsklick"
L["MENU_UNPROTECT_NOTE"] = "Klicke auf einen Gegenstand, um ihn von deiner Schutzliste zu entfernen."

--------------------------------------------------------------------------------
-- Item Tooltips
--------------------------------------------------------------------------------

L["TOOLTIP_JUNK"] = "Ramsch"
L["TOOLTIP_PROTECTED"] = "Geschützt"
L["TOOLTIP_ERASED_NEXT"] = "Wird als Nächstes gelöscht"
L["TOOLTIP_SOLD_NOT_ERASED"] = "Verkauft, nicht gelöscht"
L["TOOLTIP_PROTECTED_CHARACTER"] = "Liste dieses Charakters"
L["TOOLTIP_PROTECTED_GLOBAL"] = "Liste für alle Charaktere"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_ERASE"] = "Gegenstand mit geringstem Wert löschen"
L["BINDING_ADD_TO_PROTECT_LIST"] = "Gegenstand unter der Maus zur Schutzliste hinzufügen"
L["BINDING_ADD_TO_ERASE_LIST"] = "Gegenstand unter der Maus zur Löschliste hinzufügen"

--------------------------------------------------------------------------------
-- Shared Labels
--------------------------------------------------------------------------------

L["AUTO_VEND"] = "Auto-Verkauf"
L["AUTO_VEND_DESCRIPTION"] =
	"Verkauft deinen Ramsch, sobald du ein Händlerfenster öffnest, die günstigsten Gegenstände zuerst."
L["TAB_ERASING"] = "Löschen"
L["TAB_MERCHANT_BANK"] = "Händler und Bank"
L["TAB_ALERTS"] = "Hinweise und Einfärbung"
L["TAB_PROTECT_LIST"] = "Schutzliste"
L["TAB_ERASE_LIST"] = "Löschliste"
L["BAGS_CLEAN_CONGRATS"] = "Glückwunsch, deine Taschen sind voller nützlicher Dinge!"
L["BAGS_CLEAN_HINT"] = "Du musst manuell etwas löschen, wenn du mehr Platz schaffen willst."
L["LOADING_ITEM"] = "Lade ID: %d"

-- The label above the Example lines under features that print to chat.
L["SAMPLE_EXAMPLE"] = "Beispiel"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Lösche und verkaufe Ramsch automatisch, um Taschenplatz zu schaffen. Lösche Gegenstände abgeschlossener Quests, ausgediente Speisen, Getränke und Munition, Händlermüll, weiße Ausrüstung und graue Gegenstände über das Minikarten-Menü, verkaufe den Rest beim nächsten Händler und lass deine Ausrüstung automatisch reparieren."
L["OPTIONS_ENABLE_WELCOME"] = "Willkommensnachricht aktivieren"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"Zeigt bei jedem Einloggen eine einzeilige Begrüßung mit der Versionsnummer im Chat."
L["OPTIONS_ENABLE_MINIMAP"] = "Minikarten-Schaltfläche aktivieren"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Zeigt die Schaltfläche von Magic Eraser an deiner Minikarte. Ihr Symbol ist dein Gegenstand mit geringstem Wert. Rechtsklicke darauf, um diesen Gegenstand zu löschen. Linksklicke darauf oder lass den Mauszeiger darauf ruhen, um ein Menü mit allem anderen zu öffnen."

-- Features
L["OPTIONS_FEATURES_HEADER"] = "Funktionen"

-- Key Bindings
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Tastaturbelegung"
L["OPTIONS_KEY_SET"] = "Taste festlegen"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Öffnet die Tastaturbelegung des Spiels, in der Magic Eraser einen eigenen Abschnitt hat."
L["OPTIONS_KEY_BINDING_ERASE_DESCRIPTION"] =
	"Löscht deinen Gegenstand mit geringstem Wert, genau wie die Zeile Löschen im Minikarten-Menü. Vor einem Tastendruck gibt es keine Vorschau, also leg die Taste irgendwohin, wo du sie nicht versehentlich drückst."
L["OPTIONS_KEY_BINDING_PROTECT_DESCRIPTION"] =
	"Schützt den Gegenstand unter deiner Maus auf diesem Charakter, wo immer du ihn siehst. Taschen, Bank, Händler und Beutefenster funktionieren alle. Stand er auf der Löschliste dieses Charakters, wird er dort entfernt."
L["OPTIONS_KEY_BINDING_ERASE_LIST_DESCRIPTION"] =
	"Fügt den Gegenstand unter deiner Maus zur Löschliste dieses Charakters hinzu, egal was er wert ist. Deine Schutzliste hat trotzdem Vorrang."

-- /Commands
L["OPTIONS_COMMANDS_HEADER"] = "/Befehle"
L["OPTIONS_COMMAND"] = "/eraser"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Öffnet das Optionsfenster dieses Add-ons."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

-- Help Magic Eraser Level Up
L["OPTIONS_LEVEL_UP_TITLE"] = "Hilf Magic Eraser beim Leveln"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Dieses Add-on wurde von Spielern gebaut, die dieses Spiel lieben und es für alle so unterhaltsam wie möglich machen wollen. Wir werden nie um Spenden bitten. Die wahre Belohnung ist das Wissen, dass unsere Arbeit das Spiel für dich ein bisschen besser macht. Wenn das so ist, würden wir uns freuen, davon zu hören!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Hier sind ein paar Möglichkeiten, wie du uns helfen kannst, mehr Spieler zu erreichen."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Feedback geben: Einen Fehler gefunden oder eine Idee? Sag es uns auf Discord. Dein Feedback hilft uns, das Add-on zu verbessern, und Pull-Requests sind jederzeit willkommen."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Einem Freund erzählen: Kennst du jemanden, dem dieses Add-on gefallen könnte? Erzähl ihm davon. Mundpropaganda hilft mehr Spielern, großartige Add-ons zu entdecken."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• Auf CurseForge favorisieren: Öffne unten den CurseForge-Link, melde dich an und klicke auf den Stern unter der Schaltfläche "Download". Favoriten helfen mehr Spielern, das Add-on zu entdecken.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Auf GitHub einen Stern geben: Öffne unten den GitHub-Link, melde dich an und klicke oben rechts auf "Star". Sterne helfen dem Projekt, sich für mehr kostenlose Entwicklertools zu qualifizieren.'
L["OPTIONS_LEVEL_UP_THANKS"] = "Danke, dass du dich für Magic Eraser entschieden hast!"

-- Feedback & Support Links
L["OPTIONS_FEEDBACK"] = "Feedback & Unterstützung"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links zu Feedback & Unterstützung"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Um einen Link zu kopieren, klicke in sein Feld und drücke dann Strg+A und Strg+C."
L["OPTIONS_VERSION"] = "Version %s"

--------------------------------------------------------------------------------
-- Options: Erasing Panel
--------------------------------------------------------------------------------

L["TAB_ERASING_DESCRIPTION"] =
	"Jedes Löschen entfernt den günstigsten Ramsch in deinen Taschen, einen Stapel nach dem anderen. Gelöscht wird über die Minikarten-Schaltfläche, per Taste oder im Beutefenster, wenn deine Taschen voll sind."
L["TAB_ERASING_RESTORE_NOTE"] =
	"Gut zu wissen: Fast alles, was versehentlich gelöscht wurde, lässt sich über Blizzards Gegenstandswiederherstellung zurückholen!"

-- What Counts as Junk
L["OPTIONS_JUNK_HEADER"] = "Was als Ramsch gilt"
L["OPTIONS_JUNK_DESCRIPTION"] =
	"Wähle, welche Arten von Gegenständen gelöscht werden. Das sind grobe Regeln. Zur Feinabstimmung füge einen Gegenstand deiner Schutzliste hinzu, um ihn immer zu behalten, oder deiner Löschliste, um ihn immer zu löschen."
L["OPTIONS_KIND_QUEST"] = "Gegenstände abgeschlossener Quests"
L["OPTIONS_KIND_QUEST_DESCRIPTION"] =
	"Gegenstände, die übrig bleiben, sobald du die letzte Quest abgegeben hast, für die sie gebraucht werden."
L["OPTIONS_KIND_STARTER"] = "Unbrauchbare Queststarter"
L["OPTIONS_KIND_STARTER_DESCRIPTION"] =
	"Gegenstände, die eine Quest starten, die dein Volk oder deine Klasse niemals annehmen kann."
L["OPTIONS_KIND_FOOD"] = "Ausgediente Speisen und Getränke"
L["OPTIONS_KIND_FOOD_DESCRIPTION"] =
	"Speisen und Getränke, sobald du zehn Stufen über ihrer Mindeststufe bist. Anfängerbrot und -wasser gehen ab Stufe 5. Die besten Speisen und Getränke, die Händler verkaufen oder Magier herbeizaubern, werden immer behalten."
L["OPTIONS_KIND_AMMO"] = "Ausgediente Pfeile und Kugeln"
L["OPTIONS_KIND_AMMO_DESCRIPTION"] =
	"Pfeile und Kugeln, sobald du eine bessere Sorte benutzen kannst, die Händler verkaufen. Die beste Händlermunition für deine Stufe wird nie gelöscht."
L["OPTIONS_KIND_WHITE"] = "Weiße Waffen und Rüstungen"
L["OPTIONS_KIND_WHITE_DESCRIPTION"] =
	"Weiße Waffen und Rüstungen, die ein Händler ankauft. Berufswerkzeuge, Hemden, festliche Kleidung und weiße Gegenstände, die eine Quest noch braucht, werden behalten."
L["OPTIONS_KIND_CRAFTED"] = "Hergestellte Waffen und Rüstungen"
L["OPTIONS_KIND_CRAFTED_DESCRIPTION"] =
	"Weiße Waffen und Rüstungen, die ein Spieler hergestellt hat, etwa Ausrüstung, die du für einen Twink gemacht hast. Die Option Weiße Waffen und Rüstungen lässt sie aus, daher entscheidet nur dieses Kästchen über sie."
L["OPTIONS_KIND_GRAY"] = "Grauer Müll"
L["OPTIONS_KIND_GRAY_DESCRIPTION"] = "Jeder graue Gegenstand, den ein Händler ankauft."
L["OPTIONS_KIND_MEAT_FISH"] = "Ausgedientes Fleisch und Fisch"
L["OPTIONS_KIND_MEAT_FISH_DESCRIPTION"] =
	"Fleisch und Fisch, die ein Kochrezept verwendet, auch essbarer roher Fisch, sobald du zehn Stufen darüber bist. Essbarer Fisch, den kein Rezept verwendet, zählt zu Ausgediente Speisen und Getränke."
L["OPTIONS_KIND_KNOWN_RECIPE"] = "Bekannte seelengebundene Rezepte"
L["OPTIONS_KIND_KNOWN_RECIPE_DESCRIPTION"] =
	"Seelengebundene Rezepte, Muster, Pläne und Klassenbücher, die du bereits kennst. Nicht seelengebundene werden für deine Twinks behalten, ebenso alles, was du noch handeln oder gegen Erstattung zurückgeben kannst."
L["OPTIONS_KIND_KNOWN_COLLECTIBLE"] = "Bekannte gebundene Sammlerstücke"
L["OPTIONS_KIND_KNOWN_COLLECTIBLE_DESCRIPTION"] =
	"Seelengebundene Spielzeuge, Reittiere und Haustiere, die du bereits erlernt hast. Ein Haustier, das du noch einmal erlernen kannst, wird behalten, ebenso alles, was du noch handeln oder gegen Erstattung zurückgeben kannst."
L["OPTIONS_KIND_HOLIDAY_TOY"] = "Feiertagsspielzeug"
L["OPTIONS_KIND_HOLIDAY_TOY_DESCRIPTION"] =
	"Feiertagsgegenstände, die nur fürs Auge sind, etwa Feuerwerk, Mistelzweige und Kostümzauberstäbe, sobald ihr Feiertag vorbei ist. Alles, was von selbst abläuft, ist sofort Ramsch. Kleidung, Haustiere, Schneebälle, Speisen, Getränke und alles, was im Kampf hilft, wird behalten. Die Bankentnahme holt dieses Spielzeug auch aus deiner Bank."
L["OPTIONS_KIND_UNCHECKED_DESCRIPTION"] =
	"Nicht angehakt ist es kein Ramsch. Es wird nie gelöscht, verkauft oder aus der Bank geholt."
L["OPTIONS_KINDS_NONE_CHECKED"] =
	"Keine Art ist angehakt, daher werden nur Gegenstände deiner Löschliste gelöscht oder verkauft."

-- Maximum Value to Erase
L["OPTIONS_VALUE_CAP_HEADER"] = "Maximaler Wert zum Löschen"
L["OPTIONS_VALUE_CAP_DESCRIPTION"] =
	"Löscht niemals einen Gegenstand oder Stapel, der mehr wert ist als das unten festgelegte Limit."
L["OPTIONS_ENABLE_VALUE_CAP"] = "Maximalen Wert zum Löschen aktivieren"
L["OPTIONS_ENABLE_VALUE_CAP_DESCRIPTION"] =
	"Schaltet das Wertlimit ein oder aus. Der Auto-Verkauf verkauft trotzdem alles, was dadurch zurückgehalten wird, und für deine Löschliste gilt das Limit nicht."
L["OPTIONS_VALUE_CAP_LIMIT_DESCRIPTION"] = "Stapel, deren gesamter Verkaufswert darüber liegt, werden nie gelöscht."

-- Skip Typing DELETE
-- %s in the next four is the word the game's own delete prompt asks for, filled from DELETE_ITEM_CONFIRM_STRING.
L["OPTIONS_MANUAL_DELETE_HEADER"] = "%s-Eingabe überspringen"
-- The first %s is that word, the second the game's name for Rare quality.
L["OPTIONS_MANUAL_DELETE_PROMPT_DESCRIPTION"] =
	'Standardmäßig musst du "%s" eintippen, wenn du einen Gegenstand der Qualität %s oder besser löschst. Das hier macht daraus ein einfaches Ja oder Nein.'
L["OPTIONS_ENABLE_MANUAL_DELETE_AUTOFILL"] = "%s-Eingabe überspringen aktivieren"
L["OPTIONS_ENABLE_MANUAL_DELETE_AUTOFILL_DESCRIPTION"] =
	"Schaltet %s-Eingabe überspringen ein oder aus. Das Spiel fragt trotzdem Ja oder Nein, nur das Eintippen entfällt."
L["OPTIONS_MANUAL_DELETE_SCOPE_DESCRIPTION"] =
	"Gegenstände ohne Verkaufswert vereinfacht nur Gegenstände, die kein Händler ankauft. Alle Gegenstände vereinfacht jede Eingabeaufforderung."
L["OPTIONS_MANUAL_DELETE_ALL"] = "Alle Gegenstände"
L["OPTIONS_MANUAL_DELETE_NO_VALUE"] = "Gegenstände ohne Verkaufswert"

-- Erase Confirmation
L["OPTIONS_ERASE_CONFIRM_HEADER"] = "Löschbestätigung"
L["OPTIONS_ERASE_CONFIRM_DESCRIPTION"] = "Fragt Ja oder Nein, bevor etwas gelöscht wird."
L["OPTIONS_ENABLE_ERASE_CONFIRM"] = "Löschbestätigung aktivieren"
L["OPTIONS_ENABLE_ERASE_CONFIRM_DESCRIPTION"] =
	"Zeigt vor jedem Löschen ein Ja oder Nein, ob über die Minikarten-Schaltfläche, die Tastenbelegung oder das Beutefenster, auch für Gegenstände auf deiner Löschliste."

--------------------------------------------------------------------------------
-- Options: Merchant & Bank Panel
--------------------------------------------------------------------------------

L["TAB_MERCHANT_BANK_DESCRIPTION"] =
	"Verkauft deinen Ramsch, sobald du ein Händlerfenster öffnest, repariert dort auf Wunsch deine Ausrüstung und holt Ramsch aus deiner Bank zurück in deine Taschen, damit er gleich mit verkauft wird. Nichts auf deiner Schutzliste wird angerührt."

-- Auto-Vend
L["OPTIONS_AUTO_VEND_DESCRIPTION"] =
	"Verkauft deinen Ramsch, sobald du ein Händlerfenster öffnest, die günstigsten Gegenstände zuerst. Halte beim Öffnen des Händlers Umschalt gedrückt, um den Verkauf zu überspringen."
L["OPTIONS_ENABLE_AUTO_VEND"] = "Auto-Verkauf aktivieren"
L["OPTIONS_ENABLE_AUTO_VEND_DESCRIPTION"] =
	"Schaltet das Verkaufen bei Händlern ein oder aus. Gegenstände auf deiner Schutzliste werden nie verkauft."
L["OPTIONS_AUTO_VEND_SUMMARY"] = "Zusammenfassung im Chat"
L["OPTIONS_AUTO_VEND_LINE_ITEM"] = "Jeder Verkauf im Chat"
L["OPTIONS_AUTO_VEND_REPORT_OFF"] = "Kein Chatbericht"
L["OPTIONS_AUTO_VEND_REPORT_TITLE"] = "Chatbericht"
L["OPTIONS_AUTO_VEND_BUYBACK_SAFE"] = "Rückkaufsicheres Verkaufen"
L["OPTIONS_AUTO_VEND_BUYBACK_SAFE_DESCRIPTION"] =
	"Beendet jeden Händlerbesuch nach 12 Verkäufen, damit du alles, was der Auto-Verkauf verkauft hat, noch zurückkaufen kannst. Der Rest wird beim nächsten Händler verkauft."
L["OPTIONS_AUTO_VEND_MESSAGE_MODE_DESCRIPTION"] =
	"Was der Auto-Verkauf im Chat ausgibt. Zusammenfassung im Chat gibt eine Summe pro Besuch aus. Jeder Verkauf im Chat gibt die Summe und dann jeden Verkauf aus. Kein Chatbericht gibt nichts aus."

-- Bank Retrieval
L["OPTIONS_BANK_HEADER"] = "Bankentnahme"
L["OPTIONS_BANK_RETRIEVAL_DESCRIPTION"] =
	"Holt Ramsch aus deiner Bank, wenn du sie öffnest, damit er mit dem Rest verkauft oder gelöscht werden kann. Es wird nur aus deiner eigenen Bank genommen, nie aus einer Gildenbank oder einer accountweiten Bank."
L["OPTIONS_ENABLE_BANK_RETRIEVAL"] = "Bankentnahme aktivieren"
L["OPTIONS_ENABLE_BANK_RETRIEVAL_DESCRIPTION"] =
	"Schaltet die Bankentnahme ein oder aus. Sie holt nie mehr, als deine freien Taschenplätze fassen können."
L["OPTIONS_BANK_CUSHION_NOTE"] = "Lässt %d Taschenplätze frei, weil Taschenplatz-Warnungen aktiviert sind."
L["OPTIONS_BANK_CUSHION_NOTE_ONE"] = "Lässt 1 Taschenplatz frei, weil Taschenplatz-Warnungen aktiviert sind."

-- Auto-Repair
L["OPTIONS_AUTO_REPAIR_HEADER"] = "Auto-Reparatur"
L["OPTIONS_AUTO_REPAIR_DESCRIPTION"] =
	"Repariert deine Ausrüstung mit deinem eigenen Gold, wenn du mit einem Händler sprichst, der reparieren kann. Reicht dein Gold nicht für die ganze Rechnung, bleibt deine Ausrüstung unberührt, und eine Meldung im Chat sagt es dir. Halte beim Öffnen des Händlers Umschalt gedrückt, um die Reparatur zu überspringen."
L["OPTIONS_ENABLE_AUTO_REPAIR"] = "Auto-Reparatur aktivieren"
L["OPTIONS_ENABLE_AUTO_REPAIR_DESCRIPTION"] =
	"Schaltet die Auto-Reparatur ein oder aus. Jede Reparatur nennt im Chat, was sie gekostet hat."

--------------------------------------------------------------------------------
-- Options: Alerts & Tints Panel
--------------------------------------------------------------------------------

L["TAB_ALERTS_DESCRIPTION"] = "Was dir Magic Eraser von sich aus mitteilt, im Chat und in deinen Taschen."

-- Junk Item Tint
L["OPTIONS_TINT_HEADER"] = "Ramsch-Einfärbung"
L["OPTIONS_TINT_DESCRIPTION"] =
	"Färbt den Ramsch ein, den Magic Eraser löschen würde, damit du ihn in deinen Taschen und deiner Bank auf einen Blick erkennst."
L["OPTIONS_ENABLE_TINT"] = "Ramsch-Einfärbung aktivieren"
L["OPTIONS_ENABLE_TINT_DESCRIPTION"] =
	"Schaltet die Einfärbung ein oder aus. Funktioniert mit den Standardtaschen, Baganator, Bagnon, AdiBags, ArkInventory, BetterBags und ElvUI."
L["OPTIONS_TINT_COLOR"] = "Farbe der Einfärbung"
L["OPTIONS_TINT_COLOR_DESCRIPTION"] =
	"Farbe und Deckkraft der Einfärbung. Mit geringerer Deckkraft bleibt das Symbol des Gegenstands besser erkennbar."
L["TINT_BAGANATOR_WIDGET_LABEL"] = "Ramsch-Einfärbung (Magic Eraser)"

-- Quest Item Alerts
L["OPTIONS_QUEST_ALERTS_HEADER"] = "Hinweise zu Questgegenständen"
L["OPTIONS_QUEST_ALERTS_DESCRIPTION"] =
	"Sagt dir sofort Bescheid, wenn ein Gegenstand abgeschlossener Quests oder ein unbrauchbarer Queststarter in deinen Taschen sicher gelöscht werden kann."
L["OPTIONS_ENABLE_QUEST_ALERTS"] = "Hinweise zu Questgegenständen aktivieren"
L["OPTIONS_ENABLE_QUEST_ALERTS_DESCRIPTION"] =
	"Schaltet die Hinweise im Chat ein oder aus. Gegenstände abgeschlossener Quests und unbrauchbare Queststarter werden so oder so gelöscht."

-- Bag-Space Warnings
L["OPTIONS_BAGS_FULL_HEADER"] = "Taschenplatz-Warnungen"
L["OPTIONS_BAGS_FULL_DESCRIPTION"] =
	"Warnt dich, wenn sich deine letzten freien Taschenplätze füllen. Bleibt still, solange ein Händler-, Briefkasten- oder Bankfenster geöffnet ist."
L["OPTIONS_ENABLE_BAGS_FULL_WARNINGS"] = "Taschenplatz-Warnungen aktivieren"
L["OPTIONS_ENABLE_BAGS_FULL_WARNINGS_DESCRIPTION"] = "Schaltet den Countdown im Chat ein oder aus."
L["OPTIONS_BAGS_FULL_THRESHOLD"] = "Schwellenwert für freie Plätze"
L["OPTIONS_BAGS_FULL_THRESHOLD_DESCRIPTION"] =
	"Ab wie vielen freien Plätzen der Countdown beginnt. Solange die Warnungen aktiv sind, lässt die Bankentnahme auch so viele Plätze frei."

-- Junk Item Tooltips
L["OPTIONS_TOOLTIPS_HEADER"] = "Ramsch-Tooltips"
L["OPTIONS_TOOLTIPS_DESCRIPTION"] =
	"Fügt dem Tooltip jedes Gegenstands in deinen Taschen eine Zeile hinzu, die sagt, warum Magic Eraser ihn löschen würde oder welche Schutzliste ihn schützt."
L["OPTIONS_ENABLE_TOOLTIPS"] = "Ramsch-Tooltips aktivieren"
L["OPTIONS_ENABLE_TOOLTIPS_DESCRIPTION"] = "Schaltet die Zeilen von Magic Eraser in Gegenstands-Tooltips ein oder aus."

--------------------------------------------------------------------------------
-- Options: Item Lists
--------------------------------------------------------------------------------

-- Shared by every player-managed item list panel; never names the list itself.
L["OPTIONS_LIST_GLOBAL"] = "Alle Charaktere"
L["OPTIONS_LIST_ADD_FROM_BAGS"] = "Aus Taschen hinzufügen"
L["OPTIONS_LIST_ADD_FROM_BAGS_DESCRIPTION"] =
	"Wähle etwas aus, das du bei dir trägst. Die Taschen schließen sich, wenn das Optionsfenster geöffnet wird, daher ersetzt das hier das Hineinziehen eines Gegenstands."
L["OPTIONS_LIST_ADD_ID"] = "Über Gegenstands-ID hinzufügen"
L["OPTIONS_LIST_ADD_ID_DESCRIPTION"] =
	"Gib eine Gegenstands-ID ein und drücke die Eingabetaste. Du kannst auch einen Gegenstandslink im Chat mit Umschalt + Linksklick hier einfügen."
L["OPTIONS_LIST_ADD_ID_INVALID"] =
	"Gib eine Gegenstands-ID ein oder füge einen Gegenstandslink aus dem Chat mit Umschalt + Linksklick ein."
L["OPTIONS_LIST_REMOVE"] = "Entfernen"
L["OPTIONS_LIST_EMPTY"] = "Diese Liste ist leer."
L["OPTIONS_LIST_CLEAR"] = "Liste leeren"
L["OPTIONS_LIST_CLEAR_DESCRIPTION"] =
	"Entfernt alle Gegenstände aus dieser Liste. Ein Charakter mit leerer Liste verschwindet aus der Liste links, außer es ist der, den du gerade spielst."
L["OPTIONS_LIST_CLEAR_CONFIRM"] =
	"Alle Gegenstände aus dieser Liste entfernen? Das lässt sich nicht rückgängig machen."

--------------------------------------------------------------------------------
-- Options: Protect List
--------------------------------------------------------------------------------

L["OPTIONS_PROTECT_DESCRIPTION"] =
	"Gegenstände auf einer Schutzliste werden nie gelöscht und nie verkauft. Die Liste für Alle Charaktere schützt einen Gegenstand überall, die eigene Liste eines Charakters nur dort."
L["OPTIONS_PROTECT_PROMOTE_DESCRIPTION"] =
	"Verschiebt diesen Gegenstand auf die Liste für Alle Charaktere, damit er überall geschützt ist."

--------------------------------------------------------------------------------
-- Options: Erase List
--------------------------------------------------------------------------------

L["OPTIONS_ERASE_DESCRIPTION"] =
	"Gegenstände auf einer Löschliste gelten immer als Ramsch, egal was sie wert sind. Sie werden wie jeder andere Ramsch gelöscht und verkauft. Deine Schutzliste hat trotzdem Vorrang, und eine Zeile, die sie überstimmt, zeigt Geschützt an."
L["OPTIONS_ERASE_PROMOTE_DESCRIPTION"] =
	"Verschiebt diesen Gegenstand auf die Liste für Alle Charaktere, damit er auf jedem Charakter gelöscht wird, auch auf denen, für die er nie hinzugefügt wurde."
L["OPTIONS_LIST_PROTECTED_TAG"] = "Geschützt"
L["OPTIONS_ERASE_RESTORE"] = "Standard wiederherstellen"
L["OPTIONS_ERASE_RESTORE_DESCRIPTION"] =
	"Setzt die Löschliste dieses Charakters auf die Gegenstände zurück, mit denen Magic Eraser sie anlegt."
L["OPTIONS_ERASE_RESTORE_CONFIRM"] =
	"Die Löschliste dieses Charakters leeren und nur die Gegenstände zurückholen, mit denen Magic Eraser sie anlegt? Alles, was du selbst hinzugefügt hast, wird entfernt."
L["OPTIONS_ERASE_RESTORE_GLOBAL_DESCRIPTION"] =
	"Leert die Löschliste für Alle Charaktere, die Magic Eraser leer anlegt. Die eigene Liste jedes Charakters bleibt unverändert."
L["OPTIONS_ERASE_RESTORE_GLOBAL_CONFIRM"] =
	"Die Löschliste für Alle Charaktere leeren? Alles darauf wird entfernt, und die eigene Liste jedes Charakters bleibt unverändert."
