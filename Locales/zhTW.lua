local L = LibStub("AceLocale-3.0"):NewLocale("MagicEraser", "zhTW")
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
	"版本 %s。設定（包含關閉此訊息的選項）位於 選項 > 插件 > Magic Eraser。喜歡這個插件嗎？告訴朋友，在 CurseForge 上收藏它，或在 GitHub 上為它加星。(="
L["CHAT_OPTIONS_IN_COMBAT"] = "基於安全考量，戰鬥中無法開啟選項介面。"
L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "基於安全考量，戰鬥中無法開啟按鍵設定清單。"
-- The two %s are the game's own Options and Key Bindings menu labels, in that order.
L["KEY_BINDINGS_LOCATION"] = "開啟遊戲選單，依序點選 %s、%s，然後找到 Magic Eraser 分類。"

-- Eraser
L["COMBAT_LOCKOUT"] = "基於安全考量，戰鬥中無法刪除物品。"
L["CONFIRM_ERASE"] = "刪除 %s%s？"
L["BAGS_FULL"] = "你的背包已滿！"
L["BAGS_FULL_NUDGE"] = "你的背包快滿了。還剩 %d 個背包空格。"
L["BAGS_FULL_NUDGE_ONE"] = "你的背包快滿了。還剩 1 個背包空格。"
L["BAGS_FULL_JUNK"] =
	"你的背包已滿，但有 %d 格裝著雜物。右鍵點擊小地圖按鈕即可刪除一些。"
L["BAGS_FULL_JUNK_ONE"] =
	"你的背包已滿，但有 1 格裝著雜物。右鍵點擊小地圖按鈕即可將它刪除。"
L["LOOT_ERASE_TITLE"] = "刪除最低價值"
L["LOOT_ERASE_BUTTON"] = "刪除%s"
L["CURSOR_TOO_FAST"] = "慢一點！你的點擊速度超過了遊戲刪除物品的速度。"
L["ERASE_CANDIDATE_CHANGED"] =
	"該物品在刪除前發生了變化，因此沒有刪除任何東西。請查看你的最低價值物品後再試一次。"
L["ERASED_ITEM"] = "已刪除 %s%s。"
L["QUEST_ITEM_READY"] = "%s%s 現在可以安全刪除了。它是你已完成任務的遺留物品。"
L["QUEST_STARTER_UNAVAILABLE"] =
	"%s%s 現在可以安全刪除了。它會開始一個你的種族或職業永遠無法接受的任務。"

-- Auto-Vend
L["SOLD_ITEM"] = "已出售 %s%s，價值 %s。"
L["SOLD_SUMMARY"] = "已出售 %s 件物品（%s 格背包空間），價值 %s。"
L["SOLD_SUMMARY_ONE_SLOT"] = "已出售 %s 件物品（1 格背包空間），價值 %s。"
L["SOLD_SUMMARY_ONE_ITEM"] = "已出售 1 件物品（1 格背包空間），價值 %s。"
L["AUTO_VEND_SHIFT_HINT"] = "開啟商人時按住 Shift 可略過自動售賣。"
L["AUTO_VEND_COMBAT_DEFERRED"] = "戰鬥結束後，自動售賣就會開始出售。"

-- Auto-Repair
L["REPAIRED_GEAR"] = "修理裝備花費了 %s。"
L["REPAIR_TOO_EXPENSIVE"] = "修理需要 %s，超過了你現有的金錢，因此沒有修理裝備。"

-- Bank Retrieval
L["BANK_RETRIEVED"] = "已從你的銀行取出 %s 件物品（%s 格背包空間），價值 %s。"
L["BANK_RETRIEVED_ONE_SLOT"] = "已從你的銀行取出 %s 件物品（1 格背包空間），價值 %s。"
L["BANK_RETRIEVED_ONE_ITEM"] = "已從你的銀行取出 1 件物品（1 格背包空間），價值 %s。"

-- Protect List & Erase List
L["PROTECT_LIST_ADDED"] = "已將 %s 加入你的保護清單。"
L["PROTECT_LIST_MOVED"] = "已將 %s 從你的刪除清單移到你的保護清單。"
L["PROTECT_LIST_ALREADY"] = "%s 已在你的保護清單中。"
L["PROTECT_LIST_REMOVED"] = "已將 %s 從你的保護清單移除。"
L["ERASE_LIST_ADDED"] = "已將 %s 加入你的刪除清單。"
L["ERASE_LIST_ALREADY"] = "%s 已在你的刪除清單中。"
L["ERASE_LIST_PROTECTED"] = "%s 在你的保護清單中，而保護清單永遠優先。請先將它從那裡移除。"
L["NO_HOVERED_ITEM"] = "將滑鼠移到物品上，然後再按一次該按鍵。"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["LOWEST_VALUE_ITEM"] = "最低價值物品"
L["CLUTTER_REPORT"] = "雜物報告"
L["CLUTTER_ITEMS"] = "(%s 件物品)"
L["CLUTTER_ITEMS_ONE"] = "(1 件物品)"
L["CLUTTER_SLOTS"] = "%s 格背包空間"
L["CLUTTER_SLOTS_ONE"] = "1 格背包空間"
L["NO_VALUE"] = "無價值"
L["MENU_TOGGLE"] = "切換"
L["ACTION_ERASE"] = "刪除"
L["ACTION_PROTECT"] = "保護"
L["ACTION_CLEAR_PROTECT_LIST"] = "清空保護清單"
L["MENU_OPTIONS"] = "Magic Eraser 選項"
L["MENU_ON"] = "開啟"
L["MENU_OFF"] = "關閉"
L["MENU_MORE"] = "還有 %d 件"
L["MENU_MORE_FEATURES"] = "更多功能"
L["MENU_FEATURE_COUNT_ON"] = "%d 項開啟"
L["MENU_FEATURE_COUNT_OFF"] = "%d 項關閉"
L["MENU_CLICK_RIGHT"] = "右鍵"
L["MENU_UNPROTECT_NOTE"] = "點擊物品即可將它從你的保護清單中移除。"

--------------------------------------------------------------------------------
-- Item Tooltips
--------------------------------------------------------------------------------

L["TOOLTIP_JUNK"] = "雜物"
L["TOOLTIP_PROTECTED"] = "已保護"
L["TOOLTIP_ERASED_NEXT"] = "下一個刪除"
L["TOOLTIP_SOLD_NOT_ERASED"] = "出售，不刪除"
L["TOOLTIP_PROTECTED_CHARACTER"] = "本角色的清單"
L["TOOLTIP_PROTECTED_GLOBAL"] = "所有角色的清單"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_ERASE"] = "刪除最低價值物品"
L["BINDING_ADD_TO_PROTECT_LIST"] = "將滑鼠指向的物品加入保護清單"
L["BINDING_ADD_TO_ERASE_LIST"] = "將滑鼠指向的物品加入刪除清單"

--------------------------------------------------------------------------------
-- Shared Labels
--------------------------------------------------------------------------------

L["AUTO_VEND"] = "自動售賣"
L["AUTO_VEND_DESCRIPTION"] = "一開啟商人視窗就出售你的雜物，從最便宜的開始。"
L["TAB_ERASING"] = "刪除"
L["TAB_MERCHANT_BANK"] = "商人與銀行"
L["TAB_ALERTS"] = "提醒與著色"
L["TAB_PROTECT_LIST"] = "保護清單"
L["TAB_ERASE_LIST"] = "刪除清單"
L["BAGS_CLEAN_CONGRATS"] = "恭喜，你的背包裡都是好東西！"
L["BAGS_CLEAN_HINT"] = "如果想騰出更多空間，你得手動刪除一些東西。"
L["LOADING_ITEM"] = "正在載入 ID：%d"

-- The label above the Example lines under features that print to chat.
L["SAMPLE_EXAMPLE"] = "範例"

--------------------------------------------------------------------------------
-- Options: Main Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"刪除並自動售賣雜物，騰出背包空間。透過小地圖選單刪除已完成任務的物品、已經用不上的食物、飲料和彈藥、只能賣給商人的廢品、白色裝備和灰色物品，其餘物品在下次遇到商人時賣掉，還能自動修理裝備。"
L["OPTIONS_ENABLE_WELCOME"] = "啟用歡迎訊息"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] = "每次登入時，在聊天框顯示一行附帶版本號的歡迎訊息。"
L["OPTIONS_ENABLE_MINIMAP"] = "啟用小地圖按鈕"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"在小地圖上顯示 Magic Eraser 按鈕。按鈕圖示就是你的最低價值物品。右鍵點擊它即可刪除該物品。左鍵點擊它，或將滑鼠在上面停留片刻，即可開啟包含其他所有功能的選單。"

-- Features
L["OPTIONS_FEATURES_HEADER"] = "功能"

-- Key Bindings
L["OPTIONS_KEY_BINDINGS_HEADER"] = "按鍵設定"
L["OPTIONS_KEY_SET"] = "設定按鍵"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "開啟遊戲的按鍵設定清單，Magic Eraser 在其中有自己的分類。"
L["OPTIONS_KEY_BINDING_ERASE_DESCRIPTION"] =
	'刪除你的最低價值物品，效果等同小地圖選單中的"刪除"一行。按下按鍵前不會有預覽，所以請設定在不會誤按的按鍵上。'
L["OPTIONS_KEY_BINDING_PROTECT_DESCRIPTION"] =
	"在此角色上保護滑鼠指向的物品，無論它出現在哪裡。背包、銀行、商人和拾取視窗中都有效。如果它在此角色的刪除清單中，會從中移除。"
L["OPTIONS_KEY_BINDING_ERASE_LIST_DESCRIPTION"] =
	"將滑鼠指向的物品加入此角色的刪除清單，無論它價值多少。你的保護清單依然優先。"

-- /Commands
L["OPTIONS_COMMANDS_HEADER"] = "/指令"
L["OPTIONS_COMMAND"] = "/eraser"
L["OPTIONS_COMMAND_DESCRIPTION"] = "開啟本插件的選項介面。"

--------------------------------------------------------------------------------
-- Options: Feedback & Support Panel
--------------------------------------------------------------------------------

-- Help Magic Eraser Level Up
L["OPTIONS_LEVEL_UP_TITLE"] = "幫助 Magic Eraser 升級"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"這個插件由熱愛這款遊戲的玩家打造，我們希望讓每個人都能盡情享受遊戲。我們永遠不會請求捐款。真正的成就感來自知道我們的成果讓你的遊戲體驗更好一點。如果真是如此，我們很樂意聽你分享！"
L["OPTIONS_LEVEL_UP_WAYS"] = "以下是幾種幫助我們接觸更多玩家的方式。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享回饋：發現錯誤或有新點子？在 Discord 上告訴我們。你的回饋能幫助我們改進插件，也隨時歡迎提交拉取請求。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告訴朋友：認識可能會喜歡這個插件的人嗎？告訴他們吧。口碑能幫助更多玩家發現優秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• 在 CurseForge 上收藏：開啟下方的 CurseForge 連結，登入後點擊 "Download" 按鈕下方的星號。收藏能幫助更多玩家發現這個插件。'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• 在 GitHub 上加星：開啟下方的 GitHub 連結，登入後點擊右上角的 "Star"。星號能幫助專案取得更多免費開發者工具的資格。'
L["OPTIONS_LEVEL_UP_THANKS"] = "感謝選擇 Magic Eraser！"

-- Feedback & Support Links
L["OPTIONS_FEEDBACK"] = "回饋與支援"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "回饋與支援連結"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要複製連結，請點擊其文字框，然後按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_VERSION"] = "版本 %s"

--------------------------------------------------------------------------------
-- Options: Erasing Panel
--------------------------------------------------------------------------------

L["TAB_ERASING_DESCRIPTION"] =
	"每次刪除都會移除背包中最便宜的雜物，一次一個堆疊。可以透過小地圖按鈕、按鍵，或在背包已滿時從拾取視窗刪除。"
L["TAB_ERASING_RESTORE_NOTE"] =
	"附註：幾乎所有誤刪的物品，仍可透過暴雪的物品恢復服務找回！"

-- What Counts as Junk
L["OPTIONS_JUNK_HEADER"] = "哪些算是雜物"
L["OPTIONS_JUNK_DESCRIPTION"] =
	"選擇要刪除哪些類型的物品。這些是大致的規則。若要微調，可將物品加入保護清單以永遠保留，或加入刪除清單以永遠刪除。"
L["OPTIONS_KIND_QUEST"] = "已完成任務的物品"
L["OPTIONS_KIND_QUEST_DESCRIPTION"] = "在你交完最後一個需要它們的任務後留下的物品。"
L["OPTIONS_KIND_STARTER"] = "無法接受的任務起始物品"
L["OPTIONS_KIND_STARTER_DESCRIPTION"] =
	"會開始任務，但你的種族或職業永遠無法接受該任務的物品。"
L["OPTIONS_KIND_FOOD"] = "用不上的食物與飲料"
L["OPTIONS_KIND_FOOD_DESCRIPTION"] =
	"你的等級超過其需求等級十級後的食物與飲料。新手麵包和水在 5 級時就會被清掉。商人出售或法師製造的最好的食物與飲料一律保留。"
L["OPTIONS_KIND_AMMO"] = "用不上的箭矢與子彈"
L["OPTIONS_KIND_AMMO_DESCRIPTION"] =
	"一旦你能使用商人出售的更好種類，舊的箭矢與子彈就會被清掉。適合你等級的最佳商人彈藥永遠不會被刪除。"
L["OPTIONS_KIND_WHITE"] = "白色武器與護甲"
L["OPTIONS_KIND_WHITE_DESCRIPTION"] =
	"商人願意收購的白色武器與護甲。專業工具、襯衣、正式服裝，以及任務仍需要的白色物品會被保留。"
L["OPTIONS_KIND_CRAFTED"] = "製造的武器與護甲"
L["OPTIONS_KIND_CRAFTED_DESCRIPTION"] =
	"由玩家製造的白色武器與護甲，例如你為分身製作的裝備。白色武器與護甲選項不包含這些物品，因此只由此選項決定如何處理它們。"
L["OPTIONS_KIND_GRAY"] = "灰色廢品"
L["OPTIONS_KIND_GRAY_DESCRIPTION"] = "任何商人願意收購的灰色物品。"
L["OPTIONS_KIND_MEAT_FISH"] = "用不上的肉類與魚類"
L["OPTIONS_KIND_MEAT_FISH_DESCRIPTION"] =
	"烹飪配方會用到的肉類與魚類（包括可直接食用的生魚），在你超過其等級十級後清掉。沒有配方用到的可食用魚類歸在用不上的食物與飲料。"
L["OPTIONS_KIND_KNOWN_RECIPE"] = "已學會的綁定配方"
L["OPTIONS_KIND_KNOWN_RECIPE_DESCRIPTION"] =
	"你已經學會的綁定配方、圖樣、設計圖和職業書籍。未綁定的會為你的分身保留，仍可交易或退款的也會保留。"
L["OPTIONS_KIND_KNOWN_COLLECTIBLE"] = "已學會的綁定收藏品"
L["OPTIONS_KIND_KNOWN_COLLECTIBLE_DESCRIPTION"] =
	"你已經學會的綁定玩具、坐騎和寵物。還能再次學習的寵物會保留，仍可交易或退款的物品也會保留。"
L["OPTIONS_KIND_HOLIDAY_TOY"] = "節日玩具"
L["OPTIONS_KIND_HOLIDAY_TOY_DESCRIPTION"] =
	"僅供觀賞的節日物品，例如煙火、槲寄生和變裝魔杖，在對應節日結束後算作雜物。會自行過期的物品立即算作雜物。衣服、寵物、雪球、食物、飲料以及任何對戰鬥有幫助的物品都會保留。銀行取回也會從你的銀行取出這些玩具。"
L["OPTIONS_KIND_UNCHECKED_DESCRIPTION"] =
	"未勾選時，它就不算雜物。它永遠不會被刪除、出售或從銀行取出。"
L["OPTIONS_KINDS_NONE_CHECKED"] =
	"沒有勾選任何類型，因此只有你刪除清單中的物品會被刪除或出售。"

-- Maximum Value to Erase
L["OPTIONS_VALUE_CAP_HEADER"] = "刪除的最高價值"
L["OPTIONS_VALUE_CAP_DESCRIPTION"] = "永不刪除價值超過你在下方所設上限的物品或堆疊。"
L["OPTIONS_ENABLE_VALUE_CAP"] = "啟用刪除的最高價值"
L["OPTIONS_ENABLE_VALUE_CAP_DESCRIPTION"] =
	"開啟或關閉價值上限。被它擋下的物品仍會由自動售賣出售，而你的刪除清單不受此限制。"
L["OPTIONS_VALUE_CAP_LIMIT_DESCRIPTION"] =
	"價值超過此金額的堆疊（以整個堆疊的售價計算）永遠不會被刪除。"

-- Skip Typing DELETE
-- %s in the next four is the word the game's own delete prompt asks for, filled from DELETE_ITEM_CONFIRM_STRING.
L["OPTIONS_MANUAL_DELETE_HEADER"] = "免輸入 %s"
-- The first %s is that word, the second the game's name for Rare quality.
L["OPTIONS_MANUAL_DELETE_PROMPT_DESCRIPTION"] =
	'預設情況下，遊戲會要求你輸入"%s"才能刪除%s或更高品質的物品。此功能會把這個提示改成簡單的是或否。'
L["OPTIONS_ENABLE_MANUAL_DELETE_AUTOFILL"] = "啟用免輸入 %s"
L["OPTIONS_ENABLE_MANUAL_DELETE_AUTOFILL_DESCRIPTION"] =
	"開啟或關閉免輸入 %s。遊戲仍會詢問是或否，只是不必再打字。"
L["OPTIONS_MANUAL_DELETE_SCOPE_DESCRIPTION"] =
	"選擇無出售價值的物品時，只簡化商人不收購之物品的提示。選擇所有物品時，簡化每一個需要打字的提示。"
L["OPTIONS_MANUAL_DELETE_ALL"] = "所有物品"
L["OPTIONS_MANUAL_DELETE_NO_VALUE"] = "無出售價值的物品"

-- Erase Confirmation
L["OPTIONS_ERASE_CONFIRM_HEADER"] = "刪除確認"
L["OPTIONS_ERASE_CONFIRM_DESCRIPTION"] = "刪除任何物品前先詢問是或否。"
L["OPTIONS_ENABLE_ERASE_CONFIRM"] = "啟用刪除確認"
L["OPTIONS_ENABLE_ERASE_CONFIRM_DESCRIPTION"] =
	"每次刪除前都顯示是或否確認，無論來自小地圖按鈕、快速鍵還是拾取視窗，刪除清單中的物品也包含在內。"

--------------------------------------------------------------------------------
-- Options: Merchant & Bank Panel
--------------------------------------------------------------------------------

L["TAB_MERCHANT_BANK_DESCRIPTION"] =
	"一開啟商人視窗就出售你的雜物，如果你願意也會在那裡修理裝備，並把銀行裡的雜物取回背包一起處理。保護清單中的物品都不會被動到。"

-- Auto-Vend
L["OPTIONS_AUTO_VEND_DESCRIPTION"] =
	"一開啟商人視窗就出售你的雜物，從最便宜的開始。開啟商人時按住 Shift 可略過。"
L["OPTIONS_ENABLE_AUTO_VEND"] = "啟用自動售賣"
L["OPTIONS_ENABLE_AUTO_VEND_DESCRIPTION"] =
	"開啟或關閉在商人處出售。保護清單中的物品永遠不會被出售。"
L["OPTIONS_AUTO_VEND_SUMMARY"] = "在聊天框顯示總結"
L["OPTIONS_AUTO_VEND_LINE_ITEM"] = "在聊天框顯示每筆出售"
L["OPTIONS_AUTO_VEND_REPORT_OFF"] = "不在聊天框報告"
L["OPTIONS_AUTO_VEND_REPORT_TITLE"] = "聊天框報告"
L["OPTIONS_AUTO_VEND_BUYBACK_SAFE"] = "可回購出售"
L["OPTIONS_AUTO_VEND_BUYBACK_SAFE_DESCRIPTION"] =
	"每次拜訪商人最多出售 12 次，讓自動售賣賣掉的物品都還能回購。其餘的在下一個商人處出售。"
L["OPTIONS_AUTO_VEND_MESSAGE_MODE_DESCRIPTION"] =
	"自動售賣在聊天框顯示的內容。在聊天框顯示總結會在每次造訪時顯示一筆總計。在聊天框顯示每筆出售會先顯示總計，再逐筆顯示每筆出售。不在聊天框報告則不顯示任何內容。"

-- Bank Retrieval
L["OPTIONS_BANK_HEADER"] = "銀行取回"
L["OPTIONS_BANK_RETRIEVAL_DESCRIPTION"] =
	"開啟銀行時取出裡面的雜物，讓它們能和其他雜物一起出售或刪除。只會從你自己的銀行拿取，絕不會動到公會銀行或帳號共用銀行。"
L["OPTIONS_ENABLE_BANK_RETRIEVAL"] = "啟用銀行取回"
L["OPTIONS_ENABLE_BANK_RETRIEVAL_DESCRIPTION"] =
	"開啟或關閉銀行取回。取出的數量絕不會超過你的背包空格所能容納的量。"
L["OPTIONS_BANK_CUSHION_NOTE"] = "由於背包空間警告已開啟，會保留 %d 個背包空格。"
L["OPTIONS_BANK_CUSHION_NOTE_ONE"] = "由於背包空間警告已開啟，會保留 1 個背包空格。"

-- Auto-Repair
L["OPTIONS_AUTO_REPAIR_HEADER"] = "自動修理"
L["OPTIONS_AUTO_REPAIR_DESCRIPTION"] =
	"與能修理的商人交談時，用你自己的金幣修理裝備。如果你付不起全部費用，裝備維持原樣，並在聊天框中提示。開啟商人時按住 Shift 可略過。"
L["OPTIONS_ENABLE_AUTO_REPAIR"] = "啟用自動修理"
L["OPTIONS_ENABLE_AUTO_REPAIR_DESCRIPTION"] =
	"開啟或關閉自動修理。每次修理都會在聊天框中告訴你花了多少。"

--------------------------------------------------------------------------------
-- Options: Alerts & Tints Panel
--------------------------------------------------------------------------------

L["TAB_ALERTS_DESCRIPTION"] = "Magic Eraser 主動在聊天框與背包中告訴你的訊息。"

-- Junk Item Tint
L["OPTIONS_TINT_HEADER"] = "雜物著色"
L["OPTIONS_TINT_DESCRIPTION"] = "為 Magic Eraser 會刪除的雜物著色，讓你在背包和銀行中一眼認出。"
L["OPTIONS_ENABLE_TINT"] = "啟用雜物著色"
L["OPTIONS_ENABLE_TINT_DESCRIPTION"] =
	"開啟或關閉著色。適用於預設背包、Baganator、Bagnon、AdiBags、ArkInventory、BetterBags 和 ElvUI。"
L["OPTIONS_TINT_COLOR"] = "著色顏色"
L["OPTIONS_TINT_COLOR_DESCRIPTION"] = "著色的顏色與不透明度。不透明度越低，物品圖示越清楚。"
L["TINT_BAGANATOR_WIDGET_LABEL"] = "雜物著色 (Magic Eraser)"

-- Quest Item Alerts
L["OPTIONS_QUEST_ALERTS_HEADER"] = "任務物品提醒"
L["OPTIONS_QUEST_ALERTS_DESCRIPTION"] =
	"當背包中的已完成任務的物品或無法接受的任務起始物品可以安全刪除時，立即通知你。"
L["OPTIONS_ENABLE_QUEST_ALERTS"] = "啟用任務物品提醒"
L["OPTIONS_ENABLE_QUEST_ALERTS_DESCRIPTION"] =
	"開啟或關閉聊天框中的提醒。無論如何，已完成任務的物品和無法接受的任務起始物品仍會被刪除。"

-- Bag-Space Warnings
L["OPTIONS_BAGS_FULL_HEADER"] = "背包空間警告"
L["OPTIONS_BAGS_FULL_DESCRIPTION"] =
	"在最後幾個背包空格快被填滿時警告你。開啟商人、信箱或銀行視窗時不會提醒。"
L["OPTIONS_ENABLE_BAGS_FULL_WARNINGS"] = "啟用背包空間警告"
L["OPTIONS_ENABLE_BAGS_FULL_WARNINGS_DESCRIPTION"] = "開啟或關閉聊天框倒數提醒。"
L["OPTIONS_BAGS_FULL_THRESHOLD"] = "空格閾值"
L["OPTIONS_BAGS_FULL_THRESHOLD_DESCRIPTION"] =
	"剩下多少空格時開始倒數。警告開啟時，銀行取回也會保留這麼多空格。"

-- Junk Item Tooltips
L["OPTIONS_TOOLTIPS_HEADER"] = "雜物物品提示"
L["OPTIONS_TOOLTIPS_DESCRIPTION"] =
	"在背包中每件物品的滑鼠提示裡加一行，說明 Magic Eraser 為什麼會刪除它，或是哪個保護清單在保護它。"
L["OPTIONS_ENABLE_TOOLTIPS"] = "啟用雜物物品提示"
L["OPTIONS_ENABLE_TOOLTIPS_DESCRIPTION"] = "開啟或關閉物品提示中的 Magic Eraser 行。"

--------------------------------------------------------------------------------
-- Options: Item Lists
--------------------------------------------------------------------------------

-- Shared by every player-managed item list panel; never names the list itself.
L["OPTIONS_LIST_GLOBAL"] = "所有角色"
L["OPTIONS_LIST_ADD_FROM_BAGS"] = "從背包新增"
L["OPTIONS_LIST_ADD_FROM_BAGS_DESCRIPTION"] =
	"從你身上的物品中挑選。開啟選項介面時背包會關閉，所以這可以代替把物品拖到這裡。"
L["OPTIONS_LIST_ADD_ID"] = "以物品 ID 新增"
L["OPTIONS_LIST_ADD_ID_DESCRIPTION"] =
	"輸入物品 ID 後按 Enter。你也可以在聊天框中 Shift + 左鍵點擊物品連結，將其填入此處。"
L["OPTIONS_LIST_ADD_ID_INVALID"] = "請輸入物品 ID，或在聊天框中 Shift + 左鍵點擊物品連結。"
L["OPTIONS_LIST_REMOVE"] = "移除"
L["OPTIONS_LIST_EMPTY"] = "此清單為空。"
L["OPTIONS_LIST_CLEAR"] = "清空清單"
L["OPTIONS_LIST_CLEAR_DESCRIPTION"] =
	"移除此清單中的所有物品。清單為空的角色會從左側清單中消失，除非是你目前正在玩的角色。"
L["OPTIONS_LIST_CLEAR_CONFIRM"] = "移除此清單中的所有物品？此動作無法復原。"

--------------------------------------------------------------------------------
-- Options: Protect List
--------------------------------------------------------------------------------

L["OPTIONS_PROTECT_DESCRIPTION"] =
	"保護清單中的物品永遠不會被刪除或出售。所有角色清單會在每個角色上保護該物品，而角色自己的清單只在該角色上保護它。"
L["OPTIONS_PROTECT_PROMOTE_DESCRIPTION"] =
	"將此物品移到所有角色清單，使它在每個角色上都受保護。"

--------------------------------------------------------------------------------
-- Options: Erase List
--------------------------------------------------------------------------------

L["OPTIONS_ERASE_DESCRIPTION"] =
	"刪除清單中的物品無論價值多少都一律視為雜物。它們會像其他雜物一樣被刪除和出售。你的保護清單依然優先，被它否決的項目會標示為已保護。"
L["OPTIONS_ERASE_PROMOTE_DESCRIPTION"] =
	"將此物品移到所有角色清單，使它在每個角色上都會被刪除，包括從未加入過它的角色。"
L["OPTIONS_LIST_PROTECTED_TAG"] = "已保護"
L["OPTIONS_ERASE_RESTORE"] = "恢復預設"
L["OPTIONS_ERASE_RESTORE_DESCRIPTION"] = "將此角色的刪除清單恢復為 Magic Eraser 的初始物品。"
L["OPTIONS_ERASE_RESTORE_CONFIRM"] =
	"清空此角色的刪除清單，只放回 Magic Eraser 的初始物品？你自己新增的物品都會被移除。"
L["OPTIONS_ERASE_RESTORE_GLOBAL_DESCRIPTION"] =
	"清空所有角色的刪除清單，Magic Eraser 初始時此清單為空。每個角色自己的清單不受影響。"
L["OPTIONS_ERASE_RESTORE_GLOBAL_CONFIRM"] =
	"清空所有角色的刪除清單？其中的所有內容都會被移除，每個角色自己的清單不受影響。"
