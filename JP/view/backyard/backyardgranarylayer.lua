local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = class("BackyardGranaryLayer", import("..base.BaseUI"))
slot1_0 = {
	50001,
	50002,
	50003,
	50004,
	50005,
	50006
}
slot2_0 = pg.item_data_template
slot3_0 = pg.shop_template

slot4_0 = function(slot0_1)
	local slot1
	slot1 = {
		Update = function (slot0, slot1)
			local slot2
			slot0._go.name = "food_" .. slot1.id
			slot0.foodVO = slot1

			setActive(slot0.mask, slot1.count == 0)

			slot0.count.text = slot1.count
			slot2 = i18n("word_food") .. slot2_0[slot1.id].usage_arg[1]
			slot0.name.text = slot1.count == 0 and setColorStr(slot2, "#2f2d2b") or setColorStr(slot2, "#4E3E42FF")

			if slot0.foodVOId ~= slot1.id then
				slot0.foodVOId = slot1.id

				updateItem(slot0._tf, slot1)
			end
		end,
		Dispose = function (slot0)
		end
	}

	(function (slot0)
		slot0._go = slot0_1
		slot0._tf = tf(slot0_1)
		slot0.mask = slot0._tf:Find("mask")
		slot0.count = slot0._tf:Find("count"):GetComponent(typeof(Text))
		slot0.name = slot0._tf:Find("name_bg/Text"):GetComponent(typeof(Text))
		slot0.addTF = slot0._tf:Find("add_btn")
		slot0.icon = slot0._tf:Find("icon_bg/icon")
	end)(slot1)

	return slot1
end

slot5_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		Show = function (slot0_2, slot1, slot2_2)
			local slot4, slot3_2, slot5_2, slot6_2, slot7_2
			setParent(slot0_2._tf, slot0_2.overlay)
			setActive(slot0_2._tf, true)

			slot0_2.foodName.text = slot1:getConfig("name")

			if PLATFORM_CODE == PLATFORM_US then
				setBestFitTextEN(slot0_2.foodDesc.gameObject, slot1:getConfig("display"), 28)
			else
				slot0_2.foodDesc.text = slot1:getConfig("display")
			end

			updateItem(slot0_2.foodItem, slot1)

			slot3_2 = slot1:getConfig("shop_id")
			slot4 = slot3_0[slot3_2]
			slot5_2 = slot4.resource_type
			slot6_2 = slot4.resource_num
			slot7_2 = 1
			slot0_2.total.text = slot6_2 * slot7_2
			slot0_2.totalIcon.sprite = LoadSprite("props/" .. id2res(slot5_2))
			slot0_2.countValue.text = slot7_2

			onButton(nil, slot0_2.minusBtn, function ()
				if slot7_2 <= 1 then
					return
				end

				slot7_2 = slot7_2 - 1
				slot0_2.countValue.text = slot7_2
				slot0_2.total.text = slot6_2 * slot7_2
			end, SFX_PANEL)
			onButton(nil, slot0_2.addBtn, function ()
				if slot7_2 == 999 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_buyCountLimit", slot7_2))

					return
				end

				slot7_2 = slot7_2 > 999 and 999 or slot7_2 + 1
				slot0_2.countValue.text = slot7_2
				slot0_2.total.text = slot6_2 * slot7_2
			end, SFX_PANEL)
			onButton(nil, slot0_2.tenBtn, function ()
				if slot7_2 == 999 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_buyCountLimit", slot7_2))

					return
				end

				slot7_2 = slot7_2 + 10 >= 999 and 999 or slot7_2 + 10
				slot0_2.countValue.text = slot7_2
				slot0_2.total.text = slot6_2 * slot7_2
			end, SFX_PANEL)
			onButton(nil, slot0_2.confirmBtn, function ()
				slot2_2({
					count = slot7_2,
					resourceType = slot5_2,
					resourceNum = slot6_2,
					shopId = slot3_2
				})
				slot0_2._tf:SetSiblingIndex(0)
			end, SFX_CONFIRM)
		end,
		Hide = function (slot0)
			setActive(slot0._tf, false)
			setParent(slot0._tf, slot0.parent)
		end,
		Dispose = function (slot0)
			slot0:Hide()
			removeOnButton(slot0.minusBtn)
			removeOnButton(slot0.addBtn)
			removeOnButton(slot0.tenBtn)
			removeOnButton(slot0.confirmBtn)
		end
	}

	(function (slot0_2)
		local slot1
		slot0_2._go = slot0_1
		slot0_2._tf = tf(slot0_1)
		slot0_2.parent = slot0_2._tf.parent
		slot0_2.overlay = slot1_1
		slot1 = slot0_2._tf
		slot0_2.foodItem = slot1:Find("frame")
		slot1 = slot0_2._tf
		slot1 = slot1:Find("frame/name")
		slot0_2.foodName = slot1:GetComponent(typeof(Text))
		slot1 = slot0_2._tf
		slot1 = slot1:Find("frame/desc")
		slot0_2.foodDesc = slot1:GetComponent(typeof(Text))
		slot1 = slot0_2._tf
		slot0_2.calPanel = slot1:Find("frame/cal_panel")
		slot1 = slot0_2._tf
		slot0_2.cancelBtn = slot1:Find("frame/cancel_btn")
		slot1 = slot0_2.calPanel
		slot1 = slot1:Find("value/Text")
		slot0_2.countValue = slot1:GetComponent(typeof(Text))
		slot1 = slot0_2.calPanel
		slot1 = slot1:Find("total/Text")
		slot0_2.total = slot1:GetComponent(typeof(Text))
		slot1 = slot0_2.calPanel
		slot1 = slot1:Find("total/icon")
		slot0_2.totalIcon = slot1:GetComponent(typeof(Image))
		slot1 = slot0_2.calPanel
		slot0_2.minusBtn = slot1:Find("minus_btn")
		slot1 = slot0_2.calPanel
		slot0_2.addBtn = slot1:Find("add_btn")
		slot1 = slot0_2.calPanel
		slot0_2.tenBtn = slot1:Find("ten_btn")
		slot1 = slot0_2._tf
		slot0_2.confirmBtn = slot1:Find("frame/ok_btn")
		slot1 = slot0_2._tf
		slot0_2.cancelBtn = slot1:Find("frame/cancel_btn")

		onButton(nil, slot0_2._tf, function ()
			slot0_2:Hide()
		end, SFX_PANEL)
		onButton(nil, slot0_2.cancelBtn, function ()
			slot0_2:Hide()
		end, SFX_PANEL)
	end)(slot2)

	return slot2
end

slot6_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		Show = function (slot0, slot1_2, slot2, slot3_2)
			local slot4, slot5_2, slot6_2
			setParent(slot0._tf, slot0.overlay)
			setActive(slot0._tf, true)

			slot4 = slot3_0[slot1_2]
			slot5_2 = slot4.resource_type
			slot6_2 = slot4.resource_num
			slot0.icon.sprite = LoadSprite("props/" .. id2res(slot5_2))
			slot0.consume.text = slot6_2
			slot0.desc.text = i18n("backyard_backyardGranaryLayer_foodMaxIncreaseNotice", slot2, slot2 + slot4.num)

			onButton(nil, slot0.addBtn, function ()
				slot3_2({
					resType = slot5_2,
					resCount = slot6_2,
					shopId = slot1_2
				})
			end, SFX_CONFIRM)
		end,
		Hide = function (slot0)
			setActive(slot0._tf, false)
			setParent(slot0._tf, slot0.parent)
		end,
		Dispose = function (slot0)
			slot0:Hide()
			removeOnButton(slot0.addBtn)
		end
	}

	(function (slot0_2)
		local slot1
		slot0_2._go = slot0_1
		slot0_2._tf = tf(slot0_1)
		slot0_2.parent = slot0_2._tf.parent
		slot0_2.overlay = slot1_1
		slot1 = slot0_2._tf
		slot1 = slot1:Find("frame/tip/icon")
		slot0_2.icon = slot1:GetComponent(typeof(Image))
		slot1 = slot0_2._tf
		slot1 = slot1:Find("frame/tip/Text")
		slot0_2.consume = slot1:GetComponent(typeof(Text))
		slot1 = slot0_2._tf
		slot1 = slot1:Find("frame/desc")
		slot0_2.desc = slot1:GetComponent(typeof(Text))
		slot1 = slot0_2._tf
		slot0_2.addBtn = slot1:Find("frame/ok_btn")
		slot1 = slot0_2._tf
		slot0_2.cancelBtn = slot1:Find("frame/cancel_btn")

		onButton(nil, slot0_2.cancelBtn, function ()
			slot0_2:Hide()
		end, SFX_PANEL)
		onButton(nil, slot0_2._tf, function ()
			slot0_2:Hide()
		end, SFX_PANEL)
	end)(slot2)

	return slot2
end

slot0_0.getUIName = function(slot0)
	return "BackyardGranaryUI"
end

slot0_0.setIsRemind = function(slot0, slot1)
	slot0.remindEndTime = slot1
end

slot0_0.setFoodVOs = function(slot0, slot1)
	slot0.foodVOs = slot1
end

slot0_0.setPlayerVO = function(slot0, slot1)
	slot0.playerVO = slot1
end

slot0_0.setDormVO = function(slot0, slot1)
	slot0.dormVO = slot1
	slot0.capacity = slot1:getConfig("capacity") + slot0.dormVO.dorm_food_max
end

slot0_0.setTrainShipVOs = function(slot0, slot1)
	slot0.addExpShipVOs = slot1
end

slot0_0.getFoodVOById = function(slot0, slot1_1)
	return _.detect(slot0.foodVOs, function (slot0)
		return slot0.id == slot1_1
	end) or Item.New({
		count = 0,
		id = slot1_1
	})
end

slot0_0.init = function(slot0)
	slot0.itemList = UIItemList.New(slot0:findTF("foodPanel/frame/scrollview/content"), slot0:findTF("foodPanel/frame/scrollview/foodtpl"))
	slot0.foodPanel = slot0:findTF("foodPanel")
	slot0.stock = slot0:findTF("frame/top/stock", slot0.foodPanel)
	slot0.stockBar = slot0:findTF("bar", slot0.stock):GetComponent(typeof(Image))
	slot0.stockTxt = slot0:findTF("Text", slot0.stock):GetComponent(typeof(Text))
	slot0.leftTimeTF = slot0:findTF("paint/chat_bg/chat_text", slot0.foodPanel)
	slot0.chatContain = slot0:findTF("paint/chat_bg/chat_contain", slot0.foodPanel)
	slot0.bottomText = slot0:findTF("paint/chat_bg/bottom_text", slot0.foodPanel)
	slot0.paint = findTF(slot0.foodPanel, "paint/lenggui")

	slot0.paint:GetComponent("SpineAnimUI"):SetAction("animation", 0)

	slot0._overlayUIMain = pg.UIMgr.GetInstance().OverlayMain
	slot0.foodMsgBox = slot5_0(slot0:findTF("shopPanel"), slot0._overlayUIMain)
	slot0.extendPanel = slot6_0(slot0:findTF("extendPanel"), slot0._overlayUIMain)
	slot0.extendBtn = slot0:findTF("frame/top/extend_btn", slot0.foodPanel)

	pg.UIMgr.GetInstance():BlurPanel(slot0.foodPanel)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.foodPanel:Find("bg"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.extendBtn, function ()
		slot0_1:openExtendPanel()
	end, SFX_PANEL)

	slot0_1.cards = {}
	slot0_1.count = 0

	slot0_1:updateDorm(slot0_1.dormVO)
	slot0_1:initItems()

	Input.multiTouchEnabled = false
end

slot0_0.initItems = function(slot0_1)
	slot0_1.itemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventInit then
			local slot4_2
			slot3 = slot1_0[slot1 + 1]
			slot4_2 = slot0_1.cards[slot3]

			if not slot4_2 then
				slot4_2 = slot4_0(slot2)
				slot0_1.cards[slot3] = slot4_2
			end

			onButton(slot0_1, slot4_2.mask, function ()
				slot0_1:openFoodShop(slot4_2.foodVO)
			end, SFX_PANEL)
			onButton(slot0_1, slot4_2.addTF, function ()
				slot0_1:openFoodShop(slot4_2.foodVO)
			end, SFX_PANEL)
			pressPersistTrigger(slot4_2.icon, 0.5, function (slot0)
				slot0_1:updateConsume(slot0, slot4_2)
			end, function ()
				slot0_1:updateTotalConsume(slot4_2)
			end, true, true, 0.15, SFX_PANEL)
		end
	end)
	slot0_1.itemList:align(#slot1_0)
	slot0_1:updateItems()
end

slot0_0.updateItems = function(slot0)
	for slot4, slot5 in pairs(slot1_0) do
		slot0.cards[slot5]:Update(slot0:getFoodVOById(slot5))
	end
end

slot0_0.updateConsume = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	if not slot0_1.dormClone then
		slot0_1.dormClone = Clone(slot0_1.dormVO)
	end

	slot3 = slot2_0[slot2_1.foodVO.id].usage_arg[1]

	if slot0_1.dormClone.food ~= slot0_1.capacity and slot0_1.capacity < slot0_1.dormClone.food + slot3 and slot0_1.remindEndTime < pg.TimeMgr.GetInstance():GetServerTime() then
		local slot4_1
		slot4_1 = pg.MsgboxMgr.GetInstance()

		slot4_1:ShowMsgBox({
			showStopRemind = true,
			type = MSGBOX_TYPE_SINGLE_ITEM,
			content = i18n("backyard_food_remind", slot2_1.foodVO:getConfig("name")),
			name = i18n("backyard_food_count", slot0_1.dormClone.food .. "/" .. slot0_1.capacity),
			drop = {
				type = DROP_TYPE_ITEM,
				id = slot2_1.foodVO.id,
				count = i18n("common_food") .. ":" .. slot3
			},
			onYes = function ()
				slot0_1:emit(BackyardGranaryMediator.USE_FOOD, slot2_1.foodVO.id, 1, slot4_1.stopRemindToggle.isOn)
			end
		})

		if slot1 then
			slot1()
		end

		return
	end

	if slot0_1.capacity <= slot0_1.dormClone.food then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_full"))

		if slot1 then
			slot1()
		end

		return
	end

	if slot2_1.foodVO.count <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_foodCountLimit"))

		if slot1 then
			slot1()
		end

		return
	end

	slot0_1.count = slot0_1.count + 1

	slot0_1.dormClone:addFood(slot3)

	slot4 = slot2_1.foodVO
	slot4.count = slot4.count - 1

	slot2_1:Update(slot4)
	slot0_1:updateDorm(slot0_1.dormClone)
	slot0_1:showStockAdd(slot3)
end

slot0_0.showStockAdd = function(slot0, slot1)
	local slot2, slot3
	if not slot0.stockAddTpl then
		slot0.stockAddContainter = slot0:findTF("frame/top/stockAddCont", slot0.foodPanel)
		slot0.stockAddAddTpl = slot0:findTF("stockAdd", slot0.stockAddContainter)
	end

	slot2 = cloneTplTo(slot0.stockAddAddTpl, slot0.stockAddContainter)

	setText(slot2, "+" .. slot1)

	slot3 = slot2:GetComponent(typeof(DftAniEvent))

	if slot3 then
		slot3:SetEndEvent(function (slot0)
			Destroy(slot0)
		end)
	end

	setActive(slot2, true)
end

slot0_0.updateTotalConsume = function(slot0, slot1)
	local slot2
	slot0.dormClone = nil
	slot2 = slot0.count

	if slot2 == 0 then
		return
	end

	slot0.count = 0

	slot0:emit(BackyardGranaryMediator.USE_FOOD, slot1.foodVO.id, slot2)
end

slot0_0.openFoodShop = function(slot0_1, slot1)
	local slot2
	slot2 = slot0_1.foodMsgBox

	slot2:Show(slot1, function (slot0)
		if slot0_1.playerVO[id2res(slot0.resourceType)] < slot0.resourceNum * slot0.count then
			if slot0.resourceType == 4 then
				GoShoppingMsgBox(i18n("switch_to_shop_tip_3", i18n("word_gem")), ChargeScene.TYPE_DIAMOND)
			elseif slot0.resourceType ~= 2 or not ItemTipPanel.ShowOilBuyTip(slot0.resourceNum * slot0.count) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_error_noResource", pg.item_data_statistics[id2ItemId(slot0.resourceType)].name))
			end

			slot0_1.foodMsgBox:Hide()

			return
		end

		slot0_1:emit(BackyardGranaryMediator.BUY_FOOD, slot0.shopId, slot0.count)
		slot0_1.foodMsgBox:Hide()
	end)
end

slot0_0.openExtendPanel = function(slot0_1)
	local slot1, slot2
	slot1 = ShoppingStreet.getRiseShopId(ShopArgs.BackyardFoodExtend, slot0_1.dormVO.food_extend_count)

	if not slot1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_buy_max_count"))

		return
	end

	slot2 = slot0_1.extendPanel

	slot2:Show(slot1, slot0_1.capacity, function (slot0)
		if slot0_1.playerVO[id2res(slot0.resType)] < slot0.resCount then
			if slot0.resType == 4 then
				GoShoppingMsgBox(i18n("switch_to_shop_tip_3", i18n("word_gem")), ChargeScene.TYPE_DIAMOND)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_error_entendFail"))
			end
		else
			slot0_1:emit(BackyardGranaryMediator.EXTEND_GRANARY, slot0.shopId, 1)
		end

		slot0_1.extendPanel:Hide()
	end)
end

slot0_0.updateDorm = function(slot0, slot1)
	if not slot1 then
		return
	end

	slot0.stockBar.fillAmount = slot1.food / slot0.capacity
	slot0.stockTxt.text = math.ceil(slot1.food) .. "/" .. slot0.capacity

	slot0:calFoodLeftTime(slot1)
end

slot0_0.calFoodLeftTime = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1, slot5_1
	if slot0_1.timer then
		slot0_1.timer:Stop()

		slot0_1.timer = nil
	end

	slot2 = table.getCount(slot0_1.addExpShipVOs)

	slot3_1 = function(slot0)
		SetActive(slot0_1.leftTimeTF, true)
		SetActive(slot0_1.chatContain, false)
		SetActive(slot0_1.bottomText, false)
		setText(slot0_1.leftTimeTF, slot0)
	end

	if slot1.food <= 0 then
		slot3_1(i18n("backyard_backyardGranaryLayer_word"))

		return
	end

	if slot2 <= 0 then
		slot3_1(i18n("backyard_backyardGranaryLayer_noShip"))

		return
	end

	SetActive(slot0_1.leftTimeTF, false)
	SetActive(slot0_1.chatContain, true)
	SetActive(slot0_1.bottomText, true)
	setText(findTF(slot0_1.chatContain, "Text"), i18n("backyard_backyardGranaryLayer_foodTimeNotice_top"))
	setText(slot0_1.bottomText, i18n("backyard_backyardGranaryLayer_foodTimeNotice_bottom"))

	slot4_1 = findTF(slot0_1.chatContain, "time"):GetComponent(typeof(Text))
	slot5_1 = slot1:getFoodLeftTime()
	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = math.ceil(slot5_1) - pg.TimeMgr.GetInstance():GetServerTime()
		slot4_1.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)

		if slot0 <= 0 then
			slot0_1.timer:Stop()

			slot0_1.timer = nil

			slot3_1(i18n("backyard_backyardGranaryLayer_word"))
		end
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0.foodMsgBox:Dispose()
	slot0.extendPanel:Dispose()
	pg.UIMgr.GetInstance():UnblurPanel(slot0.foodPanel, slot0._tf)

	Input.multiTouchEnabled = true
end

return slot0_0
