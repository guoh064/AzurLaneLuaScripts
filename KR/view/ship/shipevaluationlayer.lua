local slot0_0, slot1_0
slot0_0 = class("ShipEvaluationLayer", import("..base.BaseUI"))
slot0_0.EVENT_LIKE = "event like"
slot0_0.EVENT_EVA = "event eva"
slot0_0.EVENT_ZAN = "event zan"
slot0_0.EVENT_IMPEACH = "event impeach"

slot0_0.getUIName = function(slot0)
	return "EvaluationUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot4, slot5, slot6
	slot1 = {
		"shipyardicon/unknown",
		"shiptype",
		"shipframe"
	}
	slot2 = slot0.contextData
	slot4 = slot2.showTrans
	slot5 = getProxy(CollectionProxy):getShipGroup(slot2.groupId)
	slot6 = slot5:getPainting(slot4)

	table.insert(slot1, "bg/star_level_card_" .. slot5:rarity2bgPrint(slot4))
	table.insertto(slot1, ResPathSupport.GetPaintingShipYardIconListByPaintingName(slot6))

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0)
	slot0.mainPanel = slot0._tf:Find("mainPanel")
	slot0.head = slot0.mainPanel:Find("bg/left_panel/ship_tpl")
	slot0.labelHeart = slot0.mainPanel:Find("bg/left_panel/evaluation_count/heart")
	slot0.labelEva = slot0.mainPanel:Find("bg/left_panel/evaluation_count/count")
	slot0.btnLike = slot0.mainPanel:Find("bg/left_panel/btnLike")
	slot0.btnEva = slot0.mainPanel:Find("bg/bottom_panel/send_btn")
	slot0.input = slot0.mainPanel:Find("bg/bottom_panel/Input")
	slot0.inputText = slot0.input:Find("Text")
	slot0.list = slot0.mainPanel:Find("bg/right_panel/list")
	slot0.hotContent = slot0.list:Find("content/hots")
	slot0.commonContent = slot0.list:Find("content/commons")
	slot0.hotTpl = slot0.list:Find("content/hot_tpl")
	slot0.commonTpl = slot0.list:Find("content/commom_tpl")
	slot0.iconType = findTF(slot0.head, "content/main_bg/type_mask/type_icon"):GetComponent(typeof(Image))
	slot0.imageBg = findTF(slot0.head, "content/icon_bg"):GetComponent(typeof(Image))
	slot0.imageFrame = findTF(slot0.head, "content/main_bg/frame")
	slot0.iconShip = findTF(slot0.head, "content/icon"):GetComponent(typeof(Image))
	slot0.labelName = findTF(slot0.head, "content/main_bg/name_mask/name"):GetComponent(typeof(Text))
	slot0.scrollText = findTF(slot0.head, "content/main_bg/name_mask/name"):GetComponent(typeof(ScrollText))
	slot0.stars = findTF(slot0.head, "content/main_bg/stars")
	slot0.star = findTF(slot0.stars, "tpl")
	slot0.bg = slot0._tf:Find("BG")
	slot0.btnHelp = slot0._tf:Find("mainPanel/bg/top_panel/title/help")

	setActive(slot0.btnHelp, getProxy(PlayerProxy):getRawData():IsOpenShipEvaluationImpeach())
	slot0:initImpeachPanel()
	setActive(slot0.mainPanel, true)
	setActive(slot0.impackPanel, false)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.impackPanel) then
		setActive(slot0.mainPanel, true)
		setActive(slot0.impackPanel, false)
	else
		slot0:closeView()
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("mainPanel/bg/top_panel/btnBack"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("report_sent_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnLike, function ()
		slot0_1:emit(slot0_0.EVENT_LIKE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnEva, function ()
		local slot0
		slot0 = getInputText(slot0_1.input)

		if string.len(slot0) > 0 then
			setInputText(slot0_1.input, "")
			slot0_1:emit(slot0_0.EVENT_EVA, slot0)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("eva_comment_send_null"))
		end
	end, SFX_PANEL)
	onInputChanged(slot0_1, slot0_1.input, function ()
		local slot0, slot1, slot2
		slot0 = getInputText(slot0_1.input)
		slot1, slot2 = nil

		if string.len(slot0) > 0 then
			if CollectionProxy.MAX_DAILY_EVA_COUNT <= slot0_1.shipGroup.evaluation.ievaCount then
				slot1 = true
				slot2 = i18n("eva_count_limit")
			elseif wordVer(slot0) > 0 then
				slot1 = true
				slot2 = i18n("invalidate_evaluation")
			end
		end

		if slot1 then
			setTextColor(slot0_1.inputText, Color.red)
			setButtonEnabled(slot0_1.btnEva, false)
			pg.TipsMgr.GetInstance():ShowTips(slot2)
		else
			setTextColor(slot0_1.inputText, Color.white)
			setButtonEnabled(slot0_1.btnEva, true)
		end
	end)
end

slot0_0.setShipGroup = function(slot0, slot1)
	slot0.shipGroup = slot1
end

slot0_0.setShowTrans = function(slot0, slot1)
	slot0.showTrans = slot1
end

slot0_0.flushAll = function(slot0)
	slot0:flushShip()
	slot0:flushHeart()
	slot0:flushEva()
end

slot0_0.flushShip = function(slot0)
	local slot1, slot2, slot4, slot6
	slot1 = slot0.shipGroup.shipConfig
	slot2 = slot0.shipGroup:getPainting(slot0.showTrans)
	slot3 = slot0.shipGroup:rarity2bgPrint(slot0.showTrans)

	setShipCardFrame(slot0.imageFrame, slot3, nil)
	GetImageSpriteFromAtlasAsync("bg/star_level_card_" .. slot3, "", slot0.imageBg)

	slot0.iconShip.sprite = GetSpriteFromAtlas("shipYardIcon/unknown", "")

	LoadImageSpriteAsync("shipYardIcon/" .. slot2, slot0.iconShip)

	slot0.labelName.text = slot0.shipGroup:getName(slot0.showTrans)

	if slot0.scrollText then
		slot0.scrollText:SetText(slot0.shipGroup:getName(slot0.showTrans))
	end

	slot4 = GetSpriteFromAtlas("shiptype", shipType2print(slot0.shipGroup:getShipType(slot0.showTrans)))

	if not slot4 then
		warning("找不到船形, shipConfigId: " .. slot1.id)
	end

	slot0.iconType.sprite = slot4
	slot6 = slot0.stars.childCount

	for slot10 = slot6, pg.ship_data_template[slot1.id].star_max - 1 do
		slot11 = cloneTplTo(slot0.star, slot0.stars)
	end
end

slot0_0.flushHeart = function(slot0)
	setButtonEnabled(slot0.btnLike, not slot0.shipGroup.iheart)
	setText(slot0.labelHeart, slot0.shipGroup.evaluation.hearts)
end

slot0_0.flushEva = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot7, slot8, slot9, slot10, slot12
	slot1 = slot0_1.shipGroup.evaluation

	setText(slot0_1.labelEva, slot1.evaCount)

	slot2 = slot1.evas

	for slot6 = 1, slot0_1.hotContent.childCount do
		slot7 = go(slot0_1.hotContent:GetChild(slot6 - 1))

		if slot7.name ~= "tag" then
			Destroy(slot7)
		end
	end

	for slot6 = 1, slot0_1.commonContent.childCount do
		slot7 = go(slot0_1.commonContent:GetChild(slot6 - 1))

		if slot7.name ~= "tag" then
			Destroy(slot7)
		end
	end

	slot3 = getProxy(PlayerProxy):getRawData():IsOpenShipEvaluationImpeach()

	for slot7 = 1, #slot2 do
		local slot9_1, slot13_1
		slot8 = nil
		slot9_1 = slot2[slot7]
		slot8 = (not slot9_1.hot or cloneTplTo(slot0_1.hotTpl, slot0_1.hotContent)) and cloneTplTo(slot0_1.commonTpl, slot0_1.commonContent)
		slot10 = slot8:Find("bg/evaluation"):GetComponent(typeof(Text))
		slot12 = slot8:Find("bg/zan_bg/Text")

		setText(slot8:Find("bg/name"), slot9_1.nick_name .. ":")
		setText(slot12, slot9_1.good_count - slot9_1.bad_count)

		slot10.supportRichText = false
		slot10.text = slot9_1.context

		slot13_1 = function(slot0)
			if not slot9_1.izan then
				slot0_1:emit(slot0_0.EVENT_ZAN, slot9_1.id, slot0)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("zan_ship_eva_error_7"))
			end
		end

		onButton(slot0_1, slot8:Find("bg/zan_bg/up"), function ()
			slot13_1(0)
		end, SFX_PANEL)
		onButton(slot0_1, slot8:Find("bg/zan_bg/down"), function ()
			slot13_1(1)
		end, SFX_PANEL)
		onButton(slot0_1, slot8:Find("bg/zan_bg/impeach"), function ()
			slot0_1:openImpeachPanel(slot9_1.id)
		end, SFX_PANEL)
		SetActive(slot8:Find("bg/zan_bg/down"), not defaultValue(LOCK_DOWNVOTE, true))
		setActive(slot8:Find("bg/zan_bg/impeach"), slot3)
	end

	slot4 = 1

	for slot8 = 1, slot0_1.hotContent.childCount do
		slot9 = slot0_1.hotContent:GetChild(slot8 - 1)

		if go(slot9).name ~= "tag" then
			setActive(slot9:Find("print1"), slot4 % 2 ~= 0)
			setActive(slot9:Find("print2"), slot4 % 2 == 0)

			slot4 = slot4 + 1
		end
	end

	setActive(slot0_1.hotContent:Find("tag"), slot0_1.hotContent.childCount > 1)
	setActive(slot0_1.commonContent:Find("tag"), slot0_1.commonContent.childCount > 1)
	slot0_1.hotContent:Find("tag"):SetAsLastSibling()
	slot0_1.commonContent:Find("tag"):SetAsLastSibling()
end

slot1_0 = 3

slot0_0.initImpeachPanel = function(slot0_1)
	local slot2, slot6, slot1_1, slot3_1
	slot1_1 = slot0_1._tf
	slot0_1.impackPanel = slot1_1:Find("impeachPanel")
	slot2 = slot0_1.impackPanel

	setText(slot2:Find("window/top/bg/impeach/title"), i18n("report_sent_title"))

	slot3_1 = slot0_1.impackPanel

	onButton(slot0_1, slot3_1:Find("window/top/btnBack"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)

	slot1_1 = slot0_1.impackPanel
	slot1_1 = slot1_1:Find("window/msg_panel/content")

	setText(slot1_1:Find("title"), i18n("report_sent_desc"))

	slot2 = UIItemList.New(slot1_1:Find("options"), slot1_1:Find("options/tpl"))

	slot2:make(function (slot0, slot1_2, slot2)
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			setText(slot2:Find("Text"), i18n("report_type_" .. slot1_2))
			setText(slot2:Find("Text_2"), i18n("report_type_" .. slot1_2 .. "_1"))
			onToggle(slot0_1, slot2, function (slot0)
				slot0_1.impeachOption = slot1_2
			end)
		end
	end)
	slot2:align(slot1_0)
	setText(slot1_1:Find("other/field/Text"), i18n("report_type_other"))
	setText(slot1_1:Find("other/field/input/Placeholder"), i18n("report_type_other_1"))
	onToggle(slot0_1, slot1_1:Find("other"), function (slot0)
		slot0_1.impeachOption = "other"

		setActive(slot1_1:Find("other/field/input"), slot0)
	end)

	slot3_1 = slot1_1:Find("other/field/input")

	onInputChanged(slot0_1, slot3_1, function ()
		Canvas.ForceUpdateCanvases()
	end)

	slot6 = slot0_1.impackPanel

	onButton(slot0_1, slot6:Find("window/button_container/button"), function ()
		local slot0
		if slot0_1.impeachOption == "other" then
			slot0 = getInputText(slot3_1)

			if string.len(slot0) > 0 then
				slot0_1:emit(slot0_0.EVENT_IMPEACH, slot0_1.targetEvaId, i18n("report_type_other") .. ":" .. slot0)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("report_type_other_2"))

				return
			end
		else
			slot0_1:emit(slot0_0.EVENT_IMPEACH, slot0_1.targetEvaId, i18n("report_type_" .. slot0_1.impeachOption))
		end

		slot0_1:onBackPressed()
	end, SFX_CONFIRM)
end

slot0_0.openImpeachPanel = function(slot0, slot1)
	slot0.targetEvaId = slot1

	setActive(slot0.mainPanel, false)
	setActive(slot0.impackPanel, true)
	triggerToggle(slot0.impackPanel:Find("window/msg_panel/content/other"), true)
	triggerToggle(slot0.impackPanel:Find("window/msg_panel/content/options/tpl"), true)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
