local slot0_0, slot1_0, slot2_0
slot0_0 = class("NewEducateMsgBoxLayer", import("view.newEducate.base.NewEducateBaseUI"))
slot0_0.TYPE = {
	SHOP = 3,
	RESET = 4,
	BOX = 1,
	ITEM = 2
}
slot1_0 = {
	[slot0_0.TYPE.BOX] = Vector2(924, 616),
	[slot0_0.TYPE.ITEM] = Vector2(1060, 628),
	[slot0_0.TYPE.SHOP] = Vector2(1060, 628),
	[slot0_0.TYPE.RESET] = Vector2(980, 650)
}
slot2_0 = {
	[slot0_0.TYPE.BOX] = i18n("child_msg_title_tip"),
	[slot0_0.TYPE.ITEM] = i18n("child_msg_title_detail"),
	[slot0_0.TYPE.SHOP] = i18n("child_msg_title_detail"),
	[slot0_0.TYPE.RESET] = i18n("child_msg_title_tip")
}

slot0_0.getUIName = function(slot0)
	return "NewEducateMsgBoxUI"
end

slot0_0.init = function(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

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
	slot0_1._sigleItemPanel = slot0_1._window:Find("single_item_panel")
	slot0_1.singleItemTF = slot0_1._sigleItemPanel:Find("item")
	slot0_1.singleItemOwn = slot0_1._sigleItemPanel:Find("own")
	slot0_1.singleItemName = slot0_1._sigleItemPanel:Find("display_panel/name")
	slot0_1.singleItemDesc = slot0_1._sigleItemPanel:Find("display_panel/desc/Text")
	slot0_1._shopPanel = slot0_1._window:Find("shop_panel")
	slot0_1.goodsIcon = slot0_1._shopPanel:Find("item/frame/icon")
	slot0_1.goodsName = slot0_1._shopPanel:Find("display_panel/name")
	slot0_1.goodsDesc = slot0_1._shopPanel:Find("display_panel/desc/Text")
	slot0_1._resetPanel = slot0_1._window:Find("reset_panel")

	setText(slot0_1._resetPanel:Find("Text"), i18n("child2_endless_reset_tip"))

	slot0_1._resetContent = slot0_1._resetPanel:Find("content")
	slot0_1._noBtn = slot0_1._window:Find("button_container/no")

	setText(slot0_1._noBtn:Find("pic"), i18n("word_cancel"))

	slot0_1._yesBtn = slot0_1._window:Find("button_container/yes")

	setText(slot0_1._yesBtn:Find("pic"), i18n("word_ok"))

	slot0_1._buyBtn = slot0_1._window:Find("button_container/buy")

	setText(slot0_1._buyBtn:Find("pic"), i18n("word_ok"))
end

slot0_0.didEnter = function(slot0)
	slot0:ShowMsgBox(slot0.contextData)

	slot0.isClosing = false
end

slot0_0.ShowMsgBox = function(slot0, slot1)
	slot0:commonSetting(slot1)
	slot0:showByType(slot1)
end

slot0_0.commonSetting = function(slot0_1, slot1)
	local slot2, slot3_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot0_1.settings = slot1
	slot2 = slot0_1.settings.type
	slot2 = slot2 or slot0_0.TYPE.BOX
	slot0_1._window.sizeDelta = slot1_0[slot2]

	setText(slot0_1._titleText, slot2_0[slot2])
	setActive(slot0_1._msgPanel, false)
	setActive(slot0_1._sigleItemPanel, false)
	setActive(slot0_1._shopPanel, false)
	setActive(slot0_1._resetPanel, false)

	slot3_1 = slot0_1.settings.hideNo
	slot3_1 = slot3_1 or false
	slot5_1 = slot0_1.settings.hideClose
	slot5_1 = slot5_1 or false
	slot6_1 = slot0_1.settings.onYes
	slot6_1 = slot6_1 or function ()
	end
	slot7_1 = slot0_1.settings.onNo
	slot7_1 = slot7_1 or function ()
	end
	slot8_1 = slot0_1.settings.onBuy
	slot8_1 = slot8_1 or function ()
	end
	slot9_1 = slot0_1.settings.onClose
	slot9_1 = slot9_1 or function ()
	end

	setText(slot0_1._noBtn:Find("pic"), slot0_1.settings.noText or i18n("word_cancel"))
	setText(slot0_1._yesBtn:Find("pic"), slot0_1.settings.yesText or i18n("word_ok"))
	setActive(slot0_1._noBtn, not slot3_1)
	onButton(slot0_1, slot0_1._noBtn, function ()
		local slot0_2
		if slot0_1.isClosing then
			return
		end

		slot0_2 = slot0_1.contextData.onExit

		slot0_1.contextData.onExit = function()
			existCall(slot7_1)
			existCall(slot0_2)
		end

		slot0_1:_close()
	end, SFX_CANCEL)
	setActive(slot0_1._yesBtn, not (slot0_1.settings.hideYes or false))
	onButton(slot0_1, slot0_1._yesBtn, function ()
		local slot0_2
		if slot0_1.isClosing then
			return
		end

		slot0_2 = slot0_1.contextData.onExit

		slot0_1.contextData.onExit = function()
			existCall(slot6_1)
			existCall(slot0_2)
		end

		slot0_1:_close()
	end, SFX_CANCEL)
	setActive(slot0_1._buyBtn, slot0_1.settings.type == slot0_0.TYPE.SHOP)
	onButton(slot0_1, slot0_1._buyBtn, function ()
		local slot0_2
		if slot0_1.isClosing then
			return
		end

		slot0_2 = slot0_1.contextData.onExit

		slot0_1.contextData.onExit = function()
			existCall(slot8_1)
			existCall(slot0_2)
		end

		slot0_1:_close()
	end, SFX_CANCEL)
	setActive(slot0_1._closeBtn, not slot5_1)
	onButton(slot0_1, slot0_1._closeBtn, function ()
		local slot0_2
		if slot0_1.isClosing then
			return
		end

		slot0_2 = slot0_1.contextData.onExit

		slot0_1.contextData.onExit = function()
			existCall(slot9_1)
			existCall(slot0_2)
		end

		slot0_1:_close()
	end, SFX_CANCEL)
	onButton(slot0_1, tf(slot0_1._go):Find("anim_root/bg"), function ()
		local slot0_2
		if slot0_1.isClosing then
			return
		end

		if slot3_1 or slot5_1 then
			return
		end

		slot0_2 = slot0_1.contextData.onExit

		slot0_1.contextData.onExit = function()
			existCall(slot9_1)
			existCall(slot0_2)
		end

		slot0_1:_close()
	end, SFX_CANCEL)
end

slot0_0.showByType = function(slot0_1, slot1)
	switch(slot0_1.settings.type or slot0_0.TYPE.BOX, {
		[slot0_0.TYPE.BOX] = function ()
			slot0_1:showNormalMsgBox()
		end,
		[slot0_0.TYPE.ITEM] = function ()
			slot0_1:showSingleItemBox()
		end,
		[slot0_0.TYPE.SHOP] = function ()
			slot0_1:showShopBuyBox()
		end,
		[slot0_0.TYPE.RESET] = function ()
			slot0_1:showResetBox()
		end
	})
end

slot0_0.showNormalMsgBox = function(slot0)
	setActive(slot0._msgPanel, true)

	slot0.contentText.text = slot0.settings.content or ""
end

slot0_0.showSingleItemBox = function(slot0)
	local slot1, slot2
	setActive(slot0._sigleItemPanel, true)
	setActive(slot0._noBtn, false)
	NewEducateHelper.UpdateItem(slot0.singleItemTF, slot0.settings.drop)

	slot1 = NewEducateHelper.GetDropConfig(slot0.settings.drop)

	setText(slot0.singleItemName, slot1.name or "")

	slot2 = getProxy(NewEducateProxy):GetCurChar()

	setText(slot0.singleItemOwn, i18n("child_msg_owned", slot2:GetOwnCnt(slot0.settings.drop)))

	if slot0.settings.drop.type == NewEducateConst.DROP_TYPE.RES and slot1.type == NewEducateChar.RES_TYPE.MOOD then
		setText(slot0.singleItemDesc, string.gsub(slot1.desc, "$1", i18n("child2_mood_desc" .. slot2:GetMoodStage())))
	else
		setText(slot0.singleItemDesc, slot1.desc or slot1.name or "")
	end
end

slot0_0.showShopBuyBox = function(slot0)
	local slot1
	setActive(slot0._shopPanel, true)
	setActive(slot0._yesBtn, false)
	setActive(slot0._buyBtn, true)
	setText(slot0._buyBtn:Find("price/Text"), slot0.settings.price)

	slot1 = pg.child2_shop[slot0.settings.shopId]

	LoadImageSpriteAsync("neweducateicon/" .. slot1.icon, "", slot0.goodsIcon)
	setText(slot0.goodsName, slot1.name)

	if slot1.goods_type == NewEducateGoods.TYPE.BENEFIT then
		setText(slot0.goodsDesc, pg.child2_benefit_list[slot1.goods_id].desc)
	else
		setText(slot0.goodsDesc, slot1.desc)
	end
end

slot0_0.showResetBox = function(slot0)
	setActive(slot0._resetPanel, true)

	slot1 = getProxy(NewEducateProxy):GetCurChar():GetRoundData()
	slot2 = slot1:GetHeighestWave()
	slot3 = slot1:GetWave()

	setText(slot0._resetContent:Find("history"), i18n("child2_endless_history_wave", slot2))
	setText(slot0._resetContent:Find("current"), i18n("child2_endless_current_wave", slot3))
	setActive(slot0._resetContent:Find("current/new"), slot2 < slot3)
end

slot0_0._close = function(slot0)
	slot0.isClosing = true

	slot0.anim:Play("anim_educate_MsgBox_out")
end

slot0_0.onBackPressed = function(slot0)
	if slot0.settings.hideNo or slot0.settings.hideClose then
		return
	end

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
