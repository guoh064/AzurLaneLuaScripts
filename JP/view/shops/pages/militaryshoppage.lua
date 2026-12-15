local slot0_0
slot0_0 = class("MilitaryShopPage", import(".BaseShopPage"))

slot0_0.GetPaintingCommodityUpdateVoice = function(slot0)
end

slot0_0.CanOpen = function(slot0, slot1, slot2)
	return pg.SystemOpenMgr.GetInstance():isOpenSystem(slot2.level, "MilitaryExerciseMediator")
end

slot0_0.OnUpdatePlayer = function(slot0)
	slot0:RefreshResItemList()
end

slot0_0.GetResDataList = function(slot0)
	return slot0.shop:GetResList()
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

			break
		end
	end

	if slot2 then
		slot2:update(slot1)
	end
end

slot0_0.RefreshUI = function(slot0_1)
	local slot1_1
	setActive(slot0_1.tipTextGo, false)
	setActive(slot0_1.helpBtn, false)
	setActive(slot0_1.resolveBtn, false)
	setActive(slot0_1.refreshBtn, true)

	slot1_1 = pg.arena_data_shop[1]

	onButton(slot0_1, slot0_1.refreshBtn, function ()
		local slot1, slot0_2
		if slot0_1.shop.refreshCount - 1 >= #slot1_1.refresh_price then
			pg.TipsMgr.GetInstance():ShowTips(i18n("shopStreet_refresh_max_count"))

			return
		end

		slot0_2 = slot1_1.refresh_price[slot0_1.shop.refreshCount]
		slot0_2 = slot0_2 or slot1_1.refresh_price[#slot1_1.refresh_price]
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			content = i18n("refresh_shopStreet_question", i18n("word_gem_icon"), slot0_2, slot0_1.shop.refreshCount - 1),
			onYes = function ()
				if slot0_1.player:getTotalGem() < slot0_2 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

					return
				else
					slot0_1:emit(NewShopMainMediator.REFRESH_MILITARY_SHOP, true)
				end
			end
		})
	end, SFX_PANEL)
	setButtonEnabled(slot0_1.refreshBtn, true)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = GoodsCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if not slot2_1.goodsVO:canPurchase() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

			return
		end

		slot0_1:OnClickCommodity(slot2_1.goodsVO)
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

slot0_0.OnClickCommodity = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1
	slot3 = pg.MsgboxMgr.GetInstance()

	slot3:ShowMsgBox({
		yesText = "text_exchange",
		type = MSGBOX_TYPE_SINGLE_ITEM,
		drop = {
			id = slot2_1:getConfig("effect_args")[1],
			type = slot2_1:getConfig("type")
		},
		onYes = function ()
			slot0_1:emit(NewShopMainMediator.BUY_ITEM, slot2_1.id, 1)
		end
	})
end

slot0_0.AddTimer = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.shop.nextTime + 1
	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = slot1_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 <= 0 then
			slot0_1:RemoveTimer()
			slot0_1:OnTimeOut()
		else
			slot0_1.timerText.text = i18n("shop_refresh_time", pg.TimeMgr.GetInstance():DescCDTime(slot0))
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.OnTimeOut = function(slot0)
	slot0:emit(NewShopMainMediator.REFRESH_MILITARY_SHOP)
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
	slot0:RemoveTimer()
end

return slot0_0
