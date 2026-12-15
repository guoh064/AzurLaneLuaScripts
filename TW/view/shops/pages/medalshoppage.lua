local slot0_0
slot0_0 = class("MedalShopPage", import(".MilitaryShopPage"))

slot0_0.CanOpen = function(slot0)
	return true
end

slot0_0.CustomInit = function(slot0)
	slot0.purchaseWindow = MedalShopPurchasePanel.New(slot0._tf, slot0.parent.event)
	slot0.multiWindow = MedalShopMultiWindow.New(slot0._tf, slot0.parent.event)
end

slot0_0.UpdateShop = function(slot0, ...)
	slot0_0.super.UpdateShop(slot0, ...)

	if slot0.purchaseWindow:isShowing() then
		slot0.purchaseWindow:ExecuteAction("Hide")
	end

	if slot0.multiWindow:isShowing() then
		slot0.multiWindow:ExecuteAction("Hide")
	end
end

slot0_0.OnUpdatePlayer = function(slot0)
end

slot0_0.OnUpdateItems = function(slot0)
	slot0:RefreshResItemList()
end

slot0_0.GetResDataList = function(slot0)
	return slot0.shop:GetResList()
end

slot0_0.RefreshUI = function(slot0)
	setActive(slot0.tipTextGo, true)
	setActive(slot0.helpBtn, false)
	setActive(slot0.resolveBtn, false)
	setActive(slot0.refreshBtn, false)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = MedalGoodsCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if not slot2_1.goods:CanPurchase() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

			return
		end

		slot0_1:OnCardClick(slot2_1)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnCardClick = function(slot0_1, slot1_1)
	local slot2
	if slot1_1.goods:Selectable() then
		slot0_1.purchaseWindow:ExecuteAction("Show", {
			id = slot1_1.goods.id,
			count = slot1_1.goods:GetMaxCnt(),
			type = slot1_1.goods:getConfig("type"),
			price = slot1_1.goods:getConfig("price"),
			displays = slot1_1.goods:getConfig("goods"),
			num = slot1_1.goods:getConfig("num")
		})
	elseif slot1_1.goods:getConfig("goods_type") == 1 and slot1_1.goods:GetLimit() > 1 then
		slot2 = slot0_1.multiWindow

		slot2:ExecuteAction("Show", slot1_1.goods, function (slot0)
			local slot1, slot2
			if not slot1_1.goods:CanPurchaseCnt(slot0) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

				return
			end

			slot1 = {}
			slot2 = slot1_1.goods:getConfig("goods")[1]

			for slot6 = 1, slot0 do
				table.insert(slot1, slot2)
			end

			slot0_1:emit(NewShopMainMediator.ON_MEDAL_SHOPPING, slot1_1.goods.id, slot1)
		end)
	else
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			yesText = "text_exchange",
			content = i18n("guild_shop_exchange_tip"),
			onYes = function ()
				if not slot1_1.goods:CanPurchase() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

					return
				end

				slot0_1:emit(NewShopMainMediator.ON_MEDAL_SHOPPING, slot1_1.goods.id, slot1_1.goods:GetFirstDropId())
			end
		})
	end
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
			setText(slot0_1.tipText, i18n("title_limit_time") .. i18n("shops_rest_day") .. string.format("%02d", 1 + math.floor((slot0 - 1) / 86400)) .. i18n("word_date"))
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.OnTimeOut = function(slot0)
	slot0:emit(NewShopMainMediator.REFRESH_MEDAL_SHOP, false)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
	slot0.purchaseWindow:Destroy()
	slot0.multiWindow:Destroy()
end

return slot0_0
