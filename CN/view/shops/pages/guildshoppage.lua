local slot0_0
slot0_0 = class("GuildShopPage", import(".MilitaryShopPage"))

slot0_0.CanOpen = function(slot0)
	return true
end

slot0_0.CustomInit = function(slot0)
	slot0.purchaseWindow = GuildShopPurchasePanel.New(slot0._tf, slot0.parent.event)
end

slot0_0.UpdateShop = function(slot0, ...)
	slot0_0.super.UpdateShop(slot0, ...)

	if slot0.purchaseWindow:isShowing() then
		slot0.purchaseWindow:ExecuteAction("Hide")
	end
end

slot0_0.OnUpdatePlayer = function(slot0)
	slot0:RefreshResItemList()
end

slot0_0.GetResDataList = function(slot0)
	return slot0.shop:GetResList()
end

slot0_0.OnSetUp = function(slot0)
	slot0_0.super.OnSetUp(slot0)
	slot0:UpdateRefreshBtn()
end

slot0_0.UpdateRefreshBtn = function(slot0)
	setButtonEnabled(slot0.refreshBtn, slot0.shop:CanRefresh())
end

slot0_0.RefreshUI = function(slot0_1)
	setActive(slot0_1.tipTextGo, false)
	setActive(slot0_1.helpBtn, false)
	setActive(slot0_1.resolveBtn, false)
	setActive(slot0_1.refreshBtn, true)
	onButton(slot0_1, slot0_1.refreshBtn, function ()
		local slot1, slot0_2
		slot0_2 = slot0_1.shop:GetResetConsume()
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			content = i18n("guild_shop_refresh_all_tip", slot0_2, i18n("word_guildgold")),
			onYes = function ()
				if slot0_1.player:getResource(PlayerConst.ResGuildCoin) < slot0_2 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

					return
				else
					slot0_1:emit(NewShopMainMediator.REFRESH_GUILD_SHOP, true)
				end
			end
		})
	end, SFX_PANEL)
	setButtonEnabled(slot0_1.refreshBtn, slot0_1.shop:CanRefresh())
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = GuildGoodsCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if not slot2_1.goodsVO:CanPurchase() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

			return
		end

		slot0_1:OnCardClick(slot2_1)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnCardClick = function(slot0_1, slot1_1)
	local slot2
	if slot1_1.goodsVO:Selectable() then
		slot0_1.purchaseWindow:ExecuteAction("Show", {
			id = slot1_1.goodsVO.id,
			count = slot1_1.goodsVO:GetMaxCnt(),
			type = slot1_1.goodsVO:getConfig("type"),
			price = slot1_1.goodsVO:getConfig("price"),
			displays = slot1_1.goodsVO:getConfig("goods"),
			num = slot1_1.goodsVO:getConfig("num")
		})
	else
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			yesText = "text_exchange",
			content = i18n("guild_shop_exchange_tip"),
			onYes = function ()
				if not slot1_1.goodsVO:CanPurchase() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

					return
				end

				slot0_1:emit(NewShopMainMediator.ON_GUILD_SHOPPING, slot1_1.goodsVO.id, slot1_1.goodsVO:GetFirstDropId())
			end
		})
	end
end

slot0_0.OnTimeOut = function(slot0)
	slot0:emit(NewShopMainMediator.REFRESH_GUILD_SHOP, false)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if slot0.purchaseWindow then
		slot0.purchaseWindow:Destroy()

		slot0.purchaseWindow = nil
	end
end

return slot0_0
