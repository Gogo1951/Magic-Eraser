local L = LibStub("AceLocale-3.0"):NewLocale("MagicEraser", "itIT")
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
	"Versione %s. Le impostazioni (inclusa l'opzione per disabilitare questo messaggio) si trovano in Opzioni > AddOn > Magic Eraser. Ti piace questo add-on? Dillo a un amico, aggiungilo ai preferiti su CurseForge o dagli una stella su GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] =
	"Per sicurezza, il pannello delle opzioni non può essere aperto durante il combattimento."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Per sicurezza, l'elenco delle assegnazioni tasti non può essere aperto durante il combattimento."
-- The two %s are the game's own Options and Key Bindings menu labels, in that order.
L["KEY_BINDINGS_LOCATION"] = "Apri il menu di gioco, poi %s, poi %s, e cerca la sezione Magic Eraser."

-- Eraser
L["COMBAT_LOCKOUT"] = "Per sicurezza, gli oggetti non possono essere eliminati durante il combattimento."
L["CONFIRM_ERASE"] = "Eliminare %s%s?"
L["BAGS_FULL"] = "Le tue borse sono piene!"
L["BAGS_FULL_NUDGE"] = "Le tue borse sono quasi piene. Ti restano %d slot."
L["BAGS_FULL_NUDGE_ONE"] = "Le tue borse sono quasi piene. Ti resta 1 slot."
L["BAGS_FULL_JUNK"] =
	"Le tue borse sono piene, ma hai %d slot occupati da spazzatura. Fai clic destro sul pulsante della minimappa per eliminarne un po'."
L["BAGS_FULL_JUNK_ONE"] =
	"Le tue borse sono piene, ma hai 1 slot occupato da spazzatura. Fai clic destro sul pulsante della minimappa per eliminarla."
L["LOOT_ERASE_TITLE"] = "Elimina il minor valore"
L["LOOT_ERASE_BUTTON"] = "Elimina %s"
L["CURSOR_TOO_FAST"] = "Piano! Stai cliccando più velocemente di quanto il gioco possa eliminare gli oggetti."
L["ERASE_CANDIDATE_CHANGED"] =
	"Quell'oggetto è cambiato prima di poter essere eliminato, quindi non è stato eliminato nulla. Controlla il tuo Oggetto di minor valore e riprova."
L["ERASED_ITEM"] = "%s%s eliminato."
L["QUEST_ITEM_READY"] = "%s%s ora può essere eliminato in sicurezza. È avanzato da una missione che hai completato."
L["QUEST_STARTER_UNAVAILABLE"] =
	"%s%s ora può essere eliminato in sicurezza. Avvia una missione che la tua razza o classe non potrà mai accettare."

-- Auto-Vend
L["SOLD_ITEM"] = "%s%s venduto, valore %s."
L["SOLD_SUMMARY"] = "%s oggetti (%s slot borse) venduti, valore %s."
L["SOLD_SUMMARY_ONE_SLOT"] = "%s oggetti (1 slot borsa) venduti, valore %s."
L["SOLD_SUMMARY_ONE_ITEM"] = "1 oggetto (1 slot borsa) venduto, valore %s."
L["AUTO_VEND_SHIFT_HINT"] = "Tieni premuto Maiusc mentre apri un mercante per saltare la Vendita automatica."
L["AUTO_VEND_COMBAT_DEFERRED"] = "La Vendita automatica venderà al termine del combattimento."

-- Auto-Repair
L["REPAIRED_GEAR"] = "Equipaggiamento riparato per %s."
L["REPAIR_TOO_EXPENSIVE"] =
	"La riparazione costa %s, più di quanto hai, quindi il tuo equipaggiamento non è stato riparato."

-- Bank Retrieval
L["BANK_RETRIEVED"] = "%s oggetti (%s slot borse) prelevati dalla tua banca, valore %s."
L["BANK_RETRIEVED_ONE_SLOT"] = "%s oggetti (1 slot borsa) prelevati dalla tua banca, valore %s."
L["BANK_RETRIEVED_ONE_ITEM"] = "1 oggetto (1 slot borsa) prelevato dalla tua banca, valore %s."

-- Protect List & Erase List
L["PROTECT_LIST_ADDED"] = "%s aggiunto alla tua Lista protetti."
L["PROTECT_LIST_MOVED"] = "%s spostato dalla tua Lista eliminazione alla tua Lista protetti."
L["PROTECT_LIST_ALREADY"] = "%s è già nella tua Lista protetti."
L["PROTECT_LIST_REMOVED"] = "%s rimosso dalla tua Lista protetti."
L["ERASE_LIST_ADDED"] = "%s aggiunto alla tua Lista eliminazione."
L["ERASE_LIST_ALREADY"] = "%s è già nella tua Lista eliminazione."
L["ERASE_LIST_PROTECTED"] = "%s è nella tua Lista protetti, che ha sempre la precedenza. Rimuovilo prima da lì."
L["NO_HOVERED_ITEM"] = "Passa il mouse su un oggetto, poi premi di nuovo il tasto."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["LOWEST_VALUE_ITEM"] = "Oggetto di minor valore"
L["CLUTTER_REPORT"] = "Rapporto spazzatura"
L["CLUTTER_ITEMS"] = "(%s oggetti)"
L["CLUTTER_ITEMS_ONE"] = "(1 oggetto)"
L["CLUTTER_SLOTS"] = "%s slot borse"
L["CLUTTER_SLOTS_ONE"] = "1 slot borsa"
L["NO_VALUE"] = "Nessun valore"
L["MENU_TOGGLE"] = "Attiva/Disattiva"
L["ACTION_ERASE"] = "Elimina"
L["ACTION_PROTECT"] = "Proteggi"
L["ACTION_CLEAR_PROTECT_LIST"] = "Svuota Lista protetti"
L["MENU_OPTIONS"] = "Opzioni di Magic Eraser"
L["MENU_ON"] = "Attivo"
L["MENU_OFF"] = "Disattivo"
L["MENU_MORE"] = "Altri %d"
L["MENU_MORE_FEATURES"] = "Altre funzionalità"
L["MENU_FEATURE_COUNT_ON"] = "%d attive"
L["MENU_FEATURE_COUNT_OFF"] = "%d disattivate"
L["MENU_CLICK_RIGHT"] = "Clic destro"
L["MENU_UNPROTECT_NOTE"] = "Clicca su un oggetto per rimuoverlo dalla tua Lista protetti."

--------------------------------------------------------------------------------
-- Item Tooltips
--------------------------------------------------------------------------------

L["TOOLTIP_JUNK"] = "Spazzatura"
L["TOOLTIP_PROTECTED"] = "Protetto"
L["TOOLTIP_ERASED_NEXT"] = "Prossimo da eliminare"
L["TOOLTIP_SOLD_NOT_ERASED"] = "Venduto, non eliminato"
L["TOOLTIP_PROTECTED_CHARACTER"] = "Lista di questo personaggio"
L["TOOLTIP_PROTECTED_GLOBAL"] = "Lista di tutti i personaggi"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_ERASE"] = "Elimina oggetto di minor valore"
L["BINDING_ADD_TO_PROTECT_LIST"] = "Aggiungi oggetto sotto il mouse alla Lista protetti"
L["BINDING_ADD_TO_ERASE_LIST"] = "Aggiungi oggetto sotto il mouse alla Lista eliminazione"

--------------------------------------------------------------------------------
-- Shared Labels
--------------------------------------------------------------------------------

L["AUTO_VEND"] = "Vendita automatica"
L["AUTO_VEND_DESCRIPTION"] =
	"Vende la tua spazzatura non appena apri la finestra di un mercante, a partire da quella di minor valore."
L["TAB_ERASING"] = "Eliminazione"
L["TAB_MERCHANT_BANK"] = "Mercante e banca"
L["TAB_ALERTS"] = "Avvisi e tinte"
L["TAB_PROTECT_LIST"] = "Lista protetti"
L["TAB_ERASE_LIST"] = "Lista eliminazione"
L["BAGS_CLEAN_CONGRATS"] = "Congratulazioni, le tue borse sono piene di cose utili!"
L["BAGS_CLEAN_HINT"] = "Dovrai eliminare qualcosa manualmente se vuoi liberare più spazio."
L["LOADING_ITEM"] = "Caricamento ID: %d"

-- The label above the Example lines under features that print to chat.
L["SAMPLE_EXAMPLE"] = "Esempio"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Elimina e vendi automaticamente la spazzatura per liberare spazio nelle borse. Elimina oggetti di missioni completate, cibo, bevande e munizioni ormai superati, spazzatura da mercante, equipaggiamento bianco e oggetti grigi dal menu della minimappa, vendi il resto dal prossimo mercante e ripara automaticamente il tuo equipaggiamento."
L["OPTIONS_ENABLE_WELCOME"] = "Abilita messaggio di benvenuto"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"Mostra in chat un messaggio di benvenuto di una riga con la versione ogni volta che accedi."
L["OPTIONS_ENABLE_MINIMAP"] = "Abilita pulsante della minimappa"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Mostra il pulsante di Magic Eraser sulla minimappa. La sua icona è il tuo Oggetto di minor valore. Fai clic destro per eliminare quell'oggetto. Fai clic sinistro, o tieni fermo il cursore sopra, per aprire un menu con tutto il resto."

-- Features
L["OPTIONS_FEATURES_HEADER"] = "Funzionalità"

-- Key Bindings
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Assegnazione tasti"
L["OPTIONS_KEY_SET"] = "Assegna tasto"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Apre l'elenco delle assegnazioni tasti del gioco, dove Magic Eraser ha una sua sezione."
L["OPTIONS_KEY_BINDING_ERASE_DESCRIPTION"] =
	"Elimina il tuo Oggetto di minor valore, come la riga Elimina nel menu della minimappa. Non c'è anteprima prima di premere il tasto, quindi assegnalo a un tasto che non premeresti per sbaglio."
L["OPTIONS_KEY_BINDING_PROTECT_DESCRIPTION"] =
	"Protegge l'oggetto sotto il mouse su questo personaggio, ovunque tu lo veda. Funziona con borse, banca, mercante e finestra del bottino. Se era nella Lista eliminazione di questo personaggio, viene tolto da lì."
L["OPTIONS_KEY_BINDING_ERASE_LIST_DESCRIPTION"] =
	"Aggiunge l'oggetto sotto il mouse alla Lista eliminazione di questo personaggio, qualunque sia il suo valore. La tua Lista protetti ha comunque la precedenza."

-- /Commands
L["OPTIONS_COMMANDS_HEADER"] = "/Comandi"
L["OPTIONS_COMMAND"] = "/eraser"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Apre il pannello delle opzioni di questo add-on."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

-- Help Magic Eraser Level Up
L["OPTIONS_LEVEL_UP_TITLE"] = "Aiuta Magic Eraser a salire di livello"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Questo add-on è stato creato da giocatori che amano questo gioco e vogliono renderlo il più divertente possibile per tutti. Non chiederemo mai donazioni. La vera soddisfazione è sapere che il nostro lavoro rende il gioco un po' migliore per te. Se è così, ci piacerebbe saperlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Ecco alcuni modi in cui puoi aiutarci a raggiungere più giocatori."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Condividi i tuoi commenti: hai trovato un bug o hai un'idea? Faccelo sapere su Discord. I tuoi commenti ci aiutano a migliorare l'add-on, e le pull request sono sempre benvenute."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Dillo a un amico: conosci qualcuno a cui potrebbe piacere questo add-on? Parlagliene. Il passaparola aiuta più giocatori a scoprire ottimi add-on."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• Aggiungi ai preferiti su CurseForge: apri il link di CurseForge qui sotto, accedi e clicca sulla stella sotto il pulsante "Download". I preferiti aiutano più giocatori a scoprire l\'add-on.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Dai una stella su GitHub: apri il link di GitHub qui sotto, accedi e clicca su "Star" in alto a destra. Le stelle aiutano il progetto ad accedere a più strumenti di sviluppo gratuiti.'
L["OPTIONS_LEVEL_UP_THANKS"] = "Grazie per aver scelto Magic Eraser!"

-- Feedback & Support Links
L["OPTIONS_FEEDBACK"] = "Commenti e supporto"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Link per commenti e supporto"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Per copiare un link, clicca nella sua casella, poi premi Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versione %s"

--------------------------------------------------------------------------------
-- Options: Erasing Panel
--------------------------------------------------------------------------------

L["TAB_ERASING_DESCRIPTION"] =
	"Ogni Elimina rimuove la spazzatura di minor valore nelle tue borse, una pila alla volta. Elimina dal pulsante della minimappa, con un tasto o dalla finestra del bottino quando le tue borse sono piene."
L["TAB_ERASING_RESTORE_NOTE"] =
	"Nota: quasi tutto ciò che elimini per errore può ancora essere recuperato tramite il servizio di Ripristino oggetti di Blizzard!"

-- What Counts as Junk
L["OPTIONS_JUNK_HEADER"] = "Cosa conta come spazzatura"
L["OPTIONS_JUNK_DESCRIPTION"] =
	"Scegli quali tipi di oggetti vengono eliminati. Sono regole generali. Per perfezionarle, aggiungi un oggetto alla tua Lista protetti per tenerlo sempre, o alla tua Lista eliminazione per eliminarlo sempre."
L["OPTIONS_KIND_QUEST"] = "Oggetti di missioni completate"
L["OPTIONS_KIND_QUEST_DESCRIPTION"] = "Oggetti che avanzano dopo aver consegnato l'ultima missione che li richiede."
L["OPTIONS_KIND_STARTER"] = "Avvii di missione inaccessibili"
L["OPTIONS_KIND_STARTER_DESCRIPTION"] =
	"Oggetti che avviano una missione che la tua razza o classe non potrà mai accettare."
L["OPTIONS_KIND_FOOD"] = "Cibo e bevande superati"
L["OPTIONS_KIND_FOOD_DESCRIPTION"] =
	"Cibo e bevande quando superi di dieci livelli il livello richiesto. Pane e acqua iniziali se ne vanno al livello 5. Il cibo e le bevande migliori venduti dai mercanti o evocati dai maghi vengono sempre conservati."
L["OPTIONS_KIND_AMMO"] = "Frecce e proiettili superati"
L["OPTIONS_KIND_AMMO_DESCRIPTION"] =
	"Frecce e proiettili non appena puoi usarne un tipo migliore venduto dai mercanti. Le migliori munizioni da mercante per il tuo livello non vengono mai eliminate."
L["OPTIONS_KIND_WHITE"] = "Armi e armature bianche"
L["OPTIONS_KIND_WHITE_DESCRIPTION"] =
	"Armi e armature bianche che un mercante compra. Strumenti di professione, camicie, abiti eleganti e oggetti bianchi ancora richiesti da una missione vengono tenuti."
L["OPTIONS_KIND_CRAFTED"] = "Armi e armature create"
L["OPTIONS_KIND_CRAFTED_DESCRIPTION"] =
	"Armi e armature bianche create da un giocatore, come l'equipaggiamento che hai creato per un alt. L'opzione Armi e armature bianche le esclude, quindi decide solo questa casella."
L["OPTIONS_KIND_GRAY"] = "Spazzatura grigia"
L["OPTIONS_KIND_GRAY_DESCRIPTION"] = "Qualsiasi oggetto grigio che un mercante compra."
L["OPTIONS_KIND_MEAT_FISH"] = "Carne e pesce superati"
L["OPTIONS_KIND_MEAT_FISH_DESCRIPTION"] =
	"Carne e pesce usati da una ricetta di cucina, compreso il pesce crudo commestibile, quando li superi di dieci livelli. Il pesce commestibile che nessuna ricetta usa conta come Cibo e bevande superati."
L["OPTIONS_KIND_KNOWN_RECIPE"] = "Ricette vincolate già conosciute"
L["OPTIONS_KIND_KNOWN_RECIPE_DESCRIPTION"] =
	"Ricette, modelli, progetti e libri di classe vincolati che conosci già. Quelli non vincolati vengono tenuti per i tuoi alt, così come quelli che puoi ancora scambiare o restituire con rimborso."
L["OPTIONS_KIND_KNOWN_COLLECTIBLE"] = "Collezionabili vincolati già conosciuti"
L["OPTIONS_KIND_KNOWN_COLLECTIBLE_DESCRIPTION"] =
	"Giocattoli, cavalcature e mascotte vincolati che hai già imparato. Una mascotte che puoi imparare di nuovo viene tenuta, così come tutto ciò che puoi ancora scambiare o restituire con rimborso."
L["OPTIONS_KIND_HOLIDAY_TOY"] = "Giocattoli delle festività"
L["OPTIONS_KIND_HOLIDAY_TOY_DESCRIPTION"] =
	"Oggetti delle festività puramente decorativi, come fuochi d'artificio, vischio e bacchette per travestimenti, quando la loro festività finisce. Quelli che scadono da soli sono subito spazzatura. Vestiti, mascotte, palle di neve, cibo, bevande e tutto ciò che aiuta in combattimento vengono tenuti. Il prelievo dalla banca preleva anche questi giocattoli dalla tua banca."
L["OPTIONS_KIND_UNCHECKED_DESCRIPTION"] =
	"Se non è spuntato, non è spazzatura. Non viene mai eliminato, venduto o prelevato dalla banca."
L["OPTIONS_KINDS_NONE_CHECKED"] =
	"Nessun tipo è spuntato, quindi vengono eliminati o venduti solo gli oggetti della tua Lista eliminazione."

-- Maximum Value to Erase
L["OPTIONS_VALUE_CAP_HEADER"] = "Valore massimo da eliminare"
L["OPTIONS_VALUE_CAP_DESCRIPTION"] = "Non elimina mai un oggetto o una pila che valga più del limite impostato sotto."
L["OPTIONS_ENABLE_VALUE_CAP"] = "Abilita valore massimo da eliminare"
L["OPTIONS_ENABLE_VALUE_CAP_DESCRIPTION"] =
	"Attiva o disattiva il limite di valore. La Vendita automatica vende comunque ciò che viene trattenuto, e la tua Lista eliminazione non è soggetta al limite."
L["OPTIONS_VALUE_CAP_LIMIT_DESCRIPTION"] =
	"Le pile che valgono più di questo, contando il valore di vendita dell'intera pila, non vengono mai eliminate."

-- Skip Typing DELETE
-- %s in the next four is the word the game's own delete prompt asks for, filled from DELETE_ITEM_CONFIRM_STRING.
L["OPTIONS_MANUAL_DELETE_HEADER"] = "Senza digitare %s"
-- The first %s is that word, the second the game's name for Rare quality.
L["OPTIONS_MANUAL_DELETE_PROMPT_DESCRIPTION"] =
	'Per impostazione predefinita, il gioco ti fa digitare "%s" quando elimini un oggetto %s o superiore. Questo trasforma la richiesta in un semplice Sì o No.'
L["OPTIONS_ENABLE_MANUAL_DELETE_AUTOFILL"] = "Abilita Senza digitare %s"
L["OPTIONS_ENABLE_MANUAL_DELETE_AUTOFILL_DESCRIPTION"] =
	"Attiva o disattiva Senza digitare %s. Il gioco chiede comunque Sì o No; sparisce solo la digitazione."
L["OPTIONS_MANUAL_DELETE_SCOPE_DESCRIPTION"] =
	"Oggetti senza valore di vendita semplifica solo gli oggetti che nessun mercante compra. Tutti gli oggetti semplifica ogni richiesta da digitare."
L["OPTIONS_MANUAL_DELETE_ALL"] = "Tutti gli oggetti"
L["OPTIONS_MANUAL_DELETE_NO_VALUE"] = "Oggetti senza valore di vendita"

-- Erase Confirmation
L["OPTIONS_ERASE_CONFIRM_HEADER"] = "Conferma eliminazione"
L["OPTIONS_ERASE_CONFIRM_DESCRIPTION"] = "Chiede Sì o No prima di eliminare qualsiasi cosa."
L["OPTIONS_ENABLE_ERASE_CONFIRM"] = "Abilita conferma eliminazione"
L["OPTIONS_ENABLE_ERASE_CONFIRM_DESCRIPTION"] =
	"Mostra un Sì o No prima di ogni eliminazione, dal pulsante della minimappa, dal tasto assegnato o dalla finestra del bottino, inclusi gli oggetti nella tua Lista eliminazione."

--------------------------------------------------------------------------------
-- Options: Merchant & Bank Panel
--------------------------------------------------------------------------------

L["TAB_MERCHANT_BANK_DESCRIPTION"] =
	"Vende la tua spazzatura non appena apri la finestra di un mercante, ripara lì il tuo equipaggiamento se lo desideri e riporta nelle borse la spazzatura che hai in banca perché venga venduta insieme. Niente di ciò che è nella tua Lista protetti viene toccato."

-- Auto-Vend
L["OPTIONS_AUTO_VEND_DESCRIPTION"] =
	"Vende la tua spazzatura non appena apri la finestra di un mercante, a partire da quella di minor valore. Tieni premuto Maiusc mentre apri il mercante per saltare la vendita."
L["OPTIONS_ENABLE_AUTO_VEND"] = "Abilita Vendita automatica"
L["OPTIONS_ENABLE_AUTO_VEND_DESCRIPTION"] =
	"Attiva o disattiva la vendita ai mercanti. Gli oggetti nella tua Lista protetti non vengono mai venduti."
L["OPTIONS_AUTO_VEND_SUMMARY"] = "Riepilogo in chat"
L["OPTIONS_AUTO_VEND_LINE_ITEM"] = "Ogni vendita in chat"
L["OPTIONS_AUTO_VEND_REPORT_OFF"] = "Nessun resoconto in chat"
L["OPTIONS_AUTO_VEND_REPORT_TITLE"] = "Resoconto in chat"
L["OPTIONS_AUTO_VEND_BUYBACK_SAFE"] = "Vendita sicura per il riacquisto"
L["OPTIONS_AUTO_VEND_BUYBACK_SAFE_DESCRIPTION"] =
	"Ferma ogni visita al mercante a 12 vendite, così tutto ciò che la Vendita automatica ha venduto si può ancora riacquistare. Il resto si vende al prossimo mercante."
L["OPTIONS_AUTO_VEND_MESSAGE_MODE_DESCRIPTION"] =
	"Cosa scrive in chat la Vendita automatica. Riepilogo in chat scrive un totale per visita. Ogni vendita in chat scrive il totale, poi ogni vendita. Nessun resoconto in chat non scrive nulla."

-- Bank Retrieval
L["OPTIONS_BANK_HEADER"] = "Prelievo dalla banca"
L["OPTIONS_BANK_RETRIEVAL_DESCRIPTION"] =
	"Preleva la spazzatura dalla tua banca quando la apri, così può essere venduta o eliminata insieme al resto. Preleva solo dalla tua banca personale, mai da una banca di gilda o da una banca condivisa dall'account."
L["OPTIONS_ENABLE_BANK_RETRIEVAL"] = "Abilita prelievo dalla banca"
L["OPTIONS_ENABLE_BANK_RETRIEVAL_DESCRIPTION"] =
	"Attiva o disattiva il Prelievo dalla banca. Non preleva mai più di quanto possano contenere i tuoi slot borse liberi."
L["OPTIONS_BANK_CUSHION_NOTE"] = "Lascia liberi %d slot borse, perché gli Avvisi di spazio nelle borse sono attivi."
L["OPTIONS_BANK_CUSHION_NOTE_ONE"] = "Lascia libero 1 slot borsa, perché gli Avvisi di spazio nelle borse sono attivi."

-- Auto-Repair
L["OPTIONS_AUTO_REPAIR_HEADER"] = "Riparazione automatica"
L["OPTIONS_AUTO_REPAIR_DESCRIPTION"] =
	"Ripara il tuo equipaggiamento con il tuo oro quando parli con un mercante che può farlo. Se non puoi pagare tutto il conto, il tuo equipaggiamento resta com'è e un messaggio in chat te lo dice. Tieni premuto Maiusc mentre apri il mercante per saltare la riparazione."
L["OPTIONS_ENABLE_AUTO_REPAIR"] = "Abilita Riparazione automatica"
L["OPTIONS_ENABLE_AUTO_REPAIR_DESCRIPTION"] =
	"Attiva o disattiva la Riparazione automatica. Ogni riparazione indica in chat quanto è costata."

--------------------------------------------------------------------------------
-- Options: Alerts & Tints Panel
--------------------------------------------------------------------------------

L["TAB_ALERTS_DESCRIPTION"] = "Cosa ti dice Magic Eraser di sua iniziativa, in chat e nelle tue borse."

-- Junk Item Tint
L["OPTIONS_TINT_HEADER"] = "Tinta degli oggetti spazzatura"
L["OPTIONS_TINT_DESCRIPTION"] =
	"Colora la spazzatura che Magic Eraser eliminerebbe, così la individui a colpo d'occhio nelle tue borse e in banca."
L["OPTIONS_ENABLE_TINT"] = "Abilita tinta degli oggetti spazzatura"
L["OPTIONS_ENABLE_TINT_DESCRIPTION"] =
	"Attiva o disattiva la tinta. Funziona con le borse predefinite, Baganator, Bagnon, AdiBags, ArkInventory, BetterBags ed ElvUI."
L["OPTIONS_TINT_COLOR"] = "Colore della tinta"
L["OPTIONS_TINT_COLOR_DESCRIPTION"] =
	"Il colore e l'opacità della tinta. Con un'opacità più bassa l'icona dell'oggetto resta più leggibile."
L["TINT_BAGANATOR_WIDGET_LABEL"] = "Tinta degli oggetti spazzatura (Magic Eraser)"

-- Quest Item Alerts
L["OPTIONS_QUEST_ALERTS_HEADER"] = "Avvisi oggetti di missione"
L["OPTIONS_QUEST_ALERTS_DESCRIPTION"] =
	"Ti avvisa non appena un Oggetto di missioni completate o un Avvio di missione inaccessibile nelle tue borse può essere eliminato in sicurezza."
L["OPTIONS_ENABLE_QUEST_ALERTS"] = "Abilita avvisi oggetti di missione"
L["OPTIONS_ENABLE_QUEST_ALERTS_DESCRIPTION"] =
	"Attiva o disattiva gli avvisi in chat. Gli Oggetti di missioni completate e gli Avvii di missione inaccessibili vengono eliminati comunque."

-- Bag-Space Warnings
L["OPTIONS_BAGS_FULL_HEADER"] = "Avvisi di spazio nelle borse"
L["OPTIONS_BAGS_FULL_DESCRIPTION"] =
	"Ti avvisa mentre si riempiono i tuoi ultimi slot borse liberi. Resta in silenzio mentre è aperta la finestra di un mercante, della cassetta postale o della banca."
L["OPTIONS_ENABLE_BAGS_FULL_WARNINGS"] = "Abilita avvisi di spazio nelle borse"
L["OPTIONS_ENABLE_BAGS_FULL_WARNINGS_DESCRIPTION"] = "Attiva o disattiva il conto alla rovescia in chat."
L["OPTIONS_BAGS_FULL_THRESHOLD"] = "Soglia di slot liberi"
L["OPTIONS_BAGS_FULL_THRESHOLD_DESCRIPTION"] =
	"Quanti slot liberi fanno partire il conto alla rovescia. Mentre gli avvisi sono attivi, anche il Prelievo dalla banca lascia liberi altrettanti slot."

-- Junk Item Tooltips
L["OPTIONS_TOOLTIPS_HEADER"] = "Tooltip degli oggetti spazzatura"
L["OPTIONS_TOOLTIPS_DESCRIPTION"] =
	"Aggiunge una riga al tooltip di ogni oggetto nelle tue borse che dice perché Magic Eraser lo eliminerebbe, o quale Lista protetti lo tiene al sicuro."
L["OPTIONS_ENABLE_TOOLTIPS"] = "Abilita tooltip degli oggetti spazzatura"
L["OPTIONS_ENABLE_TOOLTIPS_DESCRIPTION"] = "Attiva o disattiva le righe di Magic Eraser nei tooltip degli oggetti."

--------------------------------------------------------------------------------
-- Options: Item Lists
--------------------------------------------------------------------------------

-- Shared by every player-managed item list panel; never names the list itself.
L["OPTIONS_LIST_GLOBAL"] = "Tutti i personaggi"
L["OPTIONS_LIST_ADD_FROM_BAGS"] = "Aggiungi dalle borse"
L["OPTIONS_LIST_ADD_FROM_BAGS_DESCRIPTION"] =
	"Scegli qualsiasi cosa tu abbia con te. Le borse si chiudono quando si apre il pannello delle opzioni, quindi questo sostituisce il trascinamento di un oggetto qui."
L["OPTIONS_LIST_ADD_ID"] = "Aggiungi tramite ID oggetto"
L["OPTIONS_LIST_ADD_ID_DESCRIPTION"] =
	"Digita un ID oggetto e premi Invio. Puoi anche fare Maiusc + clic sinistro su un collegamento a un oggetto in chat per inserirlo qui."
L["OPTIONS_LIST_ADD_ID_INVALID"] =
	"Digita un ID oggetto, oppure fai Maiusc + clic sinistro su un collegamento a un oggetto in chat."
L["OPTIONS_LIST_REMOVE"] = "Rimuovi"
L["OPTIONS_LIST_EMPTY"] = "Questa lista è vuota."
L["OPTIONS_LIST_CLEAR"] = "Svuota lista"
L["OPTIONS_LIST_CLEAR_DESCRIPTION"] =
	"Rimuove tutti gli oggetti da questa lista. Un personaggio con la lista vuota sparisce dall'elenco a sinistra, a meno che non sia quello che stai giocando."
L["OPTIONS_LIST_CLEAR_CONFIRM"] = "Rimuovere tutti gli oggetti da questa lista? L'operazione non può essere annullata."

--------------------------------------------------------------------------------
-- Options: Protect List
--------------------------------------------------------------------------------

L["OPTIONS_PROTECT_DESCRIPTION"] =
	"Gli oggetti in una Lista protetti non vengono mai eliminati né venduti. La lista Tutti i personaggi protegge un oggetto ovunque, mentre la lista di un personaggio lo protegge solo su quel personaggio."
L["OPTIONS_PROTECT_PROMOTE_DESCRIPTION"] =
	"Sposta questo oggetto nella lista Tutti i personaggi, così è protetto ovunque."

--------------------------------------------------------------------------------
-- Options: Erase List
--------------------------------------------------------------------------------

L["OPTIONS_ERASE_DESCRIPTION"] =
	"Gli oggetti in una Lista eliminazione sono sempre spazzatura, qualunque sia il loro valore. Vengono eliminati e venduti come qualsiasi altra spazzatura. La tua Lista protetti ha comunque la precedenza, e le righe su cui prevale mostrano Protetto."
L["OPTIONS_ERASE_PROMOTE_DESCRIPTION"] =
	"Sposta questo oggetto nella lista Tutti i personaggi, così viene eliminato su ogni personaggio, anche su quelli per cui non era mai stato aggiunto."
L["OPTIONS_LIST_PROTECTED_TAG"] = "Protetto"
L["OPTIONS_ERASE_RESTORE"] = "Ripristina predefiniti"
L["OPTIONS_ERASE_RESTORE_DESCRIPTION"] =
	"Riporta la Lista eliminazione di questo personaggio agli oggetti con cui Magic Eraser la fa partire."
L["OPTIONS_ERASE_RESTORE_CONFIRM"] =
	"Svuotare la Lista eliminazione di questo personaggio e rimettere solo gli oggetti con cui Magic Eraser la fa partire? Tutto ciò che hai aggiunto tu viene rimosso."
L["OPTIONS_ERASE_RESTORE_GLOBAL_DESCRIPTION"] =
	"Svuota la Lista eliminazione di Tutti i personaggi, che Magic Eraser fa partire vuota. La lista di ogni personaggio non viene toccata."
L["OPTIONS_ERASE_RESTORE_GLOBAL_CONFIRM"] =
	"Svuotare la Lista eliminazione di Tutti i personaggi? Tutto ciò che contiene viene rimosso, e la lista di ogni personaggio non viene toccata."
