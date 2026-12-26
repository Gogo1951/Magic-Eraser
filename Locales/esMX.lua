local L = LibStub("AceLocale-3.0"):NewLocale("MagicEraser", "esMX")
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
	"Versión %s. Los ajustes (incluida la opción para desactivar este mensaje) están en Opciones > AddOns > Magic Eraser. ¿Te gusta este add-on? Díselo a un amigo, márcalo como favorito en CurseForge o dale una estrella en GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Por seguridad, el panel de opciones no se puede abrir durante el combate."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Por seguridad, la lista de asignación de teclas no se puede abrir durante el combate."
-- The two %s are the game's own Options and Key Bindings menu labels, in that order.
L["KEY_BINDINGS_LOCATION"] = "Abre el menú del juego, luego %s, luego %s, y busca la sección Magic Eraser."

-- Eraser
L["COMBAT_LOCKOUT"] = "Por seguridad, no se pueden eliminar objetos durante el combate."
L["CONFIRM_ERASE"] = "¿Eliminar %s%s?"
L["BAGS_FULL"] = "¡Tus bolsas están llenas!"
L["BAGS_FULL_NUDGE"] = "Tus bolsas están casi llenas. Te quedan %d espacios."
L["BAGS_FULL_NUDGE_ONE"] = "Tus bolsas están casi llenas. Te queda 1 espacio."
L["BAGS_FULL_JUNK"] =
	"Tus bolsas están llenas, pero tienes %d espacios ocupados por basura. Haz clic derecho en el botón del minimapa para eliminar parte de ella."
L["BAGS_FULL_JUNK_ONE"] =
	"Tus bolsas están llenas, pero tienes 1 espacio ocupado por basura. Haz clic derecho en el botón del minimapa para eliminarla."
L["LOOT_ERASE_TITLE"] = "Eliminar el de menor valor"
L["LOOT_ERASE_BUTTON"] = "Eliminar %s"
L["CURSOR_TOO_FAST"] = "¡Más despacio! Estás haciendo clic más rápido de lo que el juego puede eliminar objetos."
L["ERASE_CANDIDATE_CHANGED"] =
	"Ese objeto cambió antes de poder eliminarlo, así que no se eliminó nada. Revisa tu Objeto de menor valor y vuelve a intentarlo."
L["ERASED_ITEM"] = "%s%s eliminado."
L["QUEST_ITEM_READY"] = "%s%s ya se puede eliminar de forma segura. Sobra de una misión que has completado."
L["QUEST_STARTER_UNAVAILABLE"] =
	"%s%s ya se puede eliminar de forma segura. Inicia una misión que tu raza o clase nunca podrá aceptar."

-- Auto-Vend
L["SOLD_ITEM"] = "%s%s vendido, con un valor de %s."
L["SOLD_SUMMARY"] = "%s objetos (%s espacios de bolsa) vendidos, con un valor de %s."
L["SOLD_SUMMARY_ONE_SLOT"] = "%s objetos (1 espacio de bolsa) vendidos, con un valor de %s."
L["SOLD_SUMMARY_ONE_ITEM"] = "1 objeto (1 espacio de bolsa) vendido, con un valor de %s."
L["AUTO_VEND_SHIFT_HINT"] = "Mantén presionado Mayús al abrir un vendedor para omitir la Auto-venta."
L["AUTO_VEND_COMBAT_DEFERRED"] = "La Auto-venta venderá en cuanto termine el combate."

-- Auto-Repair
L["REPAIRED_GEAR"] = "Reparaste tu equipo por %s."
L["REPAIR_TOO_EXPENSIVE"] = "Reparar tu equipo cuesta %s, más de lo que tienes, así que no se reparó."

-- Bank Retrieval
L["BANK_RETRIEVED"] = "%s objetos (%s espacios de bolsa) sacados de tu banco, con un valor de %s."
L["BANK_RETRIEVED_ONE_SLOT"] = "%s objetos (1 espacio de bolsa) sacados de tu banco, con un valor de %s."
L["BANK_RETRIEVED_ONE_ITEM"] = "1 objeto (1 espacio de bolsa) sacado de tu banco, con un valor de %s."

-- Protect List & Erase List
L["PROTECT_LIST_ADDED"] = "%s agregado a tu Lista de protegidos."
L["PROTECT_LIST_MOVED"] = "%s movido de tu Lista de eliminación a tu Lista de protegidos."
L["PROTECT_LIST_ALREADY"] = "%s ya está en tu Lista de protegidos."
L["PROTECT_LIST_REMOVED"] = "%s quitado de tu Lista de protegidos."
L["ERASE_LIST_ADDED"] = "%s agregado a tu Lista de eliminación."
L["ERASE_LIST_ALREADY"] = "%s ya está en tu Lista de eliminación."
L["ERASE_LIST_PROTECTED"] = "%s está en tu Lista de protegidos, que siempre tiene prioridad. Quítalo de ahí primero."
L["NO_HOVERED_ITEM"] = "Pasa el cursor por encima de un objeto y vuelve a presionar la tecla."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["LOWEST_VALUE_ITEM"] = "Objeto de menor valor"
L["CLUTTER_REPORT"] = "Informe de basura"
L["CLUTTER_ITEMS"] = "(%s objetos)"
L["CLUTTER_ITEMS_ONE"] = "(1 objeto)"
L["CLUTTER_SLOTS"] = "%s espacios de bolsa"
L["CLUTTER_SLOTS_ONE"] = "1 espacio de bolsa"
L["NO_VALUE"] = "Sin valor"
L["MENU_TOGGLE"] = "Alternar"
L["ACTION_ERASE"] = "Eliminar"
L["ACTION_PROTECT"] = "Proteger"
L["ACTION_CLEAR_PROTECT_LIST"] = "Vaciar Lista de protegidos"
L["MENU_OPTIONS"] = "Opciones de Magic Eraser"
L["MENU_ON"] = "Activado"
L["MENU_OFF"] = "Desactivado"
L["MENU_MORE"] = "%d más"
L["MENU_MORE_FEATURES"] = "Más funciones"
L["MENU_FEATURE_COUNT_ON"] = "%d activadas"
L["MENU_FEATURE_COUNT_OFF"] = "%d desactivadas"
L["MENU_CLICK_RIGHT"] = "Clic derecho"
L["MENU_UNPROTECT_NOTE"] = "Haz clic en un objeto para quitarlo de tu Lista de protegidos."

--------------------------------------------------------------------------------
-- Item Tooltips
--------------------------------------------------------------------------------

L["TOOLTIP_JUNK"] = "Basura"
L["TOOLTIP_PROTECTED"] = "Protegido"
L["TOOLTIP_ERASED_NEXT"] = "Siguiente en eliminarse"
L["TOOLTIP_SOLD_NOT_ERASED"] = "Se vende, no se elimina"
L["TOOLTIP_PROTECTED_CHARACTER"] = "Lista de este personaje"
L["TOOLTIP_PROTECTED_GLOBAL"] = "Lista de todos los personajes"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_ERASE"] = "Eliminar objeto de menor valor"
L["BINDING_ADD_TO_PROTECT_LIST"] = "Agregar objeto bajo el cursor a la Lista de protegidos"
L["BINDING_ADD_TO_ERASE_LIST"] = "Agregar objeto bajo el cursor a la Lista de eliminación"

--------------------------------------------------------------------------------
-- Shared Labels
--------------------------------------------------------------------------------

L["AUTO_VEND"] = "Auto-venta"
L["AUTO_VEND_DESCRIPTION"] = "Vende tu basura en cuanto abres la ventana de un vendedor, empezando por lo más barato."
L["TAB_ERASING"] = "Eliminación"
L["TAB_MERCHANT_BANK"] = "Vendedor y banco"
L["TAB_ALERTS"] = "Avisos y tintes"
L["TAB_PROTECT_LIST"] = "Lista de protegidos"
L["TAB_ERASE_LIST"] = "Lista de eliminación"
L["BAGS_CLEAN_CONGRATS"] = "¡Felicidades, tus bolsas están llenas de cosas buenas!"
L["BAGS_CLEAN_HINT"] = "Tendrás que eliminar algo manualmente si quieres liberar más espacio."
L["LOADING_ITEM"] = "Cargando ID: %d"

-- The label above the Example lines under features that print to chat.
L["SAMPLE_EXAMPLE"] = "Ejemplo"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Elimina y vende automáticamente la basura para liberar espacio en las bolsas. Elimina objetos de misiones completadas, comida, bebida y munición que ya superaste, basura de vendedor, equipo blanco y objetos grises desde el menú del minimapa, vende el resto en tu próximo vendedor y repara tu equipo automáticamente."
L["OPTIONS_ENABLE_WELCOME"] = "Habilitar mensaje de bienvenida"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"Muestra en el chat una línea de bienvenida con la versión cada vez que inicias sesión."
L["OPTIONS_ENABLE_MINIMAP"] = "Habilitar botón del minimapa"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Muestra el botón de Magic Eraser en tu minimapa. Su ícono es tu Objeto de menor valor. Haz clic derecho en él para eliminar ese objeto. Haz clic izquierdo, o deja el cursor quieto encima, para abrir un menú con todo lo demás."

-- Features
L["OPTIONS_FEATURES_HEADER"] = "Funciones"

-- Key Bindings
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Asignación de teclas"
L["OPTIONS_KEY_SET"] = "Asignar tecla"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Abre la lista de asignación de teclas del juego, donde Magic Eraser tiene su propia sección."
L["OPTIONS_KEY_BINDING_ERASE_DESCRIPTION"] =
	"Elimina tu Objeto de menor valor, igual que la fila Eliminar del menú del minimapa. No hay vista previa antes de presionar la tecla, así que asígnala donde no la presiones sin querer."
L["OPTIONS_KEY_BINDING_PROTECT_DESCRIPTION"] =
	"Protege el objeto bajo el cursor en este personaje, dondequiera que lo veas. Funciona en bolsas, banco, vendedor y ventana de botín. Si estaba en la Lista de eliminación de este personaje, sale de ella."
L["OPTIONS_KEY_BINDING_ERASE_LIST_DESCRIPTION"] =
	"Agrega el objeto bajo el cursor a la Lista de eliminación de este personaje, valga lo que valga. Tu Lista de protegidos sigue teniendo prioridad."

-- /Commands
L["OPTIONS_COMMANDS_HEADER"] = "/Comandos"
L["OPTIONS_COMMAND"] = "/eraser"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre el panel de opciones de este add-on."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

-- Help Magic Eraser Level Up
L["OPTIONS_LEVEL_UP_TITLE"] = "Ayuda a Magic Eraser a subir de nivel"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este add-on lo crearon jugadores que aman este juego y quieren que sea lo más divertido posible para todos. Nunca pediremos donaciones. La verdadera satisfacción es saber que nuestro trabajo hace el juego un poco mejor para ti. Si es así, ¡nos encantaría saberlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Aquí tienes algunas formas de ayudarnos a llegar a más jugadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Comparte tus comentarios: ¿encontraste un error o tienes una idea? Avísanos en Discord. Tus comentarios nos ayudan a mejorar el add-on, y los pull requests siempre son bienvenidos."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Cuéntaselo a un amigo: ¿conoces a alguien a quien le podría gustar este add-on? Háblale de él. El boca a boca ayuda a que más jugadores descubran grandes add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• Márcalo como favorito en CurseForge: abre el enlace de CurseForge de abajo, inicia sesión y haz clic en la estrella que hay bajo el botón "Download". Los favoritos ayudan a que más jugadores descubran el add-on.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Dale una estrella en GitHub: abre el enlace de GitHub de abajo, inicia sesión y haz clic en "Star", arriba a la derecha. Las estrellas ayudan al proyecto a acceder a más herramientas gratuitas para desarrolladores.'
L["OPTIONS_LEVEL_UP_THANKS"] = "¡Gracias por elegir Magic Eraser!"

-- Feedback & Support Links
L["OPTIONS_FEEDBACK"] = "Comentarios y soporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Enlaces de comentarios y soporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar un enlace, haz clic en su casilla y luego presiona Ctrl+A y Ctrl+C."
L["OPTIONS_VERSION"] = "Versión %s"

--------------------------------------------------------------------------------
-- Options: Erasing Panel
--------------------------------------------------------------------------------

L["TAB_ERASING_DESCRIPTION"] =
	"Cada Eliminar quita la basura más barata de tus bolsas, un montón cada vez. Elimina desde el botón del minimapa, con una tecla o desde la ventana de botín cuando tus bolsas estén llenas."
L["TAB_ERASING_RESTORE_NOTE"] =
	"Nota: ¡casi todo lo que elimines por error se puede recuperar mediante el servicio de Restauración de objetos de Blizzard!"

-- What Counts as Junk
L["OPTIONS_JUNK_HEADER"] = "Qué cuenta como basura"
L["OPTIONS_JUNK_DESCRIPTION"] =
	"Elige qué tipos de objetos se eliminan. Son reglas generales. Para ajustarlas, agrega un objeto a tu Lista de protegidos para conservarlo siempre, o a tu Lista de eliminación para eliminarlo siempre."
L["OPTIONS_KIND_QUEST"] = "Objetos de misión completada"
L["OPTIONS_KIND_QUEST_DESCRIPTION"] = "Objetos que sobran cuando has entregado la última misión que los necesita."
L["OPTIONS_KIND_STARTER"] = "Iniciadores de misión sin salida"
L["OPTIONS_KIND_STARTER_DESCRIPTION"] = "Objetos que inician una misión que tu raza o clase nunca puede aceptar."
L["OPTIONS_KIND_FOOD"] = "Comida y bebida superadas"
L["OPTIONS_KIND_FOOD_DESCRIPTION"] =
	"Comida y bebida en cuanto superas por diez niveles el nivel que requieren. El pan y el agua iniciales se van al nivel 5. La mejor comida y bebida que venden los vendedores o conjuran los magos siempre se conservan."
L["OPTIONS_KIND_AMMO"] = "Flechas y balas superadas"
L["OPTIONS_KIND_AMMO_DESCRIPTION"] =
	"Flechas y balas en cuanto puedes usar un tipo mejor a la venta en los vendedores. La mejor munición de vendedor para tu nivel nunca se elimina."
L["OPTIONS_KIND_WHITE"] = "Armas y armaduras blancas"
L["OPTIONS_KIND_WHITE_DESCRIPTION"] =
	"Armas y armaduras blancas que un vendedor compre. Se conservan las herramientas de profesión, las camisas, la ropa formal y los objetos blancos que aún necesita una misión."
L["OPTIONS_KIND_CRAFTED"] = "Armas y armaduras fabricadas"
L["OPTIONS_KIND_CRAFTED_DESCRIPTION"] =
	"Armas y armaduras blancas fabricadas por un jugador, como el equipo que hiciste para un personaje alternativo. La opción Armas y armaduras blancas las deja fuera, así que solo esta casilla decide qué pasa con ellas."
L["OPTIONS_KIND_GRAY"] = "Basura gris"
L["OPTIONS_KIND_GRAY_DESCRIPTION"] = "Cualquier objeto gris que un vendedor compre."
L["OPTIONS_KIND_MEAT_FISH"] = "Carne y pescado superados"
L["OPTIONS_KIND_MEAT_FISH_DESCRIPTION"] =
	"Carne y pescado que usa alguna receta de cocina, incluido el pescado crudo comestible, cuando los superas por diez niveles. El pescado comestible que ninguna receta usa cuenta como Comida y bebida superadas."
L["OPTIONS_KIND_KNOWN_RECIPE"] = "Recetas ligadas ya conocidas"
L["OPTIONS_KIND_KNOWN_RECIPE_DESCRIPTION"] =
	"Recetas, patrones, diseños y libros de clase ligados que ya conoces. Los que no están ligados se conservan para tus personajes alternativos, igual que los que todavía puedes comerciar o devolver con reembolso."
L["OPTIONS_KIND_KNOWN_COLLECTIBLE"] = "Coleccionables ligados ya conocidos"
L["OPTIONS_KIND_KNOWN_COLLECTIBLE_DESCRIPTION"] =
	"Juguetes, monturas y mascotas ligados que ya aprendiste. Se conserva una mascota que puedas aprender otra vez, igual que todo lo que todavía puedes comerciar o devolver con reembolso."
L["OPTIONS_KIND_HOLIDAY_TOY"] = "Juguetes festivos"
L["OPTIONS_KIND_HOLIDAY_TOY_DESCRIPTION"] =
	"Objetos festivos puramente decorativos, como fuegos artificiales, muérdago y varitas de disfraz, cuando termina su festividad. Los que caducan solos son basura de inmediato. Se conservan la ropa, las mascotas, las bolas de nieve, la comida, la bebida y todo lo que ayuda en combate. La recuperación del banco también saca estos juguetes de tu banco."
L["OPTIONS_KIND_UNCHECKED_DESCRIPTION"] = "Sin marcar, no es basura. Nunca se elimina, se vende ni se saca del banco."
L["OPTIONS_KINDS_NONE_CHECKED"] =
	"No hay ningún tipo marcado, así que solo se elimina o se vende lo que hay en tu Lista de eliminación."

-- Maximum Value to Erase
L["OPTIONS_VALUE_CAP_HEADER"] = "Valor máximo a eliminar"
L["OPTIONS_VALUE_CAP_DESCRIPTION"] =
	"Nunca elimina un objeto o montón que valga más que el límite que definas abajo."
L["OPTIONS_ENABLE_VALUE_CAP"] = "Habilitar valor máximo a eliminar"
L["OPTIONS_ENABLE_VALUE_CAP_DESCRIPTION"] =
	"Activa o desactiva el límite de valor. La Auto-venta sigue vendiendo lo que este límite retiene, y tu Lista de eliminación no está sujeta a él."
L["OPTIONS_VALUE_CAP_LIMIT_DESCRIPTION"] =
	"Los montones que valgan más que esto, contando el valor de venta del montón entero, nunca se eliminan."

-- Skip Typing DELETE
-- %s in the next four is the word the game's own delete prompt asks for, filled from DELETE_ITEM_CONFIRM_STRING.
L["OPTIONS_MANUAL_DELETE_HEADER"] = "Omitir escribir %s"
-- The first %s is that word, the second the game's name for Rare quality.
L["OPTIONS_MANUAL_DELETE_PROMPT_DESCRIPTION"] =
	'Por defecto, el juego te obliga a escribir "%s" al eliminar un objeto %s o superior. Esto convierte esa confirmación en un simple Sí o No.'
L["OPTIONS_ENABLE_MANUAL_DELETE_AUTOFILL"] = "Habilitar omitir escribir %s"
L["OPTIONS_ENABLE_MANUAL_DELETE_AUTOFILL_DESCRIPTION"] =
	"Activa o desactiva Omitir escribir %s. El juego sigue preguntando Sí o No; solo desaparece la escritura."
L["OPTIONS_MANUAL_DELETE_SCOPE_DESCRIPTION"] =
	"Objetos sin valor de venta simplifica solo los objetos que ningún vendedor compra. Todos los objetos simplifica todas las confirmaciones con escritura."
L["OPTIONS_MANUAL_DELETE_ALL"] = "Todos los objetos"
L["OPTIONS_MANUAL_DELETE_NO_VALUE"] = "Objetos sin valor de venta"

-- Erase Confirmation
L["OPTIONS_ERASE_CONFIRM_HEADER"] = "Confirmación de eliminación"
L["OPTIONS_ERASE_CONFIRM_DESCRIPTION"] = "Pregunta Sí o No antes de eliminar cualquier cosa."
L["OPTIONS_ENABLE_ERASE_CONFIRM"] = "Habilitar confirmación de eliminación"
L["OPTIONS_ENABLE_ERASE_CONFIRM_DESCRIPTION"] =
	"Muestra un Sí o No antes de cada eliminación, desde el botón del minimapa, la asignación de tecla o la ventana de botín, incluidos los objetos de tu Lista de eliminación."

--------------------------------------------------------------------------------
-- Options: Merchant & Bank Panel
--------------------------------------------------------------------------------

L["TAB_MERCHANT_BANK_DESCRIPTION"] =
	"Vende tu basura en cuanto abres la ventana de un vendedor, repara allí tu equipo si quieres y trae a tus bolsas la basura de tu banco para que se vaya con ella. No se toca nada de tu Lista de protegidos."

-- Auto-Vend
L["OPTIONS_AUTO_VEND_DESCRIPTION"] =
	"Vende tu basura en cuanto abres la ventana de un vendedor, empezando por lo más barato. Mantén presionado Mayús al abrir el vendedor para omitir la venta."
L["OPTIONS_ENABLE_AUTO_VEND"] = "Habilitar Auto-venta"
L["OPTIONS_ENABLE_AUTO_VEND_DESCRIPTION"] =
	"Activa o desactiva la venta a los vendedores. Los objetos de tu Lista de protegidos nunca se venden."
L["OPTIONS_AUTO_VEND_SUMMARY"] = "Resumen en el chat"
L["OPTIONS_AUTO_VEND_LINE_ITEM"] = "Cada venta en el chat"
L["OPTIONS_AUTO_VEND_REPORT_OFF"] = "Sin informe en el chat"
L["OPTIONS_AUTO_VEND_REPORT_TITLE"] = "Informe en el chat"
L["OPTIONS_AUTO_VEND_BUYBACK_SAFE"] = "Venta segura para recompra"
L["OPTIONS_AUTO_VEND_BUYBACK_SAFE_DESCRIPTION"] =
	"Detiene cada visita al vendedor en 12 ventas, para que todo lo que vendió la Auto-venta se pueda recomprar. El resto se vende con tu próximo vendedor."
L["OPTIONS_AUTO_VEND_MESSAGE_MODE_DESCRIPTION"] =
	"Lo que la Auto-venta muestra en el chat. Resumen en el chat muestra un total por visita. Cada venta en el chat muestra el total y luego cada venta. Sin informe en el chat no muestra nada."

-- Bank Retrieval
L["OPTIONS_BANK_HEADER"] = "Recuperación del banco"
L["OPTIONS_BANK_RETRIEVAL_DESCRIPTION"] =
	"Saca la basura de tu banco al abrirlo, para que pueda venderse o eliminarse con el resto. Solo toma objetos de tu propio banco, nunca de un banco de hermandad ni de un banco de cuenta."
L["OPTIONS_ENABLE_BANK_RETRIEVAL"] = "Habilitar recuperación del banco"
L["OPTIONS_ENABLE_BANK_RETRIEVAL_DESCRIPTION"] =
	"Activa o desactiva la Recuperación del banco. Nunca saca más de lo que cabe en tus espacios de bolsa libres."
L["OPTIONS_BANK_CUSHION_NOTE"] =
	"Deja %d espacios de bolsa libres, porque los Avisos de espacio en bolsas están activados."
L["OPTIONS_BANK_CUSHION_NOTE_ONE"] =
	"Deja 1 espacio de bolsa libre, porque los Avisos de espacio en bolsas están activados."

-- Auto-Repair
L["OPTIONS_AUTO_REPAIR_HEADER"] = "Auto-reparación"
L["OPTIONS_AUTO_REPAIR_DESCRIPTION"] =
	"Repara tu equipo con tu propio oro cuando hablas con un vendedor que puede hacerlo. Si no te alcanza para toda la cuenta, no toca tu equipo y te avisa en el chat. Mantén presionado Mayús al abrir el vendedor para omitir la reparación."
L["OPTIONS_ENABLE_AUTO_REPAIR"] = "Habilitar Auto-reparación"
L["OPTIONS_ENABLE_AUTO_REPAIR_DESCRIPTION"] =
	"Activa o desactiva la Auto-reparación. Cada reparación indica en el chat cuánto costó."

--------------------------------------------------------------------------------
-- Options: Alerts & Tints Panel
--------------------------------------------------------------------------------

L["TAB_ALERTS_DESCRIPTION"] = "Lo que Magic Eraser te dice por iniciativa propia, en el chat y en tus bolsas."

-- Junk Item Tint
L["OPTIONS_TINT_HEADER"] = "Tinte de objetos basura"
L["OPTIONS_TINT_DESCRIPTION"] =
	"Tiñe la basura que Magic Eraser eliminaría, para que la veas de un vistazo en tus bolsas y en el banco."
L["OPTIONS_ENABLE_TINT"] = "Habilitar tinte de objetos basura"
L["OPTIONS_ENABLE_TINT_DESCRIPTION"] =
	"Activa o desactiva el tinte. Funciona con las bolsas predeterminadas, Baganator, Bagnon, AdiBags, ArkInventory, BetterBags y ElvUI."
L["OPTIONS_TINT_COLOR"] = "Color del tinte"
L["OPTIONS_TINT_COLOR_DESCRIPTION"] =
	"El color y la opacidad del tinte. Con menos opacidad, el ícono del objeto se ve mejor."
L["TINT_BAGANATOR_WIDGET_LABEL"] = "Tinte de objetos basura (Magic Eraser)"

-- Quest Item Alerts
L["OPTIONS_QUEST_ALERTS_HEADER"] = "Avisos de objetos de misión"
L["OPTIONS_QUEST_ALERTS_DESCRIPTION"] =
	"Te avisa en cuanto un Objeto de misión completada o un Iniciador de misión sin salida de tus bolsas se puede eliminar sin riesgo."
L["OPTIONS_ENABLE_QUEST_ALERTS"] = "Habilitar avisos de objetos de misión"
L["OPTIONS_ENABLE_QUEST_ALERTS_DESCRIPTION"] =
	"Activa o desactiva los avisos en el chat. Los Objetos de misión completada y los Iniciadores de misión sin salida se eliminan igualmente."

-- Bag-Space Warnings
L["OPTIONS_BAGS_FULL_HEADER"] = "Avisos de espacio en bolsas"
L["OPTIONS_BAGS_FULL_DESCRIPTION"] =
	"Te avisa a medida que se llenan tus últimos espacios de bolsa libres. No dice nada mientras haya abierta una ventana de vendedor, buzón o banco."
L["OPTIONS_ENABLE_BAGS_FULL_WARNINGS"] = "Habilitar avisos de espacio en bolsas"
L["OPTIONS_ENABLE_BAGS_FULL_WARNINGS_DESCRIPTION"] = "Activa o desactiva la cuenta regresiva en el chat."
L["OPTIONS_BAGS_FULL_THRESHOLD"] = "Umbral de espacios libres"
L["OPTIONS_BAGS_FULL_THRESHOLD_DESCRIPTION"] =
	"Cuántos espacios libres inician la cuenta regresiva. Mientras los avisos están activados, la Recuperación del banco también deja libres esos espacios."

-- Junk Item Tooltips
L["OPTIONS_TOOLTIPS_HEADER"] = "Descripciones de objetos basura"
L["OPTIONS_TOOLTIPS_DESCRIPTION"] =
	"Agrega una línea a la descripción de cada objeto de tus bolsas que dice por qué Magic Eraser lo eliminaría, o qué Lista de protegidos lo mantiene a salvo."
L["OPTIONS_ENABLE_TOOLTIPS"] = "Habilitar descripciones de objetos basura"
L["OPTIONS_ENABLE_TOOLTIPS_DESCRIPTION"] =
	"Activa o desactiva las líneas de Magic Eraser en las descripciones de objetos."

--------------------------------------------------------------------------------
-- Options: Item Lists
--------------------------------------------------------------------------------

-- Shared by every player-managed item list panel; never names the list itself.
L["OPTIONS_LIST_GLOBAL"] = "Todos los personajes"
L["OPTIONS_LIST_ADD_FROM_BAGS"] = "Agregar desde las bolsas"
L["OPTIONS_LIST_ADD_FROM_BAGS_DESCRIPTION"] =
	"Elige cualquier cosa que lleves. Las bolsas se cierran al abrir el panel de opciones, así que esto sustituye a arrastrar un objeto hasta aquí."
L["OPTIONS_LIST_ADD_ID"] = "Agregar por ID de objeto"
L["OPTIONS_LIST_ADD_ID_DESCRIPTION"] =
	"Escribe un ID de objeto y presiona Enter. También puedes hacer Mayús + clic izquierdo en un enlace de objeto del chat para insertarlo aquí."
L["OPTIONS_LIST_ADD_ID_INVALID"] =
	"Escribe un ID de objeto, o haz Mayús + clic izquierdo en un enlace de objeto del chat."
L["OPTIONS_LIST_REMOVE"] = "Quitar"
L["OPTIONS_LIST_EMPTY"] = "Esta lista está vacía."
L["OPTIONS_LIST_CLEAR"] = "Vaciar lista"
L["OPTIONS_LIST_CLEAR_DESCRIPTION"] =
	"Quita todos los objetos de esta lista. Un personaje con la lista vacía desaparece de la lista de la izquierda, a menos que sea el que estás jugando."
L["OPTIONS_LIST_CLEAR_CONFIRM"] = "¿Quitar todos los objetos de esta lista? No se puede deshacer."

--------------------------------------------------------------------------------
-- Options: Protect List
--------------------------------------------------------------------------------

L["OPTIONS_PROTECT_DESCRIPTION"] =
	"Los objetos de una Lista de protegidos nunca se eliminan ni se venden. La lista de Todos los personajes protege un objeto en todas partes, y la lista propia de un personaje lo protege solo en ese personaje."
L["OPTIONS_PROTECT_PROMOTE_DESCRIPTION"] =
	"Mueve este objeto a la lista de Todos los personajes, para que esté protegido en todas partes."

--------------------------------------------------------------------------------
-- Options: Erase List
--------------------------------------------------------------------------------

L["OPTIONS_ERASE_DESCRIPTION"] =
	"Los objetos de una Lista de eliminación siempre son basura, valgan lo que valgan. Se eliminan y se venden como cualquier otra basura. Tu Lista de protegidos sigue teniendo prioridad, y una fila que esta anula indica Protegido."
L["OPTIONS_ERASE_PROMOTE_DESCRIPTION"] =
	"Mueve este objeto a la lista de Todos los personajes, para que se elimine en todos los personajes, incluidos aquellos en los que nunca se agregó."
L["OPTIONS_LIST_PROTECTED_TAG"] = "Protegido"
L["OPTIONS_ERASE_RESTORE"] = "Restaurar valores predeterminados"
L["OPTIONS_ERASE_RESTORE_DESCRIPTION"] =
	"Devuelve la Lista de eliminación de este personaje a los objetos con los que Magic Eraser la empieza."
L["OPTIONS_ERASE_RESTORE_CONFIRM"] =
	"¿Vaciar la Lista de eliminación de este personaje y dejar solo los objetos con los que Magic Eraser la empieza? Se quitará todo lo que hayas agregado tú."
L["OPTIONS_ERASE_RESTORE_GLOBAL_DESCRIPTION"] =
	"Vacía la Lista de eliminación de Todos los personajes, que Magic Eraser empieza vacía. La lista propia de cada personaje no se toca."
L["OPTIONS_ERASE_RESTORE_GLOBAL_CONFIRM"] =
	"¿Vaciar la Lista de eliminación de Todos los personajes? Se quitará todo lo que contiene, y la lista propia de cada personaje no se toca."
