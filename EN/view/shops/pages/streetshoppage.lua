local slot0_0
slot0_0 = class("StreetShopPage", import(".BaseShopPage"))

slot0_0.GenTip = function(slot0, slot1)
	slot2 = ""

	if #slot1 == 1 then
		slot2 = i18n("shop_street_activity_tip", slot1[1]:GetShopTime())
	elseif #slot1 > 1 then
		slot2 = slot0:GenTipForMultiAct(slot1)
	end

	return slot2
end

slot0_0.GenTipForMultiAct = function(slot0, slot1)
	local slot2, slot5, slot6, slot7, slot3_1, slot4_1
	slot2 = slot1[1]
	slot3_1 = slot2:getStartTime()
	slot4_1 = slot2.stopTime
	slot5 = _.all(slot1, function (slot0)
		return slot0:getStartTime() == slot3_1
	end)
	slot6 = _.all(slot1, function (slot0)
		return slot0.stopTime == slot4_1
	end)
	slot7 = slot2

	if not slot6 then
		table.sort(slot1, function (slot0, slot1)
			return slot0.stopTime < slot1.stopTime
		end)

		slot7 = slot1[1]
	elseif not slot5 and slot6 then
		table.sort(slot1, function (slot0, slot1)
			return slot0:getStartTime() < slot1:getStartTime()
		end)

		slot7 = slot1[1]
	end

	return i18n("shop_street_activity_tip", slot7:GetShopTime())
end

slot0_0.GenHelpContent = function(slot0, slot1, slot2)
	for slot7, slot8 in ipairs(slot2:getConfig("config_data")) do
		table.insert(slot1, i18n("shop_street_Equipment_skin_box_help", Item.getConfigData(ShopConst.GetShopConfig(slot8[1]).effect_args[1]).name, slot2:GetShopTime()))
	end
end

slot0_0.OnUpdatePlayer = function(slot0)
	slot0:RefreshResItemList()
end

slot0_0.GetResDataList = function(slot0)
	slot1 = {}
	slot2 = Drop.New({
		count = 0,
		type = DROP_TYPE_RESOURCE,
		id = PlayerConst.ResGold
	})
	slot2.count = slot2:getOwnedCount()

	table.insert(slot1, slot2)

	return slot1
end

slot0_0.OnSetUp = function(slot0)
	slot0:RemoveTimer()
	slot0:AddTimer()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:RemoveTimer()
end

slot0_0.OnUpdateAll = function(slot0)
	slot0:InitCommodities()
	slot0:OnSetUp()
end

slot0_0.OnUpdateCommodity = function(slot0, slot1)
	local slot2
	slot2 = nil

	for slot6, slot7 in pairs(slot0.cards) do
		if slot7.goodsVO.id == slot1.id then
			slot2 = slot7
		end
	end

	if slot2 then
		slot2:update(slot1)
	end
end

slot0_0.RefreshUI = function(slot0_1)
	local slot2
	slot2 = _.select(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHOP_STREET), function (slot0)
		return slot0 and not slot0:isEnd()
	end)

	setActive(slot0_1.tipTextGo, #slot2 > 0)

	slot0_1.tipText.text = slot0_1:GenTip(slot2)

	setActive(slot0_1.helpBtn, #slot2 > 1)

	slot0_1.activitys = slot2

	setActive(slot0_1.helpBtn, false)
	setActive(slot0_1.resolveBtn, false)
	setActive(slot0_1.refreshBtn, true)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot2, slot0_2
		slot0_2 = {}

		table.sort(slot0_1.activitys, function (slot0, slot1)
			return slot0:getStartTime() < slot1:getStartTime()
		end)
		_.each(slot0_1.activitys, function (slot0)
			slot0_1:GenHelpContent(slot0_2, slot0)
		end)

		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			content = table.concat(slot0_2, "\n\n")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.refreshBtn, function ()
		local slot1, slot2, slot0_2
		slot0_2 = ShoppingStreet.getRiseShopId(ShopArgs.ShoppingStreetUpgrade, slot0_1.shop.flashCount)

		if not slot0_2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("shopStreet_refresh_max_count"))

			return
		end

		slot1 = ShopConst.GetShopConfig(slot0_2)
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			yesText = "text_confirm",
			hideNo = false,
			noText = "text_cancel",
			content = i18n("refresh_shopStreet_question", i18n("word_" .. id2res(slot1.resource_type) .. "_icon"), slot1.resource_num, slot0_1.shop.flashCount),
			onYes = function ()
				slot0_1:emit(NewShopMainMediator.REFRESH_STREET_SHOP, slot0_2)
			end
		})
	end, SFX_PANEL)
	setButtonEnabled(slot0_1.refreshBtn, true)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = GoodsCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		local slot1, slot0_2
		slot0_2 = slot2_1.goodsVO

		if not slot0_2:canPurchase() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

			return
		end

		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			yesText = "text_exchange",
			type = MSGBOX_TYPE_SINGLE_ITEM,
			drop = {
				id = slot0_2:getConfig("effect_args")[1],
				type = slot0_2:getConfig("type"),
				count = slot0_2:getConfig("num")
			},
			onYes = function ()
				slot0_1:Purchase(slot0_2)
			end
		})
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:update(slot0.displays[slot1 + 1])
end

slot0_0.Purchase = function(slot0_1, slot1_1)
	local slot2, slot3, slot6
	slot2 = slot1_1:getConfig("resource_type")

	if slot2 == 4 or slot2 == 14 then
		slot3 = slot0_1.player:getResById(slot2)
		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			content = i18n("charge_scene_buy_confirm", slot1_1:getConfig("resource_num") * slot1_1.discount / 100, Item.New({
				id = slot1_1:getConfig("effect_args")[1]
			}):getConfig("name")),
			onYes = function ()
				slot0_1:emit(NewShopMainMediator.BUY_ITEM, slot1_1.id, 1)
			end
		})
	else
		slot0_1:emit(NewShopMainMediator.BUY_ITEM, slot1_1.id, 1)
	end
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.AddTimer = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.shop
	slot0_1.timer = Timer.New(function ()
		if slot1_1:isUpdateGoods() then
			slot0_1:RemoveTimer()
			slot0_1:emit(NewShopMainMediator.REFRESH_STREET_SHOP)
		else
			slot0_1.timerText.text = i18n("shop_refresh_time", pg.TimeMgr.GetInstance():DescCDTime(slot1_1.nextFlashTime - pg.TimeMgr.GetInstance():GetServerTime()))
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveTimer()
	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
