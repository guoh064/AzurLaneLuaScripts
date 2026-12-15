local slot0_0
slot0_0 = class("BackyardFeedPurchasePage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "BackYardFeedShopPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.foodItem = slot0._tf:Find("frame")
	slot0.icon = slot0.foodItem:Find("icon_bg/icon")
	slot0.foodName = slot0._tf:Find("frame/name"):GetComponent(typeof(Text))
	slot0.foodDesc = slot0._tf:Find("frame/desc"):GetComponent(typeof(Text))
	slot0.calPanel = slot0._tf:Find("frame/cal_panel")
	slot0.cancelBtn = slot0._tf:Find("frame/cancel_btn")
	slot0.countValue = slot0.calPanel:Find("value/Text"):GetComponent(typeof(Text))
	slot0.total = slot0.calPanel:Find("total/Text"):GetComponent(typeof(Text))
	slot0.totalIcon = slot0.calPanel:Find("total/icon"):GetComponent(typeof(Image))
	slot0.minusBtn = slot0.calPanel:Find("minus_btn")
	slot0.addBtn = slot0.calPanel:Find("add_btn")
	slot0.tenBtn = slot0.calPanel:Find("ten_btn")
	slot0.confirmBtn = slot0._tf:Find("frame/ok_btn")
	slot0.cancelBtn = slot0._tf:Find("frame/cancel_btn")
	slot0.closetBtn = slot0._tf:Find("frame/close")
	slot0._parentTF = slot0._tf.parent

	setText(slot0.cancelBtn:Find("text"), i18n("word_cancel"))
	setText(slot0.confirmBtn:Find("text"), i18n("word_ok"))
	setText(slot0._tf:Find("frame/title"), i18n("words_information"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closetBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1_1)
	local slot3, slot2_1, slot4_1, slot5_1, slot6_1
	slot0_0.super.Show(slot0_1)
	slot0_1:UpdateFood(slot1_1)

	slot2_1 = underscore.detect(getGameset("food_shop_id")[2], function (slot0)
		return slot0[1] == slot1_1
	end)[2]
	slot3 = ShopConst.GetShopConfig(slot2_1)
	slot4_1 = slot3.resource_type
	slot5_1 = slot3.resource_num
	slot6_1 = 1
	slot0_1.total.text = slot5_1 * slot6_1

	LoadSpriteAtlasAsync("props/" .. id2res(slot4_1), "", function (slot0)
		slot0_1.totalIcon.sprite = slot0
		tf(slot0_1.totalIcon.gameObject).sizeDelta = Vector2(50, 50)
	end)

	slot0_1.countValue.text = slot6_1

	onButton(slot0_1, slot0_1.minusBtn, function ()
		if slot6_1 <= 1 then
			return
		end

		slot6_1 = slot6_1 - 1
		slot0_1.countValue.text = slot6_1
		slot0_1.total.text = slot5_1 * slot6_1
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.addBtn, function ()
		if slot6_1 == 999 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_buyCountLimit", slot6_1))

			return
		end

		slot6_1 = slot6_1 > 999 and 999 or slot6_1 + 1
		slot0_1.countValue.text = slot6_1
		slot0_1.total.text = slot5_1 * slot6_1
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.tenBtn, function ()
		if slot6_1 == 999 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_buyCountLimit", slot6_1))

			return
		end

		slot6_1 = slot6_1 + 10 >= 999 and 999 or slot6_1 + 10
		slot0_1.countValue.text = slot6_1
		slot0_1.total.text = slot5_1 * slot6_1
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Purchase({
			count = slot6_1,
			resourceType = slot4_1,
			resourceNum = slot5_1,
			shopId = slot2_1
		})
	end, SFX_CONFIRM)
end

slot0_0.Purchase = function(slot0, slot1)
	if getProxy(PlayerProxy):getRawData()[id2res(slot1.resourceType)] < slot1.resourceNum * slot1.count then
		if slot1.resourceType == 4 then
			GoShoppingMsgBox(i18n("switch_to_shop_tip_3", i18n("word_gem")), ChargeScene.TYPE_DIAMOND)
		elseif slot1.resourceType ~= 2 or not ItemTipPanel.ShowOilBuyTip(slot1.resourceNum * slot1.count) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_error_noResource", Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = slot1.resourceType
			}):getName()))
		end

		slot0:Hide()

		return
	end

	slot0:emit(BackyardFeedMediator.BUY_FOOD, slot1.shopId, slot1.count)
	slot0:Hide()
end

slot0_0.UpdateFood = function(slot0, slot1)
	slot2 = Item.getConfigData(slot1)

	updateItem(slot0.foodItem, Item.New({
		id = slot1,
		cnt = getProxy(BagProxy):getItemCountById(slot1)
	}))

	slot0.foodName.text = slot2.name
	slot0.foodDesc.text = slot2.display
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
