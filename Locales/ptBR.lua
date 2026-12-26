local L = LibStub("AceLocale-3.0"):NewLocale("MagicEraser", "ptBR")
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
	"Versão %s. As configurações (incluindo a opção de desativar esta mensagem) ficam em Opções > AddOns > Magic Eraser. Está gostando deste add-on? Conte a um amigo, favorite-o no CurseForge ou dê uma estrela no GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Por segurança, o painel de opções não pode ser aberto durante o combate."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "Por segurança, a lista de teclas de atalho não pode ser aberta durante o combate."
-- The two %s are the game's own Options and Key Bindings menu labels, in that order.
L["KEY_BINDINGS_LOCATION"] = "Abra o menu do jogo, depois %s, depois %s, e procure a seção Magic Eraser."

-- Eraser
L["COMBAT_LOCKOUT"] = "Por segurança, os itens não podem ser excluídos durante o combate."
L["CONFIRM_ERASE"] = "Excluir %s%s?"
L["BAGS_FULL"] = "Suas bolsas estão cheias!"
L["BAGS_FULL_NUDGE"] = "Suas bolsas estão quase cheias. Você tem %d espaços restantes."
L["BAGS_FULL_NUDGE_ONE"] = "Suas bolsas estão quase cheias. Você tem 1 espaço restante."
L["BAGS_FULL_JUNK"] =
	"Suas bolsas estão cheias, mas você tem %d espaços ocupados por lixo. Clique com o botão direito no botão do minimapa para excluir uma parte."
L["BAGS_FULL_JUNK_ONE"] =
	"Suas bolsas estão cheias, mas você tem 1 espaço ocupado por lixo. Clique com o botão direito no botão do minimapa para excluí-lo."
L["LOOT_ERASE_TITLE"] = "Excluir o de menor valor"
L["LOOT_ERASE_BUTTON"] = "Excluir %s"
L["CURSOR_TOO_FAST"] = "Devagar! Você está clicando mais rápido do que o jogo consegue excluir itens."
L["ERASE_CANDIDATE_CHANGED"] =
	"Esse item mudou antes de poder ser excluído, então nada foi excluído. Confira o seu Item de menor valor e tente de novo."
L["ERASED_ITEM"] = "%s%s excluído."
L["QUEST_ITEM_READY"] = "%s%s agora pode ser excluído com segurança. É sobra de uma missão que você concluiu."
L["QUEST_STARTER_UNAVAILABLE"] =
	"%s%s agora pode ser excluído com segurança. Ele inicia uma missão que sua raça ou classe nunca poderá aceitar."

-- Auto-Vend
L["SOLD_ITEM"] = "%s%s vendido, no valor de %s."
L["SOLD_SUMMARY"] = "%s itens vendidos (%s espaços de bolsa), no valor de %s."
L["SOLD_SUMMARY_ONE_SLOT"] = "%s itens vendidos (1 espaço de bolsa), no valor de %s."
L["SOLD_SUMMARY_ONE_ITEM"] = "1 item vendido (1 espaço de bolsa), no valor de %s."
L["AUTO_VEND_SHIFT_HINT"] = "Segure Shift ao abrir um comerciante para pular a Venda automática."
L["AUTO_VEND_COMBAT_DEFERRED"] = "A Venda automática vai vender assim que o combate terminar."

-- Auto-Repair
L["REPAIRED_GEAR"] = "Seu equipamento foi reparado por %s."
L["REPAIR_TOO_EXPENSIVE"] = "O reparo custa %s, mais do que você tem, então seu equipamento não foi reparado."

-- Bank Retrieval
L["BANK_RETRIEVED"] = "%s itens (%s espaços de bolsa) retirados do seu banco, no valor de %s."
L["BANK_RETRIEVED_ONE_SLOT"] = "%s itens (1 espaço de bolsa) retirados do seu banco, no valor de %s."
L["BANK_RETRIEVED_ONE_ITEM"] = "1 item (1 espaço de bolsa) retirado do seu banco, no valor de %s."

-- Protect List & Erase List
L["PROTECT_LIST_ADDED"] = "%s adicionado à sua Lista de proteção."
L["PROTECT_LIST_MOVED"] = "%s movido da sua Lista de exclusão para a sua Lista de proteção."
L["PROTECT_LIST_ALREADY"] = "%s já está na sua Lista de proteção."
L["PROTECT_LIST_REMOVED"] = "%s removido da sua Lista de proteção."
L["ERASE_LIST_ADDED"] = "%s adicionado à sua Lista de exclusão."
L["ERASE_LIST_ALREADY"] = "%s já está na sua Lista de exclusão."
L["ERASE_LIST_PROTECTED"] = "%s está na sua Lista de proteção, que sempre tem prioridade. Remova-o de lá primeiro."
L["NO_HOVERED_ITEM"] = "Passe o mouse sobre um item e pressione a tecla de novo."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["LOWEST_VALUE_ITEM"] = "Item de menor valor"
L["CLUTTER_REPORT"] = "Relatório de lixo"
L["CLUTTER_ITEMS"] = "(%s itens)"
L["CLUTTER_ITEMS_ONE"] = "(1 item)"
L["CLUTTER_SLOTS"] = "%s espaços de bolsa"
L["CLUTTER_SLOTS_ONE"] = "1 espaço de bolsa"
L["NO_VALUE"] = "Sem valor"
L["MENU_TOGGLE"] = "Alternar"
L["ACTION_ERASE"] = "Excluir"
L["ACTION_PROTECT"] = "Proteger"
L["ACTION_CLEAR_PROTECT_LIST"] = "Limpar Lista de proteção"
L["MENU_OPTIONS"] = "Opções do Magic Eraser"
L["MENU_ON"] = "Ligado"
L["MENU_OFF"] = "Desligado"
L["MENU_MORE"] = "Mais %d"
L["MENU_MORE_FEATURES"] = "Mais recursos"
L["MENU_FEATURE_COUNT_ON"] = "%d ligados"
L["MENU_FEATURE_COUNT_OFF"] = "%d desligados"
L["MENU_CLICK_RIGHT"] = "Clique direito"
L["MENU_UNPROTECT_NOTE"] = "Clique em um item para removê-lo da sua Lista de proteção."

--------------------------------------------------------------------------------
-- Item Tooltips
--------------------------------------------------------------------------------

L["TOOLTIP_JUNK"] = "Lixo"
L["TOOLTIP_PROTECTED"] = "Protegido"
L["TOOLTIP_ERASED_NEXT"] = "Próximo a ser excluído"
L["TOOLTIP_SOLD_NOT_ERASED"] = "Vendido, não excluído"
L["TOOLTIP_PROTECTED_CHARACTER"] = "Lista deste personagem"
L["TOOLTIP_PROTECTED_GLOBAL"] = "Lista de todos os personagens"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_ERASE"] = "Excluir item de menor valor"
L["BINDING_ADD_TO_PROTECT_LIST"] = "Adicionar item sob o mouse à Lista de proteção"
L["BINDING_ADD_TO_ERASE_LIST"] = "Adicionar item sob o mouse à Lista de exclusão"

--------------------------------------------------------------------------------
-- Shared Labels
--------------------------------------------------------------------------------

L["AUTO_VEND"] = "Venda automática"
L["AUTO_VEND_DESCRIPTION"] =
	"Vende seu lixo assim que você abre a janela de um comerciante, do mais barato para o mais caro."
L["TAB_ERASING"] = "Exclusão"
L["TAB_MERCHANT_BANK"] = "Comerciante e banco"
L["TAB_ALERTS"] = "Alertas e tingimento"
L["TAB_PROTECT_LIST"] = "Lista de proteção"
L["TAB_ERASE_LIST"] = "Lista de exclusão"
L["BAGS_CLEAN_CONGRATS"] = "Parabéns, suas bolsas estão cheias de coisas boas!"
L["BAGS_CLEAN_HINT"] = "Você precisará excluir algo manualmente para liberar mais espaço."
L["LOADING_ITEM"] = "Carregando ID: %d"

-- The label above the Example lines under features that print to chat.
L["SAMPLE_EXAMPLE"] = "Exemplo"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Exclua e venda o lixo automaticamente para liberar espaço nas bolsas. Exclua itens de missões concluídas, comida, bebida e munição que você já superou, lixo de comerciante, equipamento branco e itens cinza pelo menu do minimapa, venda o resto no próximo comerciante e repare seu equipamento automaticamente."
L["OPTIONS_ENABLE_WELCOME"] = "Ativar mensagem de boas-vindas"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"Mostra no chat uma mensagem de boas-vindas de uma linha, com a versão, sempre que você entra no jogo."
L["OPTIONS_ENABLE_MINIMAP"] = "Ativar botão do minimapa"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Mostra o botão do Magic Eraser no seu minimapa. O ícone dele é o seu Item de menor valor. Clique com o botão direito para excluir esse item. Clique com o botão esquerdo, ou deixe o cursor parado sobre ele, para abrir um menu com todo o resto."

-- Features
L["OPTIONS_FEATURES_HEADER"] = "Recursos"

-- Key Bindings
L["OPTIONS_KEY_BINDINGS_HEADER"] = "Teclas de atalho"
L["OPTIONS_KEY_SET"] = "Definir tecla"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Abre a lista de teclas de atalho do jogo, onde o Magic Eraser tem sua própria seção."
L["OPTIONS_KEY_BINDING_ERASE_DESCRIPTION"] =
	"Exclui o seu Item de menor valor, igual à linha Excluir no menu do minimapa. Não há prévia antes de apertar a tecla, então escolha uma tecla que você não vá apertar sem querer."
L["OPTIONS_KEY_BINDING_PROTECT_DESCRIPTION"] =
	"Protege o item sob o mouse neste personagem, onde quer que você o veja. Funciona em bolsas, banco, comerciante e janela de saque. Se ele estava na Lista de exclusão deste personagem, sai dela."
L["OPTIONS_KEY_BINDING_ERASE_LIST_DESCRIPTION"] =
	"Adiciona o item sob o mouse à Lista de exclusão deste personagem, seja qual for o valor. Sua Lista de proteção continua tendo prioridade."

-- /Commands
L["OPTIONS_COMMANDS_HEADER"] = "/Comandos"
L["OPTIONS_COMMAND"] = "/eraser"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre o painel de opções deste add-on."

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

-- Help Magic Eraser Level Up
L["OPTIONS_LEVEL_UP_TITLE"] = "Ajude o Magic Eraser a subir de nível"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este add-on foi criado por jogadores que amam este jogo e querem deixá-lo o mais divertido possível para todos. Nunca vamos pedir doações. A verdadeira satisfação vem de saber que nosso trabalho deixa o jogo um pouco melhor para você. Se for o caso, adoraríamos saber!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Aqui estão algumas formas de nos ajudar a alcançar mais jogadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Compartilhe sua opinião: encontrou um bug ou tem uma ideia? Conte para a gente no Discord. Seus comentários nos ajudam a melhorar o add-on, e pull requests são sempre bem-vindos."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Conte a um amigo: conhece alguém que pode gostar deste add-on? Fale dele para essa pessoa. O boca a boca ajuda mais jogadores a descobrir ótimos add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• Favorite no CurseForge: abra o link do CurseForge abaixo, entre na sua conta e clique na estrela sob o botão "Download". Os favoritos ajudam mais jogadores a descobrir o add-on.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Dê uma estrela no GitHub: abra o link do GitHub abaixo, entre na sua conta e clique em "Star" no canto superior direito. As estrelas ajudam o projeto a se qualificar para mais ferramentas de desenvolvimento gratuitas.'
L["OPTIONS_LEVEL_UP_THANKS"] = "Obrigado por escolher o Magic Eraser!"

-- Feedback & Support Links
L["OPTIONS_FEEDBACK"] = "Comentários e suporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links de comentários e suporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar um link, clique na caixa dele e depois pressione Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versão %s"

--------------------------------------------------------------------------------
-- Options: Erasing Panel
--------------------------------------------------------------------------------

L["TAB_ERASING_DESCRIPTION"] =
	"Cada Excluir remove o lixo mais barato das suas bolsas, uma pilha por vez. Exclua pelo botão do minimapa, com uma tecla ou pela janela de saque quando suas bolsas estiverem cheias."
L["TAB_ERASING_RESTORE_NOTE"] =
	"Bom saber: quase tudo que for excluído por engano ainda pode ser recuperado pelo serviço de Restauração de Itens da Blizzard!"

-- What Counts as Junk
L["OPTIONS_JUNK_HEADER"] = "O que conta como lixo"
L["OPTIONS_JUNK_DESCRIPTION"] =
	"Escolha quais tipos de item são excluídos. São regras gerais. Para ajustá-las, adicione um item à sua Lista de proteção para sempre mantê-lo, ou à sua Lista de exclusão para sempre excluí-lo."
L["OPTIONS_KIND_QUEST"] = "Itens de missões concluídas"
L["OPTIONS_KIND_QUEST_DESCRIPTION"] = "Itens que sobram depois que você entrega a última missão que precisa deles."
L["OPTIONS_KIND_STARTER"] = "Iniciadores de missão bloqueados"
L["OPTIONS_KIND_STARTER_DESCRIPTION"] = "Itens que iniciam uma missão que sua raça ou classe nunca pode aceitar."
L["OPTIONS_KIND_FOOD"] = "Comida e bebida superadas"
L["OPTIONS_KIND_FOOD_DESCRIPTION"] =
	"Comida e bebida quando você está dez níveis acima do nível que elas exigem. O pão e a água iniciais saem no nível 5. A melhor comida e bebida vendidas por comerciantes ou conjuradas por magos são sempre mantidas."
L["OPTIONS_KIND_AMMO"] = "Flechas e balas superadas"
L["OPTIONS_KIND_AMMO_DESCRIPTION"] =
	"Flechas e balas assim que você puder usar um tipo melhor vendido por comerciantes. A melhor munição de comerciante para o seu nível nunca é excluída."
L["OPTIONS_KIND_WHITE"] = "Armas e armaduras brancas"
L["OPTIONS_KIND_WHITE_DESCRIPTION"] =
	"Armas e armaduras brancas que um comerciante compra. Ferramentas de profissão, camisas, trajes formais e itens brancos de que uma missão ainda precisa são mantidos."
L["OPTIONS_KIND_CRAFTED"] = "Armas e armaduras fabricadas"
L["OPTIONS_KIND_CRAFTED_DESCRIPTION"] =
	"Armas e armaduras brancas fabricadas por um jogador, como o equipamento que você fez para um personagem alternativo. A opção Armas e armaduras brancas as deixa de fora, então só esta caixa decide o que acontece com elas."
L["OPTIONS_KIND_GRAY"] = "Lixo cinza"
L["OPTIONS_KIND_GRAY_DESCRIPTION"] = "Qualquer item cinza que um comerciante compre."
L["OPTIONS_KIND_MEAT_FISH"] = "Carne e peixe superados"
L["OPTIONS_KIND_MEAT_FISH_DESCRIPTION"] =
	"Carne e peixe usados em alguma receita de culinária, incluindo peixe cru comestível, quando você está dez níveis acima deles. Peixe comestível que nenhuma receita usa conta como Comida e bebida superadas."
L["OPTIONS_KIND_KNOWN_RECIPE"] = "Receitas vinculadas já conhecidas"
L["OPTIONS_KIND_KNOWN_RECIPE_DESCRIPTION"] =
	"Receitas, moldes, projetos e livros de classe vinculados que você já conhece. Os que não estão vinculados são mantidos para seus personagens alternativos, assim como os que você ainda pode negociar ou devolver com reembolso."
L["OPTIONS_KIND_KNOWN_COLLECTIBLE"] = "Colecionáveis vinculados já conhecidos"
L["OPTIONS_KIND_KNOWN_COLLECTIBLE_DESCRIPTION"] =
	"Brinquedos, montarias e mascotes vinculados que você já aprendeu. Um mascote que você pode aprender de novo é mantido, assim como tudo o que você ainda pode negociar ou devolver com reembolso."
L["OPTIONS_KIND_HOLIDAY_TOY"] = "Brinquedos festivos"
L["OPTIONS_KIND_HOLIDAY_TOY_DESCRIPTION"] =
	"Itens festivos puramente decorativos, como fogos de artifício, visco e varinhas de fantasia, quando o festival deles termina. Os que expiram sozinhos são lixo na hora. Roupas, mascotes, bolas de neve, comida, bebida e tudo o que ajuda em combate são mantidos. A retirada do banco também tira esses brinquedos do seu banco."
L["OPTIONS_KIND_UNCHECKED_DESCRIPTION"] = "Desmarcado, não é lixo. Nunca é excluído, vendido nem retirado do banco."
L["OPTIONS_KINDS_NONE_CHECKED"] =
	"Nenhum tipo está marcado, então só os itens da sua Lista de exclusão são excluídos ou vendidos."

-- Maximum Value to Erase
L["OPTIONS_VALUE_CAP_HEADER"] = "Valor máximo para excluir"
L["OPTIONS_VALUE_CAP_DESCRIPTION"] = "Nunca exclui um item ou pilha que valha mais que o limite definido abaixo."
L["OPTIONS_ENABLE_VALUE_CAP"] = "Ativar valor máximo para excluir"
L["OPTIONS_ENABLE_VALUE_CAP_DESCRIPTION"] =
	"Liga ou desliga o limite de valor. A Venda automática ainda vende tudo o que ele poupa, e sua Lista de exclusão não é limitada por ele."
L["OPTIONS_VALUE_CAP_LIMIT_DESCRIPTION"] =
	"Pilhas que valem mais que isto, contando o valor de venda da pilha inteira, nunca são excluídas."

-- Skip Typing DELETE
-- %s in the next four is the word the game's own delete prompt asks for, filled from DELETE_ITEM_CONFIRM_STRING.
L["OPTIONS_MANUAL_DELETE_HEADER"] = "Sem digitar %s"
-- The first %s is that word, the second the game's name for Rare quality.
L["OPTIONS_MANUAL_DELETE_PROMPT_DESCRIPTION"] =
	'Por padrão, o jogo faz você digitar "%s" ao excluir um item %s ou melhor. Isto transforma esse aviso em um simples Sim ou Não.'
L["OPTIONS_ENABLE_MANUAL_DELETE_AUTOFILL"] = "Ativar Sem digitar %s"
L["OPTIONS_ENABLE_MANUAL_DELETE_AUTOFILL_DESCRIPTION"] =
	"Liga ou desliga Sem digitar %s. O jogo ainda pergunta Sim ou Não; só a digitação some."
L["OPTIONS_MANUAL_DELETE_SCOPE_DESCRIPTION"] =
	"Itens sem valor de venda simplifica só os itens que nenhum comerciante compra. Todos os itens simplifica todo aviso que pede digitação."
L["OPTIONS_MANUAL_DELETE_ALL"] = "Todos os itens"
L["OPTIONS_MANUAL_DELETE_NO_VALUE"] = "Itens sem valor de venda"

-- Erase Confirmation
L["OPTIONS_ERASE_CONFIRM_HEADER"] = "Confirmação de exclusão"
L["OPTIONS_ERASE_CONFIRM_DESCRIPTION"] = "Pergunta Sim ou Não antes de excluir qualquer coisa."
L["OPTIONS_ENABLE_ERASE_CONFIRM"] = "Ativar confirmação de exclusão"
L["OPTIONS_ENABLE_ERASE_CONFIRM_DESCRIPTION"] =
	"Mostra um Sim ou Não antes de cada exclusão, pelo botão do minimapa, pela tecla de atalho ou pela janela de saque, incluindo itens da sua Lista de exclusão."

--------------------------------------------------------------------------------
-- Options: Merchant & Bank Panel
--------------------------------------------------------------------------------

L["TAB_MERCHANT_BANK_DESCRIPTION"] =
	"Vende seu lixo assim que você abre a janela de um comerciante, repara seu equipamento ali se você quiser e traz o lixo do seu banco de volta para as bolsas para ir junto. Nada na sua Lista de proteção é tocado."

-- Auto-Vend
L["OPTIONS_AUTO_VEND_DESCRIPTION"] =
	"Vende seu lixo assim que você abre a janela de um comerciante, do mais barato para o mais caro. Segure Shift ao abrir o comerciante para pular a venda."
L["OPTIONS_ENABLE_AUTO_VEND"] = "Ativar Venda automática"
L["OPTIONS_ENABLE_AUTO_VEND_DESCRIPTION"] =
	"Liga ou desliga a venda em comerciantes. Itens na sua Lista de proteção nunca são vendidos."
L["OPTIONS_AUTO_VEND_SUMMARY"] = "Resumo no chat"
L["OPTIONS_AUTO_VEND_LINE_ITEM"] = "Cada venda no chat"
L["OPTIONS_AUTO_VEND_REPORT_OFF"] = "Sem relatório no chat"
L["OPTIONS_AUTO_VEND_REPORT_TITLE"] = "Relatório no chat"
L["OPTIONS_AUTO_VEND_BUYBACK_SAFE"] = "Venda segura para recompra"
L["OPTIONS_AUTO_VEND_BUYBACK_SAFE_DESCRIPTION"] =
	"Encerra cada visita ao comerciante ao chegar a 12 vendas, para que tudo o que a Venda automática vendeu ainda possa ser recomprado. O resto é vendido no próximo comerciante."
L["OPTIONS_AUTO_VEND_MESSAGE_MODE_DESCRIPTION"] =
	"O que a Venda automática mostra no chat. Resumo no chat mostra um total por visita. Cada venda no chat mostra o total e depois cada venda. Sem relatório no chat não mostra nada."

-- Bank Retrieval
L["OPTIONS_BANK_HEADER"] = "Retirada do banco"
L["OPTIONS_BANK_RETRIEVAL_DESCRIPTION"] =
	"Retira o lixo do seu banco quando você o abre, para que possa ser vendido ou excluído com o resto. Só retira do seu próprio banco, nunca de um banco de guilda nem de um banco compartilhado da conta."
L["OPTIONS_ENABLE_BANK_RETRIEVAL"] = "Ativar retirada do banco"
L["OPTIONS_ENABLE_BANK_RETRIEVAL_DESCRIPTION"] =
	"Liga ou desliga a Retirada do banco. Nunca retira mais do que seus espaços de bolsa livres comportam."
L["OPTIONS_BANK_CUSHION_NOTE"] =
	"Deixa %d espaços de bolsa livres, porque os Avisos de espaço na bolsa estão ativados."
L["OPTIONS_BANK_CUSHION_NOTE_ONE"] =
	"Deixa 1 espaço de bolsa livre, porque os Avisos de espaço na bolsa estão ativados."

-- Auto-Repair
L["OPTIONS_AUTO_REPAIR_HEADER"] = "Reparo automático"
L["OPTIONS_AUTO_REPAIR_DESCRIPTION"] =
	"Repara seu equipamento com o seu próprio ouro quando você fala com um comerciante que pode fazer isso. Se você não puder pagar a conta inteira, seu equipamento fica como está e um aviso aparece no chat. Segure Shift ao abrir o comerciante para pular o reparo."
L["OPTIONS_ENABLE_AUTO_REPAIR"] = "Ativar Reparo automático"
L["OPTIONS_ENABLE_AUTO_REPAIR_DESCRIPTION"] =
	"Liga ou desliga o Reparo automático. Cada reparo informa no chat quanto custou."

--------------------------------------------------------------------------------
-- Options: Alerts & Tints Panel
--------------------------------------------------------------------------------

L["TAB_ALERTS_DESCRIPTION"] = "O que o Magic Eraser avisa por conta própria, no chat e nas suas bolsas."

-- Junk Item Tint
L["OPTIONS_TINT_HEADER"] = "Tingimento do lixo"
L["OPTIONS_TINT_DESCRIPTION"] =
	"Tinge o lixo que o Magic Eraser excluiria, para você identificá-lo num relance nas bolsas e no banco."
L["OPTIONS_ENABLE_TINT"] = "Ativar tingimento do lixo"
L["OPTIONS_ENABLE_TINT_DESCRIPTION"] =
	"Liga ou desliga o tingimento. Funciona com as bolsas padrão, Baganator, Bagnon, AdiBags, ArkInventory, BetterBags e ElvUI."
L["OPTIONS_TINT_COLOR"] = "Cor do tingimento"
L["OPTIONS_TINT_COLOR_DESCRIPTION"] =
	"A cor e a opacidade do tingimento. Com menos opacidade, o ícone do item fica mais visível."
L["TINT_BAGANATOR_WIDGET_LABEL"] = "Tingimento do lixo (Magic Eraser)"

-- Quest Item Alerts
L["OPTIONS_QUEST_ALERTS_HEADER"] = "Alertas de itens de missão"
L["OPTIONS_QUEST_ALERTS_DESCRIPTION"] =
	"Avisa você assim que um dos Itens de missões concluídas ou Iniciadores de missão bloqueados nas suas bolsas puder ser excluído com segurança."
L["OPTIONS_ENABLE_QUEST_ALERTS"] = "Ativar alertas de itens de missão"
L["OPTIONS_ENABLE_QUEST_ALERTS_DESCRIPTION"] =
	"Liga ou desliga os alertas no chat. Itens de missões concluídas e Iniciadores de missão bloqueados continuam sendo excluídos de qualquer forma."

-- Bag-Space Warnings
L["OPTIONS_BAGS_FULL_HEADER"] = "Avisos de espaço na bolsa"
L["OPTIONS_BAGS_FULL_DESCRIPTION"] =
	"Avisa você conforme seus últimos espaços de bolsa livres vão se enchendo. Fica em silêncio enquanto a janela de um comerciante, da caixa de correio ou do banco estiver aberta."
L["OPTIONS_ENABLE_BAGS_FULL_WARNINGS"] = "Ativar avisos de espaço na bolsa"
L["OPTIONS_ENABLE_BAGS_FULL_WARNINGS_DESCRIPTION"] = "Liga ou desliga a contagem regressiva no chat."
L["OPTIONS_BAGS_FULL_THRESHOLD"] = "Limite de espaços livres"
L["OPTIONS_BAGS_FULL_THRESHOLD_DESCRIPTION"] =
	"Quantos espaços livres iniciam a contagem regressiva. Com os avisos ativados, a Retirada do banco também deixa essa quantidade de espaços livres."

-- Junk Item Tooltips
L["OPTIONS_TOOLTIPS_HEADER"] = "Dicas de itens de lixo"
L["OPTIONS_TOOLTIPS_DESCRIPTION"] =
	"Adiciona uma linha à dica de cada item nas suas bolsas dizendo por que o Magic Eraser o excluiria, ou qual Lista de proteção o mantém seguro."
L["OPTIONS_ENABLE_TOOLTIPS"] = "Ativar dicas de itens de lixo"
L["OPTIONS_ENABLE_TOOLTIPS_DESCRIPTION"] = "Liga ou desliga as linhas do Magic Eraser nas dicas dos itens."

--------------------------------------------------------------------------------
-- Options: Item Lists
--------------------------------------------------------------------------------

-- Shared by every player-managed item list panel; never names the list itself.
L["OPTIONS_LIST_GLOBAL"] = "Todos os personagens"
L["OPTIONS_LIST_ADD_FROM_BAGS"] = "Adicionar das bolsas"
L["OPTIONS_LIST_ADD_FROM_BAGS_DESCRIPTION"] =
	"Escolha qualquer coisa que você carrega. As bolsas se fecham quando o painel de opções abre, então isto substitui arrastar um item para cá."
L["OPTIONS_LIST_ADD_ID"] = "Adicionar por ID do item"
L["OPTIONS_LIST_ADD_ID_DESCRIPTION"] =
	"Digite um ID de item e pressione Enter. Você também pode usar Shift + clique esquerdo em um link de item no chat para inseri-lo aqui."
L["OPTIONS_LIST_ADD_ID_INVALID"] = "Digite um ID de item, ou use Shift + clique esquerdo em um link de item no chat."
L["OPTIONS_LIST_REMOVE"] = "Remover"
L["OPTIONS_LIST_EMPTY"] = "Esta lista está vazia."
L["OPTIONS_LIST_CLEAR"] = "Limpar lista"
L["OPTIONS_LIST_CLEAR_DESCRIPTION"] =
	"Remove todos os itens desta lista. Um personagem com a lista vazia sai da lista à esquerda, a menos que seja o que você está jogando."
L["OPTIONS_LIST_CLEAR_CONFIRM"] = "Remover todos os itens desta lista? Isso não pode ser desfeito."

--------------------------------------------------------------------------------
-- Options: Protect List
--------------------------------------------------------------------------------

L["OPTIONS_PROTECT_DESCRIPTION"] =
	"Itens em uma Lista de proteção nunca são excluídos nem vendidos. A lista de Todos os personagens protege um item em todos os personagens, e a lista própria de um personagem o protege só nele."
L["OPTIONS_PROTECT_PROMOTE_DESCRIPTION"] =
	"Move este item para a lista de Todos os personagens, para que ele fique protegido em todos os personagens."

--------------------------------------------------------------------------------
-- Options: Erase List
--------------------------------------------------------------------------------

L["OPTIONS_ERASE_DESCRIPTION"] =
	"Itens em uma Lista de exclusão são sempre lixo, seja qual for o valor. Eles são excluídos e vendidos como qualquer outro lixo. Sua Lista de proteção continua tendo prioridade, e uma linha anulada por ela mostra Protegido."
L["OPTIONS_ERASE_PROMOTE_DESCRIPTION"] =
	"Move este item para a lista de Todos os personagens, para que ele seja excluído em todos os personagens, inclusive naqueles em que nunca foi adicionado."
L["OPTIONS_LIST_PROTECTED_TAG"] = "Protegido"
L["OPTIONS_ERASE_RESTORE"] = "Restaurar padrões"
L["OPTIONS_ERASE_RESTORE_DESCRIPTION"] =
	"Volta a Lista de exclusão deste personagem aos itens com que o Magic Eraser a inicia."
L["OPTIONS_ERASE_RESTORE_CONFIRM"] =
	"Esvaziar a Lista de exclusão deste personagem e devolver apenas os itens com que o Magic Eraser a inicia? Tudo o que você mesmo adicionou é removido."
L["OPTIONS_ERASE_RESTORE_GLOBAL_DESCRIPTION"] =
	"Esvazia a Lista de exclusão de Todos os personagens, que o Magic Eraser inicia vazia. A lista própria de cada personagem não é alterada."
L["OPTIONS_ERASE_RESTORE_GLOBAL_CONFIRM"] =
	"Esvaziar a Lista de exclusão de Todos os personagens? Tudo o que está nela é removido, e a lista própria de cada personagem não é alterada."
