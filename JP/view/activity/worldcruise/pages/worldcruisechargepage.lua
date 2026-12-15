local slot0_0
slot0_0 = class("WorldCruiseChargePage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "WorldCruiseChargePage"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1._tf
	slot0_1.buyWindow = slot1:Find("buy_window")
	slot1 = slot0_1.buyWindow
	slot0_1.cancelBtn = slot1:Find("button_container/button_cancel")
	slot2 = slot0_1.cancelBtn

	setText(slot2:Find("Image"), i18n("text_cancel"))

	slot1 = slot0_1.buyWindow
	slot0_1.confirmBtn = slot1:Find("button_container/button_ok")
	slot1 = slot0_1.confirmBtn
	slot0_1.priceTF = slot1:Find("Image")
	slot2 = slot0_1.buyWindow

	setText(slot2:Find("left/got/desc"), i18n("battlepass_pay_acquire"))

	slot1 = slot0_1.buyWindow
	slot1 = slot1:Find("right/items/scrollview/list")
	slot0_1.uiItemList = UIItemList.New(slot1, slot1:Find("tpl"))
	slot2 = slot0_1.uiItemList

	slot2:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.itemList[slot1]

			updateDrop(slot2, slot3_2)
			setText(slot2:Find("name"), shortenString(slot3_2:getConfig("name"), 4))
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_NEW_STYLE_DROP, {
					drop = slot3_2
				})
			end, SFX_CONFIRM)
		end
	end)

	slot2 = slot0_1._tf
	slot0_1.unlcokWindow = slot2:Find("unlock_window")
	slot3 = slot0_1.unlcokWindow

	setText(slot3:Find("tip"), i18n("word_click_to_close"))

	slot2 = slot0_1.unlcokWindow
	slot0_1.unlockItem = slot2:Find("IconTpl")
	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if ChargeConst.isNeedSetBirth() then
			slot0_1:emit(WorldCruiseMediator.EVENT_OPEN_BIRTHDAY)
		else
			pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
				shopId = slot0_1.passId
			})
		end
	end, SFX_PANEL)
end

slot0_0.GetPassId = function(slot0)
	return slot0_0.GetPassID()
end

slot0_0.ShowBuyWindow = function(slot0)
	local slot2
	setActive(slot0.buyWindow, true)
	setActive(slot0.unlcokWindow, false)
	slot0:Show()

	slot1 = slot0:GetPassId()

	if slot0.passId and slot0.passId == slot1 then
		return
	end

	slot0.passId = slot0:GetPassId()
	slot2 = Goods.Create({
		shop_id = slot0.passId
	}, Goods.TYPE_CHARGE)
	slot3 = Drop.Create(slot2:getConfig("display")[1])

	LoadImageSpriteAtlasAsync(slot3:getIcon(), "", slot0.buyWindow:Find("left/got/award/icon"))
	setText(slot0.buyWindow:Find("left/got/award/count"), "x" .. slot3.count)
	setText(slot0.buyWindow:Find("right/tip"), slot2:getConfig("descrip_extra"))

	slot4 = slot2:getConfig("money")

	if PLATFORM_CODE ~= PLATFORM_CHT or not slot2:IsLocalPrice() then
		slot4 = GetMoneySymbol() .. slot4
	end

	setText(slot0.priceTF, slot4)

	slot0.itemList = slot2:GetExtraServiceItem()

	slot0.uiItemList:align(#slot0.itemList)
end

slot0_0.GetPassID = function()
	local slot1, slot7
	slot1 = getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	if slot1 and not slot1:isEnd() then
		for slot5, slot6 in ipairs(pg.pay_data_display.all) do
			slot7 = pg.pay_data_display[slot6]

			if slot7.sub_display and type(slot7.sub_display) == "table" and slot7.sub_display[1] == slot1.id then
				return slot6
			end
		end
	end
end

slot0_0.ShowUnlockWindow = function(slot0_1, slot1, slot2)
	local slot4_1
	setActive(slot0_1.buyWindow, false)
	setActive(slot0_1.unlcokWindow, true)
	slot0_1:Show()

	slot4_1 = Drop.Create(slot1:getConfig("display")[1])

	updateDrop(slot0_1.unlockItem, slot4_1)
	onButton(slot0_1, slot0_1.unlockItem, function ()
		slot0_1:emit(BaseUI.ON_NEW_STYLE_DROP, {
			drop = slot4_1
		})
	end, SFX_CONFIRM)

	slot0_1.onHide = slot2
end

slot0_0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0_0.super.Show(slot0)
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0_0.super.Hide(slot0)

	if slot0.onHide then
		slot0.onHide()

		slot0.onHide = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
