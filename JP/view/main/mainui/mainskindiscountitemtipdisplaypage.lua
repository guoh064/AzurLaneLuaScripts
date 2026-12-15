slot0 = class("MainSkinDiscountItemTipDisplayPage", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "MainSkinDiscountItemTipUI"
end

slot0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.cancelBtn = slot0._tf:Find("window/btn_cancel")
	slot0.goBtn = slot0._tf:Find("window/btn_go")
	slot0.helpBtn = slot0._tf:Find("window/btn_help")
	slot0.remindBtn = slot0._tf:Find("window/stopRemind")
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("window/item_panel/scrollview/list"), slot0._tf:Find("window/item_panel/scrollview/list/tpl"))

	setText(slot0._tf:Find("window/item_panel/label/Text"), i18n("skin_discount_item_expired_tip"))
	setText(slot0._tf:Find("window/stopRemind/Label"), i18n("skin_discount_item_repeat_remind_label"))
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.skin_discount_item_notice.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EQUIPSCENE)
		slot0_1:Destroy()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.remindBtn, function (slot0)
		if slot0 then
			slot0_1:MarkRemind()
		else
			slot0_1:UnMarkRemind()
		end
	end, SFX_PANEL)
	triggerToggle(slot0_1.remindBtn, true)
end

slot0.MarkRemind = function(slot0)
	PlayerPrefs.SetString("SkinDiscountItemTip" .. getProxy(PlayerProxy):getRawData().id, GetZeroTime() + 1)
	PlayerPrefs.Save()
end

slot0.UnMarkRemind = function(slot0)
	PlayerPrefs.DeleteKey("SkinDiscountItemTip" .. getProxy(PlayerProxy):getRawData().id)
	PlayerPrefs.Save()
end

slot0.Show = function(slot0, slot1)
	slot0:UpdateList(slot1)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.UpdateList = function(slot0_1, slot1_1)
	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot1_1[slot1 + 1], slot2)
		end
	end)
	slot0_1.uiItemList:align(#slot1_1)
end

slot0.UpdateItem = function(slot0, slot1, slot2)
	local slot3_1
	slot3_1 = Drop.Create({
		DROP_TYPE_ITEM,
		slot1.id,
		slot1.count
	})

	updateDrop(slot2, slot3_1)
	setScrollText(slot2:Find("name_bg/Text"), slot3_1:getName())
	onButton(slot0, slot2, function ()
		pg.m02:sendNotification(NewMainMediator.ON_DROP, slot3_1)
	end, SFX_PANEL)
end

slot0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance()._normalUIMain)
end

return slot0
