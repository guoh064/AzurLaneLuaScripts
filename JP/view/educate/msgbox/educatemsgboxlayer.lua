local slot0_0, slot1_0, slot2_0
slot0_0 = class("EducateMsgBoxLayer", import("..base.EducateBaseUI"))
slot0_0.TYPE_NORMAL = 1
slot0_0.TYPE_SINGLE_ITEM = 2
slot1_0 = {
	[slot0_0.TYPE_NORMAL] = Vector2(924, 616),
	[slot0_0.TYPE_SINGLE_ITEM] = Vector2(1060, 628)
}
slot2_0 = {
	[slot0_0.TYPE_NORMAL] = i18n("child_msg_title_tip"),
	[slot0_0.TYPE_SINGLE_ITEM] = i18n("child_msg_title_detail")
}

slot0_0.getUIName = function(slot0)
	return "EducateMsgBoxUI"
end

slot0_0.init = function(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf, {
		groupDelta = 3
	})

	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1._window = slot0_1._tf:Find("anim_root/window")

	setActive(slot0_1._window, true)

	slot0_1._top = slot0_1._window:Find("top")
	slot0_1._titleText = slot0_1._top:Find("title")
	slot0_1._closeBtn = slot0_1._top:Find("btnBack")
	slot0_1._msgPanel = slot0_1._window:Find("msg_panel")
	slot0_1.contentText = slot0_1._msgPanel:Find("content"):GetComponent("RichText")

	slot0_1.contentText:AddSprite("gold", slot0_1._tf:Find("res/gold"):GetComponent(typeof(Image)).sprite)

	slot0_1._sigleItemPanel = slot0_1._window:Find("single_item_panel")
	slot0_1.singleItemTF = slot0_1._sigleItemPanel:Find("item")
	slot0_1.singleItemOwn = slot0_1._sigleItemPanel:Find("own")
	slot0_1.singleItemName = slot0_1._sigleItemPanel:Find("display_panel/name")
	slot0_1.singleItemDesc = slot0_1._sigleItemPanel:Find("display_panel/desc/Text")
	slot0_1._noBtn = slot0_1._window:Find("button_container/no")

	setText(slot0_1._noBtn:Find("pic"), i18n("word_cancel"))

	slot0_1._yesBtn = slot0_1._window:Find("button_container/yes")

	setText(slot0_1._yesBtn:Find("pic"), i18n("word_ok"))
end

slot0_0.didEnter = function(slot0)
	slot0:ShowMsgBox(slot0.contextData)
end

slot0_0.ShowMsgBox = function(slot0, slot1)
	slot0:commonSetting(slot1)
	slot0:showByType(slot1)
end

slot0_0.commonSetting = function(slot0_1, slot1)
	local slot2, slot6_1, slot7_1, slot8_1
	slot0_1.settings = slot1
	slot2 = slot0_1.settings.type
	slot2 = slot2 or slot0_0.TYPE_NORMAL
	slot0_1._window.sizeDelta = slot1_0[slot2]

	setText(slot0_1._titleText, slot2_0[slot2])
	setActive(slot0_1._msgPanel, false)
	setActive(slot0_1._sigleItemPanel, false)

	slot6_1 = slot0_1.settings.onYes
	slot6_1 = slot6_1 or function ()
	end
	slot7_1 = slot0_1.settings.onNo
	slot7_1 = slot7_1 or function ()
	end
	slot8_1 = slot0_1.settings.onClose
	slot8_1 = slot8_1 or function ()
	end

	setActive(slot0_1._noBtn, not (slot0_1.settings.hideNo or false))
	onButton(slot0_1, slot0_1._noBtn, function ()
		if slot7_1 then
			slot7_1()
		end

		slot0_1:_close()
	end, SFX_CANCEL)
	setActive(slot0_1._yesBtn, not (slot0_1.settings.hideYes or false))
	onButton(slot0_1, slot0_1._yesBtn, function ()
		if slot6_1 then
			slot6_1()
		end

		slot0_1:_close()
	end, SFX_CANCEL)
	setActive(slot0_1._closeBtn, not (slot0_1.settings.hideClose or false))
	onButton(slot0_1, slot0_1._closeBtn, function ()
		if slot8_1 then
			slot8_1()
		else
			slot7_1()
		end

		slot0_1:_close()
	end, SFX_CANCEL)
	onButton(slot0_1, tf(slot0_1._go):Find("anim_root/bg"), function ()
		if slot8_1 then
			slot8_1()
		else
			slot7_1()
		end

		slot0_1:_close()
	end, SFX_CANCEL)
end

slot0_0.showByType = function(slot0_1, slot1)
	switch(slot0_1.settings.type or slot0_0.TYPE_NORMAL, {
		[slot0_0.TYPE_NORMAL] = function ()
			slot0_1:showNormalMsgBox()
		end,
		[slot0_0.TYPE_SINGLE_ITEM] = function ()
			slot0_1:showSingleItemBox()
		end
	})
end

slot0_0.showNormalMsgBox = function(slot0)
	setActive(slot0._msgPanel, true)

	slot0.contentText.text = slot0.settings.content or ""
end

slot0_0.showSingleItemBox = function(slot0)
	local slot1
	setActive(slot0._sigleItemPanel, true)
	setActive(slot0._noBtn, false)
	EducateHelper.UpdateDropShow(slot0.singleItemTF, slot0.settings.drop)

	slot1 = EducateHelper.GetDropConfig(slot0.settings.drop)

	setText(slot0.singleItemName, slot1.name or "")

	if slot0.settings.drop.type == EducateConst.DROP_TYPE_RES and slot1.id == EducateChar.RES_MOOD_ID then
		setText(slot0.singleItemDesc, slot0:getMoodDesc(slot1.desc))
	else
		setText(slot0.singleItemDesc, slot1.desc or slot1.name or "")
	end

	if slot0.settings.drop.type == EducateConst.DROP_TYPE_ITEM then
		setText(slot0.singleItemOwn, i18n("child_msg_owned", getProxy(EducateProxy):GetItemCntById(slot1.id)))
		setActive(slot0.singleItemOwn, true)
	else
		setActive(slot0.singleItemOwn, false)
	end
end

slot0_0.getMoodDesc = function(slot0, slot1)
	return string.gsub(slot1, "$1", i18n("child_mood_desc" .. getProxy(EducateProxy):GetCharData():GetMoodStage()))
end

slot0_0._close = function(slot0)
	slot0.anim:Play("anim_educate_MsgBox_out")
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.contextData.onExit then
		slot0.contextData.onExit()
	end
end

return slot0_0
