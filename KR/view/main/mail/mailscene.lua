local slot1, slot2, slot3, slot0_0
slot0_0 = class("MailScene", import("view.base.BaseUI"))
slot1 = 592
slot2 = 125
slot3 = 9

slot0_0.getUIName = function(slot0)
	return "MailUI"
end

slot0_0.ResUISettings = function(slot0)
	return false
end

slot0_0.optionsPath = {
	"adapt/top/option"
}

slot0_0.quickExitFunc = function(slot0_1)
	local slot1
	slot1 = {}

	if MAIL_COUNT_LIMIT < slot0_1.proxy.totalExist then
		table.insert(slot1, function (slot0)
			slot0_1:ShowDoubleConfiremationMsgBox({
				type = MailProxy.MailMessageBoxType.ShowTips,
				content = i18n("warning_mail_max_4", slot0_1.proxy.totalExist),
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot1, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end)
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot0_1.proxy = getProxy(MailProxy)
	slot0_1.rtAdapt = slot0_1._tf:Find("adapt")

	setText(slot0_1.rtAdapt:Find("CommonTitleAndBack/title"), i18n("mail_title_new"))
	setText(slot0_1.rtAdapt:Find("CommonTitleAndBack/title/en"), i18n("mail_title_English"))
	onButton(slot0_1, slot0_1.rtAdapt:Find("CommonTitleAndBack/back_btn"), function ()
		local slot0
		slot0 = {}

		if MAIL_COUNT_LIMIT < slot0_1.proxy.totalExist then
			table.insert(slot0, function (slot0)
				slot0_1:ShowDoubleConfiremationMsgBox({
					type = MailProxy.MailMessageBoxType.ShowTips,
					content = i18n("warning_mail_max_4", slot0_1.proxy.totalExist),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:closeView()
		end)
	end, SFX_CANCEL)

	slot0_1.rtLabels = slot0_1.rtAdapt:Find("left_length/frame/tagRoot")

	eachChild(slot0_1.rtLabels, function (slot0_2)
		local slot1
		slot1 = nil

		if slot0_2.name == "mail" then
			toggleName = "mail_mail_page"
		elseif slot0_2.name == "store" then
			toggleName = "mail_storeroom_page"
		elseif slot0_2.name == "collection" then
			toggleName = "mail_boxroom_page"
		end

		setText(slot0_2:Find("unSelect/Text"), i18n(toggleName))
		setText(slot0_2:Find("selected/Text"), i18n(toggleName))
		onToggle(slot0_1, slot0_2, function (slot0)
			if slot0 then
				slot0_1:SetPage(slot0_2.name)
			end
		end, SFX_PANEL)
	end)

	slot1 = slot0_1.rtAdapt:Find("main/content/left/head")
	slot0_1.rightSelect = slot1:Find("rightSelect")
	slot0_1.rtToggles = slot0_1.rightSelect:Find("toggle")

	eachChild(slot0_1.rtToggles, function (slot0)
		slot1 = nil

		if slot0.name == "btn_all" then
			toggleName = "mail_all_page"
		elseif slot0.name == "btn_important" then
			toggleName = "mail_important_page"
		elseif slot0.name == "btn_rare" then
			toggleName = "mail_rare_page"
		end

		setText(slot0:Find("unselect/Text"), i18n(toggleName))
		setText(slot0:Find("select/Text"), i18n(toggleName))
	end)
	onToggle(slot0_1, slot0_1.rtToggles:Find("btn_all"), function (slot0)
		if slot0 then
			if slot0_1.mailToggle == "all" then
				return
			end

			slot0_1.selectMailId = nil

			slot0_1:UpdateMailList("all", 0)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.rtToggles:Find("btn_important"), function (slot0)
		local slot1
		if slot0 then
			slot1 = {}

			if not slot0_1.proxy.importantIds then
				table.insert(slot1, function (slot0)
					slot0_1:emit(MailMediator.ON_REQUIRE, "important", slot0)
				end)
			end

			seriesAsync(slot1, function ()
				if slot0_1.mailToggle == "important" then
					return
				end

				slot0_1.selectMailId = nil

				slot0_1:UpdateMailList("important", 0)
			end)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.rtToggles:Find("btn_rare"), function (slot0)
		local slot1
		if slot0 then
			slot1 = {}

			if not slot0_1.proxy.rareIds then
				table.insert(slot1, function (slot0)
					slot0_1:emit(MailMediator.ON_REQUIRE, "rare", slot0)
				end)
			end

			seriesAsync(slot1, function ()
				if slot0_1.mailToggle == "rare" then
					return
				end

				slot0_1.selectMailId = nil

				slot0_1:UpdateMailList("rare", 0)
			end)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rtAdapt:Find("top/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("mail_tip")
		})
	end, SFX_PANEL)

	slot0_1.rtSearch = slot1:Find("search")
	slot0_1.rtCollectionInput = slot0_1.rtSearch:Find("input/InputField")

	setText(slot0_1.rtCollectionInput:Find("Placeholder"), i18n("mail_search_new"))
	onInputEndEdit(slot0_1, slot0_1.rtCollectionInput, function ()
		slot0_1.collectionFilterStr = getInputText(slot0_1.rtCollectionInput)

		if slot0_1.mailToggle == "collection" then
			slot0_1:UpdateMailList(slot0_1.mailToggle, 0)
		end
	end)

	slot0_1.collectionFilterStr = ""
	slot0_1.rtToggleCollectionSort = slot0_1.rtSearch:Find("sort")

	setText(slot0_1.rtToggleCollectionSort:Find("Text"), i18n("mail_receive_time"))
	onToggle(slot0_1, slot0_1.rtToggleCollectionSort, function (slot0)
		slot0_1.collectionSortToggle = slot0

		if slot0_1.mailToggle == "collection" then
			slot0_1:UpdateMailList(slot0_1.mailToggle, 0)
		end
	end, SFX_PANEL)
	triggerToggle(slot0_1.rtToggleCollectionSort, false)

	slot2 = slot0_1.rtAdapt:Find("main/content")
	slot0_1.rtMailLeft = slot2:Find("left/left_content")
	slot0_1.rtTip = slot0_1.rtMailLeft:Find("top/tip")
	slot0_1.rtMailCount = slot0_1.rtMailLeft:Find("top/count")
	slot0_1.Scrollbar = slot0_1.rtMailLeft:Find("middle/Scrollbar"):GetComponent("Scrollbar")
	slot0_1.lsrMailList = slot0_1.rtMailLeft:Find("middle/container"):GetComponent("LScrollRect")

	slot0_1.lsrMailList.onUpdateItem = function(slot0, slot1)
		local slot2, slot3_2
		slot0 = slot0 + 1
		slot2 = tf(slot1)
		slot3_2 = slot0_1.filterMails[slot0]

		if slot3_2.id == 0 then
			GetOrAddComponent(slot1, typeof(CanvasGroup)).alpha = 0
			GetOrAddComponent(slot1, typeof(CanvasGroup)).blocksRaycasts = false

			slot0_1:RequrereNextToIndex(slot0)

			return
		end

		if slot0_1.tplMailDic[slot2] then
			slot0_1.mailTplDic[slot0_1.tplMailDic[slot2]] = nil
		end

		slot0_1.mailTplDic[slot3_2.id] = slot2
		slot0_1.tplMailDic[slot2] = slot3_2.id

		onToggle(slot0_1, slot2, function (slot0)
			if slot0 then
				if slot0_1.selectMailId ~= slot3_2.id then
					slot0_1:UpdateMailContent(slot3_2)
				end
			elseif slot3_2.id == slot0_1.selectMailId then
				slot0_1:UpdateMailContent(nil)
			end
		end, SFX_PANEL)

		GetOrAddComponent(slot1, typeof(CanvasGroup)).alpha = 1
		GetOrAddComponent(slot1, typeof(CanvasGroup)).blocksRaycasts = true

		slot0_1:UpdateMailTpl(slot3_2)
	end

	slot0_1.mailTplDic = {}
	slot0_1.tplMailDic = {}
	slot0_1.rtBtnLeftManager = slot0_1.rtMailLeft:Find("bottom/btn_managerMail")

	onButton(slot0_1, slot0_1.rtBtnLeftManager, function ()
		slot0_1.mailMgrSubView:ExecuteAction("Show")
	end, SFX_PANEL)

	slot0_1.rtBtnLeftDeleteAll = slot0_1.rtMailLeft:Find("bottom/btn_deleteMail")

	onButton(slot0_1, slot0_1.rtBtnLeftDeleteAll, function ()
		seriesAsync({
			function (slot0)
				slot0_1:ShowDoubleConfiremationMsgBox({
					type = MailProxy.MailMessageBoxType.ShowTips,
					content = i18n("main_mailLayer_quest_clear"),
					onYes = slot0
				})
			end
		}, function ()
			slot0_1:emit(MailMediator.ON_OPERATION, {
				cmd = "delete",
				filter = {
					type = "all"
				}
			})
		end)
	end, SFX_CANCEL)

	slot0_1.rtBtnLeftMoveAll = slot0_1.rtMailLeft:Find("bottom/btn_moveAll")

	onButton(slot0_1, slot0_1.rtBtnLeftMoveAll, function ()
		seriesAsync({
			function (slot0)
				slot0_1:ShowDoubleConfiremationMsgBox({
					type = MailProxy.MailMessageBoxType.ShowTips,
					content = i18n("mail_moveto_markroom_2"),
					onYes = slot0
				})
			end
		}, function ()
			slot0_1:emit(MailMediator.ON_OPERATION, {
				cmd = "move",
				filter = {
					type = "ids",
					list = underscore.to_array(slot0_1.proxy.importantIds)
				}
			})
		end)
	end, SFX_CANCEL)

	slot0_1.rtBtnLeftGetAll = slot0_1.rtMailLeft:Find("bottom/btn_getAll")

	onButton(slot0_1, slot0_1.rtBtnLeftGetAll, function ()
		local slot0
		slot0 = {}

		if slot0_1.mailToggle == "important" then
			slot0 = underscore.to_array(slot0_1.proxy.importantIds)
		elseif slot0_1.mailToggle == "rare" then
			slot0 = underscore.to_array(slot0_1.proxy.rareIds)
		else
			assert(false)
		end

		slot0_1:emit(MailMediator.ON_OPERATION, {
			cmd = "attachment",
			filter = {
				type = "ids",
				list = slot0
			}
		})
	end, SFX_CANCEL)

	slot0_1.rtBtnLeftDeleteCollection = slot0_1.rtMailLeft:Find("bottom/btn_deleteCollection")

	onButton(slot0_1, slot0_1.rtBtnLeftDeleteCollection, function ()
		local slot0_2
		if not slot0_1.selectMailId then
			return
		end

		assert(slot0_1.selectMailId)

		slot0_2 = slot0_1.proxy:getCollecitonMail(slot0_1.selectMailId)

		seriesAsync({
			function (slot0)
				slot0_1:ShowDoubleConfiremationMsgBox({
					type = MailProxy.MailMessageBoxType.ShowTips,
					content = i18n("mail_markroom_delete", slot0_2.title),
					onYes = slot0
				})
			end
		}, function ()
			slot0_1:emit(MailMediator.ON_DELETE_COLLECTION, slot0_1.selectMailId)
		end)
	end, SFX_CANCEL)

	slot0_1.rtMailRight = slot2:Find("right")
	slot0_1.rtBtnRightMove = slot0_1.rtMailRight:Find("bottom/btn_move")

	onButton(slot0_1, slot0_1.rtBtnRightMove, function ()
		assert(slot0_1.selectMailId)
		seriesAsync({
			function (slot0)
				slot0_1:ShowDoubleConfiremationMsgBox({
					type = MailProxy.MailMessageBoxType.ShowTips,
					content = i18n("mail_moveto_markroom_1"),
					onYes = slot0
				})
			end
		}, function ()
			slot0_1:emit(MailMediator.ON_OPERATION, {
				noAttachTip = true,
				cmd = "move",
				filter = {
					type = "ids",
					list = {
						slot0_1.selectMailId
					}
				}
			})
		end)
	end, SFX_PANEL)

	slot0_1.rtBtnRightGet = slot0_1.rtMailRight:Find("bottom/btn_get")

	onButton(slot0_1, slot0_1.rtBtnRightGet, function ()
		assert(slot0_1.selectMailId)
		slot0_1:emit(MailMediator.ON_OPERATION, {
			noAttachTip = true,
			cmd = "attachment",
			filter = {
				type = "ids",
				list = {
					slot0_1.selectMailId
				}
			}
		})
	end, SFX_PANEL)

	slot0_1.rtBtnRightDelte = slot0_1.rtMailRight:Find("bottom/btn_delete")

	onButton(slot0_1, slot0_1.rtBtnRightDelte, function ()
		local slot0_2
		assert(slot0_1.selectMailId)

		slot0_2 = slot0_1.proxy:getMail(slot0_1.selectMailId)

		if slot0_2.importantFlag == true then
			pg.TipsMgr.GetInstance():ShowTips(i18n("mail_confirm_delete_important_flag"))

			return
		end

		seriesAsync({
			function (slot0)
				slot0_1:ShowDoubleConfiremationMsgBox({
					type = MailProxy.MailMessageBoxType.ShowTips,
					content = i18n("mail_markroom_delete", slot0_2.title),
					onYes = slot0
				})
			end
		}, function ()
			slot0_1:emit(MailMediator.ON_OPERATION, {
				noAttachTip = true,
				cmd = "delete",
				filter = {
					type = "ids",
					list = {
						slot0_1.selectMailId
					}
				}
			})
		end)
	end, SFX_PANEL)

	slot0_1.rtMailEmpty = slot2:Find("empty")
	slot0_1.rtStore = slot2:Find("store")
	slot0_1.mailMgrSubView = MailMgrWindow.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.storeUpgradeSubView = StoreUpgradeWindow.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.mailConfirmationSubView = MailConfirmationWindow.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.mailOverflowWindowSubView = MailOverflowWindow.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.mailStoreroomRewardSubView = MailRewardWindow.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.mailReDropWindowSubView = MailReDropWindow.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	setText(slot0_1.rtBtnLeftDeleteAll:Find("Text"), i18n("mail_deleteread_button"))
	setText(slot0_1.rtBtnLeftManager:Find("Text"), i18n("mail_manage_button"))
	setText(slot0_1.rtBtnLeftMoveAll:Find("Text"), i18n("mail_move_button"))
	setText(slot0_1.rtBtnLeftGetAll:Find("Text"), i18n("mail_get_oneclick"))
	setText(slot0_1.rtBtnLeftDeleteCollection:Find("Text"), i18n("mail_delet_button"))
	setText(slot0_1.rtBtnRightMove:Find("Text"), i18n("mail_moveone_button"))
	setText(slot0_1.rtBtnRightGet:Find("Text"), i18n("mail_getone_button"))
	setText(slot0_1.rtBtnRightDelte:Find("Text"), i18n("mail_delet_button_1"))
	setText(slot0_1.rtMailRight:Find("main/title/matter/on/Text"), i18n("mail_toggle_on"))
	setText(slot0_1.rtMailRight:Find("main/title/matter/off/Text"), i18n("mail_toggle_off"))
	slot0_1:InitResBar()
end

slot0_0.SetPage = function(slot0_1, slot1)
	local slot2
	if slot0_1.page == slot1 then
		return
	end

	slot0_1.page = slot1

	setActive(slot0_1.rightSelect, slot1 == "mail")
	setActive(slot0_1.rtSearch, slot1 == "collection")
	setActive(slot0_1.rtStore, slot1 == "store")

	if slot1 == "store" then
		setActive(slot0_1.rtMailEmpty, false)
		setActive(slot0_1.rtMailLeft, false)
		setActive(slot0_1.rtMailRight, false)

		slot0_1.mailToggle = nil

		slot0_1:UpdateStore()
		setText(slot0_1.rtTip, i18n("mail_storeroom_tips"))
	elseif slot1 == "mail" then
		triggerToggle(slot0_1.rtToggles:Find("btn_all"), true)
		setText(slot0_1.rtTip, i18n("warning_mail_max_5"))
	elseif slot1 == "collection" then
		slot2 = {}

		if not slot0_1.proxy.collectionIds then
			table.insert(slot2, function (slot0)
				slot0_1:emit(MailMediator.ON_REQUIRE, "collection", slot0)
			end)
		end

		seriesAsync(slot2, function ()
			slot0_1.selectMailId = nil

			slot0_1:UpdateMailList("collection", 0)
		end)
		setText(slot0_1.rtTip, i18n("mail_markroom_tip"))
	end
end

slot0_0.didEnter = function(slot0_1)
	onNextTick(function ()
		slot0_1.lsrMailList.enabled = true

		triggerToggle(slot0_1.rtLabels:Find("mail"), true)
	end)
end

slot0_0.RequrereNextToIndex = function(slot0_1, slot1)
	local slot2
	if slot0_1.mailToggle == "all" and not slot0_1.inRequire and #slot0_1.proxy.ids < slot0_1.proxy.totalExist and slot1 > #slot0_1.proxy.ids then
		slot0_1.inRequire = true
		slot2 = pg.UIMgr.GetInstance()

		slot2:LoadingOn()
		slot0_1:emit(MailMediator.ON_REQUIRE, slot1, function ()
			slot0_1.inRequire = nil

			if slot0_1.mailToggle == "all" then
				slot0_1:UpdateMailList(slot0_1.mailToggle)
			end

			pg.UIMgr.GetInstance():LoadingOff()
		end)
	end
end

slot0_0.UpdateMailList = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot8
	slot0_1.mailToggle = slot1
	slot3, slot4 = switch(slot1, {
		all = function ()
			return slot0_1.proxy.ids, string.format("<color=%s>%d</color>/<color=%s>%d</color>", MAIL_COUNT_LIMIT < slot0_1.proxy.totalExist and COLOR_RED or COLOR_WHITE, slot0_1.proxy.totalExist, "#181E32", MAIL_COUNT_LIMIT)
		end,
		important = function ()
			return slot0_1.proxy.importantIds, string.format("<color=#FFFFFF>%d</color>", #slot0_1.proxy.importantIds)
		end,
		rare = function ()
			return slot0_1.proxy.rareIds, string.format("<color=#FFFFFF>%d</color>", #slot0_1.proxy.rareIds)
		end,
		collection = function ()
			return slot0_1.proxy.collectionIds, string.format("<color=#FFFFFF>%d</color>/%d", #slot0_1.proxy.collectionIds, getProxy(PlayerProxy):getRawData():getConfig("max_markmail"))
		end
	})

	if slot1 == "collection" then
		slot0_1.filterMails = slot0_1.proxy:GetCollectionMails(slot3)

		if slot0_1.collectionFilterStr then
			slot0_1.filterMails = underscore.filter(slot0_1.filterMails, function (slot0)
				return slot0:IsMatchKey(slot0_1.collectionFilterStr)
			end)
		end

		slot8 = {
			function (slot0)
				return (slot0_1.collectionSortToggle and 1 or -1) * slot0.date
			end,
			function (slot0)
				return (slot0_1.collectionSortToggle and 1 or -1) * slot0.id
			end
		}

		table.sort(slot0_1.filterMails, CompareFuncs(slot8))
	elseif slot1 == "all" then
		slot5 = slot0_1.proxy
		slot0_1.filterMails = slot5:GetMails(slot3)
		slot8 = {
			function (slot0)
				return -slot0.id
			end
		}

		table.sort(slot0_1.filterMails, CompareFuncs(slot8))

		for slot8 = #slot3 + 1, slot0_1.proxy.totalExist do
			table.insert(slot0_1.filterMails, {
				id = 0
			})
		end
	else
		slot5 = slot0_1.proxy
		slot0_1.filterMails = slot5:GetMails(slot3)
		slot8 = {
			function (slot0)
				return -slot0.id
			end
		}

		table.sort(slot0_1.filterMails, CompareFuncs(slot8))
	end

	if slot0_1.mailToggle == "all" and #slot0_1.proxy.ids < slot0_1.proxy.totalExist and #slot0_1.proxy.ids < SINGLE_MAIL_REQUIRE_SIZE then
		slot0_1.inRequire = true

		slot0_1:emit(MailMediator.ON_REQUIRE, "next", function ()
			if slot0_1.mailToggle == "all" then
				slot0_1:UpdateMailList(slot0_1.mailToggle)
			end

			slot0_1.inRequire = nil
		end)
	elseif #slot0_1.filterMails == 0 then
		setActive(slot0_1.rtMailLeft, false)
		setActive(slot0_1.rtMailRight, false)
		setActive(slot0_1.rtMailEmpty, true)

		if slot0_1.mailToggle == "collection" then
			setText(slot0_1.rtMailEmpty:Find("Text"), i18n("emptymarkroom_tip_mailboxui"))
			setText(slot0_1.rtMailEmpty:Find("Text_en"), i18n("emptymarkroom_tip_mailboxui_en"))
		else
			setText(slot0_1.rtMailEmpty:Find("Text"), i18n("empty_tip_mailboxui"))
			setText(slot0_1.rtMailEmpty:Find("Text_en"), i18n("empty_tip_mailboxui_en"))
		end
	else
		setActive(slot0_1.rtMailLeft, true)
		setActive(slot0_1.rtMailRight, true)
		setActive(slot0_1.rtMailEmpty, false)

		if not slot0_1.selectMailId then
			slot0_1:UpdateMailContent(slot0_1.filterMails[1])
		end

		slot0_1.lsrMailList:SetTotalCount(#slot0_1.filterMails, slot2 or -1)
		setText(slot0_1.rtMailCount, slot4)
		setActive(slot0_1.rtBtnLeftManager, slot0_1.mailToggle == "all")
		setActive(slot0_1.rtBtnLeftMoveAll, slot0_1.mailToggle == "important")
		setActive(slot0_1.rtBtnLeftDeleteCollection, slot0_1.mailToggle == "collection")
		setActive(slot0_1.rtBtnLeftDeleteAll, slot0_1.mailToggle == "all" or slot0_1.mailToggle == "rare")
		setActive(slot0_1.rtBtnLeftGetAll, slot0_1.mailToggle == "important" or slot0_1.mailToggle == "rare")
	end
end

slot0_0.UpdateMailTpl = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.mailTplDic[slot1.id]

	if not slot2 then
		return
	end

	slot3 = slot2:Find("content")

	setActive(slot3:Find("icon/no_attachment"), #slot1.attachments == 0)
	setActive(slot3:Find("icon/IconTpl"), #slot1.attachments > 0)

	if #slot1.attachments > 0 then
		updateDrop(slot3:Find("icon/IconTpl"), slot1.attachments[1])
	end

	setText(slot3:Find("info/title/Text"), shortenString(slot1.title, 10))
	setActive(slot3:Find("info/title/mark"), slot1.importantFlag and slot0.mailToggle ~= "collection")
	setText(slot3:Find("info/time/Text"), os.date("%Y-%m-%d", slot1.date))
	setActive(slot3:Find("info/time/out_time"), false)
	setActive(slot2:Find("got_mark"), slot0.mailToggle ~= "collection" and (#slot1.attachments > 0 and slot1.attachFlag))
	setText(slot2:Find("got_mark/got_text"), i18n("mail_reward_got"))
	triggerToggle(slot2, slot0.selectMailId == slot1.id)

	slot5 = slot1.readFlag or slot0.mailToggle == "collection"

	setActive(slot2:Find("hasread_bg"), slot5)
	setActive(slot2:Find("noread_bg"), not slot5)

	slot6 = SummerFeastScene.TransformColor(slot5 and "FFFFFF" or "181E32")

	setTextColor(slot3:Find("info/title/Text"), slot6)
	setTextColor(slot3:Find("info/time/Text"), slot6)
end

slot0_0.UpdateMailContent = function(slot0_1, slot1_1)
	local slot3, slot4, slot5
	eachChild(slot0_1.rtMailRight, function (slot0)
		setActive(slot0, tobool(slot1_1))
	end)

	if not slot1_1 then
		slot0_1.selectMailId = nil

		return
	end

	slot0_1.selectMailId = slot1_1.id

	changeToScrollText(slot0_1.rtMailRight:Find("main/title/info/Text"), i18n2(slot1_1.title))
	setText(slot0_1.rtMailRight:Find("main/from/Text"), slot1_1.sender)
	setText(slot0_1.rtMailRight:Find("main/time/Text"), os.date("%Y-%m-%d", slot1_1.date))
	setText(slot0_1.rtMailRight:Find("main/view/content/text/Text"), slot1_1.content)
	setActive(slot0_1.rtMailRight:Find("main/title/matter"), slot0_1.mailToggle ~= "collection")

	if slot0_1.mailToggle ~= "collection" then
		onToggle(slot0_1, slot0_1.rtMailRight:Find("main/title/matter"), function (slot0)
			if slot0 ~= slot1_1.importantFlag then
				slot0_1:emit(MailMediator.ON_OPERATION, {
					cmd = slot0 and "important" or "unimportant",
					filter = {
						type = "ids",
						list = {
							slot1_1.id
						}
					}
				})
			end
		end, SFX_CONFIRM)
		triggerToggle(slot0_1.rtMailRight:Find("main/title/matter"), slot1_1.importantFlag)
	end

	slot3 = slot0_1.rtMailRight:Find("main/view/content/attachment")

	setText(slot3:Find("got/Text"), i18n("main_mailLayer_attachTaken"))
	setActive(slot3, #slot1_1.attachments > 0)

	if #slot1_1.attachments > 0 then
		slot4 = slot3:Find("content")

		UIItemList.StaticAlign(slot4, slot4:Find("IconTpl"), #slot1_1.attachments, function (slot0, slot1, slot2)
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				local slot3_2
				slot3_2 = slot1_1.attachments[slot1]

				updateDrop(slot2, slot3_2)
				onButton(slot0_1, slot2, function ()
					slot0_1:emit(slot0_0.ON_DROP, slot3_2)
				end, SFX_PANEL)
			end
		end)

		slot5 = slot0_1.mailToggle == "collection" or slot1_1.attachFlag

		setCanvasGroupAlpha(slot4, slot5 and 0.5 or 1)
		setActive(slot3:Find("got"), slot5)
	end

	setActive(slot0_1.rtBtnRightMove, slot0_1.mailToggle ~= "collection")
	setActive(slot0_1.rtBtnRightGet, slot0_1.mailToggle ~= "collection" and not slot1_1.attachFlag)
	setActive(slot0_1.rtBtnRightDelte, slot0_1.mailToggle ~= "collection" and slot1_1.attachFlag)

	if slot0_1.mailToggle ~= "collection" and not slot1_1.readFlag then
		slot0_1:emit(MailMediator.ON_OPERATION, {
			ignoreTips = true,
			cmd = "read",
			filter = {
				type = "ids",
				list = {
					slot1_1.id
				}
			}
		})
	end
end

slot0_0.UpdateOperationDeal = function(slot0_1, slot1, slot2, slot3)
	local slot4
	if #slot2 == 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("mail_manage_3"))
	elseif not slot3 then
		slot4 = switch(slot1, {
			delete = function ()
				return i18n("main_mailMediator_mailDelete")
			end,
			attachment = function ()
				return i18n("main_mailMediator_attachTaken")
			end,
			read = function ()
				return i18n("main_mailMediator_mailread")
			end,
			move = function ()
				return i18n("main_mailMediator_mailmove")
			end
		})

		if slot4 then
			pg.TipsMgr.GetInstance():ShowTips(slot4)
		end
	end

	slot4 = {}

	for slot8, slot9 in ipairs(slot2) do
		slot4[slot9] = true
	end

	slot0_1:UpdateMailList(slot0_1.mailToggle)

	if slot4[slot0_1.selectMailId] then
		slot0_1:UpdateMailContent(underscore.detect(slot0_1.filterMails, function (slot0)
			return slot0.id == slot0_1.selectMailId
		end))
	end
end

slot0_0.UpdateCollectionDelete = function(slot0, slot1)
	slot0:UpdateMailList(slot0.mailToggle)

	if slot0.selectMailId == slot1 then
		slot0:UpdateMailContent(nil)
	end
end

slot0_0.UpdateStore = function(slot0_1)
	local slot1, slot2, slot4, slot10, slot13, slot14, slot15, slot16, slot20, slot3_1, slot5_1, slot6_1
	slot0_1.withdrawal = {
		gold = 0,
		oil = 0
	}
	slot1 = getProxy(PlayerProxy)
	slot1 = slot1:getRawData()
	slot2 = pg.mail_storeroom[slot1.mailStoreLevel]
	slot4 = slot0_1.rtStore

	setText(slot4:Find("gold/Text/count"), string.format("%d/%d", slot1:getResource(PlayerConst.ResStoreGold), slot2.gold_store))

	slot3_1 = slot1:IsStoreLevelMax()
	slot4 = slot0_1.rtStore
	slot4 = slot4:Find("bottom/btn_extend")

	SetActive(slot4, not slot3_1)
	onButton(slot0_1, slot4, function ()
		if slot3_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("mail_storeroom_noextend"))
		else
			slot0_1.storeUpgradeSubView:ExecuteAction("Show")
		end
	end, SFX_PANEL)

	slot5_1 = slot0_1.rtStore
	slot5_1 = slot5_1:Find("bottom/btn_get")

	onButton(slot0_1, slot5_1, function ()
		seriesAsync({
			function (slot0)
				slot0_1:ShowDoubleConfiremationMsgBox({
					type = MailProxy.MailMessageBoxType.RewardStoreroom,
					content = slot0_1.withdrawal,
					onYes = slot0
				})
			end
		}, function ()
			slot0_1:emit(MailMediator.ON_WITHDRAWAL, slot0_1.withdrawal)
		end)
	end, SFX_CONFIRM)

	slot6_1 = function()
		local slot0
		slot0 = slot0_1.withdrawal.oil ~= 0 or slot0_1.withdrawal.gold ~= 0

		setButtonEnabled(slot5_1, slot0)
		setGray(slot5_1, not slot0)
	end

	slot6_1()

	slot10 = PlayerConst.ResStoreGold

	for slot10, slot11 in pairs({
		{
			"oil",
			PlayerConst.ResOil,
			PlayerConst.ResStoreOil,
			"#0173FF",
			"max_oil"
		},
		{
			"gold",
			PlayerConst.ResGold,
			slot10,
			"#FF9C01",
			"max_gold"
		}
	}) do
		local slot12_1, slot18_1, slot19_1, slot21_1
		slot12_1, slot13, slot14, slot15, slot16 = unpack(slot11)
		slot18_1 = math.max(pg.gameset[slot16].key_value - slot1:getResource(slot13), 0)
		slot19_1 = slot1:getResource(slot14)
		slot21_1 = slot0_1.rtStore

		setText(slot21_1:Find(slot12_1 .. "/tips"), i18n("mail_reward_tips"))

		slot21_1 = slot0_1.rtStore

		setText(slot21_1:Find(slot12_1 .. "/Text/count"), string.format("<color=%s>%d</color>/%d", slot15, slot19_1, slot2[slot12_1 .. "_store"]))

		slot20 = slot0_1.rtStore
		slot20 = slot20:Find(slot12_1 .. "/calc")
		slot21_1 = slot20:Find("count/count")

		setText(slot21_1:Find("tip"), i18n("mail_storeroom_resourcetaken"))
		setInputText(slot21_1, slot0_1.withdrawal[slot12_1])
		onInputEndEdit(slot0_1, slot21_1, function ()
			local slot0, slot1
			slot0 = getInputText(slot21_1)

			if slot0 == "" or slot0 == nil then
				slot0 = 0
			end

			slot1 = math.clamp(tonumber(slot0), 0, slot19_1)

			if slot18_1 <= slot1 then
				slot1 = slot18_1

				pg.TipsMgr.GetInstance():ShowTips(i18n("resource_max_tip_storeroom"))
			end

			if slot0_1.withdrawal[slot12_1] ~= slot1 then
				slot0_1.withdrawal[slot12_1] = slot1

				slot6_1()
			end

			setInputText(slot21_1, slot0_1.withdrawal[slot12_1])
		end)
		pressPersistTrigger(slot20:Find("count/left"), 0.5, function (slot0)
			if slot0_1.withdrawal[slot12_1] == 0 then
				slot0()

				return
			end

			slot0_1.withdrawal[slot12_1] = math.max(slot0_1.withdrawal[slot12_1] - 100, 0)

			setInputText(slot21_1, slot0_1.withdrawal[slot12_1])

			if slot0_1.withdrawal[slot12_1] == 0 then
				slot6_1()
			end
		end, nil, true, true, 0.15, SFX_PANEL)
		pressPersistTrigger(slot20:Find("count/right"), 0.5, function (slot0)
			local slot1
			if slot18_1 <= slot0_1.withdrawal[slot12_1] then
				pg.TipsMgr.GetInstance():ShowTips(i18n("resource_max_tip_storeroom"))
				slot0()

				return
			end

			if slot0_1.withdrawal[slot12_1] == slot19_1 then
				return
			end

			slot1 = slot0_1.withdrawal[slot12_1]
			slot0_1.withdrawal[slot12_1] = math.min(slot0_1.withdrawal[slot12_1] + 100, slot19_1)

			if slot18_1 <= slot0_1.withdrawal[slot12_1] then
				slot0_1.withdrawal[slot12_1] = slot18_1

				pg.TipsMgr.GetInstance():ShowTips(i18n("resource_max_tip_storeroom"))
			end

			setInputText(slot21_1, slot0_1.withdrawal[slot12_1])

			if slot1 == 0 then
				slot6_1()
			end
		end, nil, true, true, 0.15, SFX_PANEL)
		onButton(slot0_1, slot20:Find("max"), function ()
			slot0_1.withdrawal[slot12_1] = getProxy(PlayerProxy):getRawData():ResLack(slot12_1, slot19_1)

			if slot18_1 <= slot0_1.withdrawal[slot12_1] then
				slot0_1.withdrawal[slot12_1] = slot18_1

				pg.TipsMgr.GetInstance():ShowTips(i18n("resource_max_tip_storeroom"))
			end

			setInputText(slot21_1, slot0_1.withdrawal[slot12_1])
			slot6_1()
		end, SFX_PANEL)
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.mailMgrSubView:isShowing() then
		slot0.mailMgrSubView:Hide()
	elseif slot0.storeUpgradeSubView:isShowing() then
		slot0.storeUpgradeSubView:Hide()
	elseif slot0.mailConfirmationSubView:isShowing() then
		slot0.mailConfirmationSubView:Hide()
	elseif slot0.mailOverflowWindowSubView:isShowing() then
		slot0.mailOverflowWindowSubView:Hide()
	elseif slot0.mailStoreroomRewardSubView:isShowing() then
		slot0.mailStoreroomRewardSubView:Hide()
	elseif slot0.mailReDropWindowSubView:isShowing() then
		slot0.mailReDropWindowSubView:Hide()
	else
		triggerButton(slot0.rtAdapt:Find("CommonTitleAndBack/back_btn"))
	end
end

slot0_0.willExit = function(slot0)
	slot0.mailMgrSubView:Destroy()
	slot0.storeUpgradeSubView:Destroy()
	slot0.mailConfirmationSubView:Destroy()
	slot0.mailOverflowWindowSubView:Destroy()
	slot0.mailStoreroomRewardSubView:Destroy()
	slot0.mailReDropWindowSubView:Destroy()
end

slot0_0.ShowDoubleConfiremationMsgBox = function(slot0, slot1)
	if slot1.type == MailProxy.MailMessageBoxType.OverflowConfirm then
		slot0.mailOverflowWindowSubView:ExecuteAction("Show", slot1)
	elseif slot1.type == MailProxy.MailMessageBoxType.RewardStoreroom then
		slot0.mailStoreroomRewardSubView:ExecuteAction("Show", slot1)
	elseif slot1.type == MailProxy.MailMessageBoxType.ReDropConfirm then
		slot0.mailReDropWindowSubView:ExecuteAction("Show", slot1)
	else
		slot0.mailConfirmationSubView:ExecuteAction("Show", slot1)
	end
end

slot0_0.InitResBar = function(slot0)
	slot0.resBar = slot0._tf:Find("adapt/top/res")
	slot0.goldMax = slot0.resBar:Find("gold/max"):GetComponent(typeof(Text))
	slot0.goldValue = slot0.resBar:Find("gold/Text"):GetComponent(typeof(Text))
	slot0.oilMax = slot0.resBar:Find("oil/max"):GetComponent(typeof(Text))
	slot0.oilValue = slot0.resBar:Find("oil/Text"):GetComponent(typeof(Text))
	slot0.gemValue = slot0.resBar:Find("gem/Text"):GetComponent(typeof(Text))

	onButton(slot0, slot0.resBar:Find("gold"), function ()
		pg.playerResUI:ClickGold()
	end, SFX_PANEL)
	onButton(slot0, slot0.resBar:Find("oil"), function ()
		pg.playerResUI:ClickOil()
	end, SFX_PANEL)
	onButton(slot0, slot0.resBar:Find("gem"), function ()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
	slot0:UpdateRes()
end

slot0_0.UpdateRes = function(slot0)
	PlayerResUI.StaticFlush(getProxy(PlayerProxy):getRawData(), slot0.goldMax, slot0.goldValue, slot0.oilMax, slot0.oilValue, slot0.gemValue)
end

return slot0_0
