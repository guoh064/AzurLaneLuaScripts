local slot0_0
slot0_0 = class("ActivityPermanentLayer", import("..base.BaseUI"))

slot0_0.getResource = function(slot0)
	local slot1, slot8
	slot1 = {}

	for slot6, slot7 in ipairs(getProxy(ActivityPermanentProxy):getActivityIdsByType(ActivityPermanentProxy.TYPE_NORMAL_ACTIVITY)) do
		slot8 = pg.activity_task_permanent[slot7]

		table.insert(slot1, "activitybanner/" .. slot8.banner_route)

		if HXSet.isHx() then
			table.insert(slot1, "activitybanner/" .. slot8.banner_route .. "_hx")
		end
	end

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.getUIName = function(slot0)
	return "ActivitySelectUI"
end

slot0_0.onBackPressed = function(slot0)
	slot0:closeView()
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.rtMsgbox) then
		slot0:hideMsgbox()
	else
		slot0_0.super.onBackPressed(slot0)
	end
end

slot0_0.init = function(slot0_1)
	local slot2, slot3, slot4, slot1_1
	slot1_1 = slot0_1._tf
	slot0_1.bg = slot1_1:Find("bg_back")

	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot1_1 = slot0_1._tf
	slot0_1.btnBack = slot1_1:Find("window/inner/top/back")

	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot2 = slot0_1._tf

	setText(slot2:Find("window/inner/top/back/Text"), i18n("activity_permanent_total"))

	slot1_1 = slot0_1._tf
	slot0_1.btnHelp = slot1_1:Find("window/inner/top/help")

	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("activity_permanent_help")
		})
	end, SFX_PANEL)

	slot1_1 = slot0_1._tf
	slot0_1.content = slot1_1:Find("window/inner/content/scroll_rect")
	slot3 = slot0_1.content
	slot0_1.itemList = UIItemList.New(slot0_1.content, slot3:Find("item"))
	slot1_1 = getProxy(ActivityPermanentProxy)
	slot2 = slot0_1.itemList

	slot2:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.ids[slot1]
			slot4 = pg.activity_task_permanent[slot3_2]

			setText(slot2:Find("main/word/Text"), slot4.gametip)
			setText(slot2:Find("main/Image/tip/Text"), slot4.gametip_extra)
			GetImageSpriteFromAtlasAsync("activitybanner/" .. slot4.banner_route, "", slot2:Find("main/Image"))
			onButton(slot0_1, slot2:Find("main"), function ()
				slot0_1:showMsgbox(slot3_2)
			end, SFX_PANEL)

			slot5 = slot2:Find("finish")
			slot6 = GetOrAddComponent(slot5, typeof(CanvasGroup))

			if slot3_2 == slot0_1.contextData.finishId then
				slot0_1.childFinish = slot2
				slot6.alpha = 0
			else
				slot6.alpha = 1
			end

			setText(slot5:Find("Image/Text"), i18n("activity_permanent_finished"))
			setActive(slot5, slot1_1:isActivityFinish(slot3_2))
		end
	end)

	slot2 = slot0_1._tf
	slot0_1.rtMsgbox = slot2:Find("Msgbox")
	slot4 = slot0_1.rtMsgbox

	onButton(slot0_1, slot4:Find("bg"), function ()
		slot0_1:hideMsgbox()
	end, SFX_CANCEL)

	slot4 = slot0_1.rtMsgbox

	onButton(slot0_1, slot4:Find("window/top/btnBack"), function ()
		slot0_1:hideMsgbox()
	end, SFX_CANCEL)

	slot4 = slot0_1.rtMsgbox

	onButton(slot0_1, slot4:Find("window/button_container/custom_button_2"), function ()
		slot0_1:hideMsgbox()
	end, SFX_CANCEL)
end

slot0_0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0.itemList:align(#slot0.ids)

	if slot0.childFinish then
		scrollTo(slot0.content, nil, math.clamp(slot0.childFinish.anchoredPosition.y / (slot0.content.rect.height - slot0.content:GetComponent(typeof(ScrollRect)).viewport.rect.height), 0, 1))
		slot0:doFinishAnim(slot0.childFinish)

		slot0.childFinish = nil
	end

	if PlayerPrefs.GetInt("permanent_select", 0) ~= 1 then
		PlayerPrefs.SetInt("permanent_select", 1)
		triggerButton(slot0.btnHelp)
	end
end

slot0_0.willExit = function(slot0)
	if isActive(slot0.rtMsgbox) then
		slot0:hideMsgbox()
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.ltId then
		LeanTween.cancel(slot0.ltId)

		slot0.ltId = nil
	end
end

slot0_0.setActivitys = function(slot0, slot1)
	local slot2_1
	slot0.ids = slot1
	slot2_1 = getProxy(ActivityPermanentProxy)

	table.sort(slot0.ids, function (slot0, slot1)
		local slot3
		slot3 = slot2_1:isActivityFinish(slot1)

		if slot2_1:isActivityFinish(slot0) == slot3 then
			return slot0 < slot1
		else
			return slot3
		end
	end)
end

slot0_0.doFinishAnim = function(slot0, slot1)
	slot0.ltId = LeanTween.alphaCanvas(GetOrAddComponent(slot1:Find("finish"), typeof(CanvasGroup)), 1, 1).uniqueId
end

slot0_0.showMsgbox = function(slot0_1, slot1_1)
	setText(slot0_1.rtMsgbox:Find("window/button_container/custom_button_1/pic"), i18n("msgbox_text_confirm"))
	setText(slot0_1.rtMsgbox:Find("window/button_container/custom_button_2/pic"), i18n("msgbox_text_cancel"))
	setText(slot0_1.rtMsgbox:Find("window/top/bg/infomation/title"), i18n("words_information"))
	setText(slot0_1.rtMsgbox:Find("window/msg_panel/content"), i18n("activity_permanent_tips1", pg.activity_task_permanent[slot1_1].activity_name))
	setText(slot0_1.rtMsgbox:Find("window/msg_panel/Text"), i18n("activity_permanent_tips4"))
	onButton(slot0_1, slot0_1.rtMsgbox:Find("window/button_container/custom_button_1"), function ()
		slot0_1:hideMsgbox()
		slot0_1:emit(ActivityPermanentMediator.START_SELECT, slot1_1)
	end, SFX_CONFIRM)
	setActive(slot0_1.rtMsgbox, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.rtMsgbox)
end

slot0_0.hideMsgbox = function(slot0)
	setActive(slot0.rtMsgbox, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtMsgbox)
end

return slot0_0
