local slot0_0
slot0_0 = class("AuctionGamePreorderBoxSettlementScene", import("view.base.BaseUI"))
slot0_0.REVEAL_ITEM = "AuctionGameMainSettlementScene::REVEAL_ITEM"
slot0_0.REVEAL_OVER = "AuctionGameMainSettlementScene::REVEAL_OVER"

slot0_0.getUIName = function(slot0)
	return "AuctionGamePreorderBoxSettlementUI"
end

slot0_0.init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1.storeView:RevealAllItem()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiCancelBtn, function ()
		slot0_1.storeView:RevealAllItem()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiRevealBtn, function ()
		slot0_1.storeView:RevealAllItem()
	end, SFX_PANEL)

	slot0_1.storeView = AuctionGamePreorderBoxSettlementStoreView.New(slot0_1.uiStorePanel, slot0_1)

	setText(slot0_1.uiRevealBtnText, i18n("auction_settlement_quick"))
	setText(slot0_1.uiStoreHouseTitleText, i18n("auction_settlement_value"))
	setText(slot0_1.uiProceedsTitleText, i18n("auction_settlement_revenue"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot7
	slot0_1:OverlayPanel(slot0_1.uiAdaptTf, {
		pbList = {
			slot0_1.uiInfoTf
		}
	})

	slot1 = getProxy(PlayerProxy)
	slot2 = getProxy(PlayerProxy)
	slot2 = slot2:getData()
	slot3 = slot0_1._loader

	slot3:GetPaintingPrefab({
		slot0_1.uiPaintingTf,
		pg.ship_skin_template[900284].painting,
		"chuanwu",
		[6] = {
			skinID = 900284
		}
	}, true, nil)
	setText(slot0_1.uiStoreHouseText, 0)
	setText(slot0_1.uiProceedsText, string.format("<color=#B13535>%s</color>", StringHelper.ForamtNumber(-1 * AuctionGameTools.GetPreorderCurrentyCnt())))
	slot0_1:RefreshCurrency()

	slot0_1.addValue = 0
	slot0_1.eventList = {
		slot0_1:bind(slot0_0.REVEAL_ITEM, handler(slot0_1, slot0_1.OnRefreshText)),
		slot0_1:bind(slot0_0.REVEAL_OVER, handler(slot0_1, slot0_1.OnRefreshOver))
	}
	slot3 = slot0_1.storeView

	slot3:didEnter()
	setActive(slot0_1.uiCloseBtn, false)

	slot3 = getProxy(ActivityProxy)
	slot4 = slot3:getActivityByType(ActivityConst.ACTIVITY_TYPE_AUCTION_GAME)
	slot7 = Drop.New({
		type = DROP_TYPE_VITEM,
		id = slot4:getConfig("config_client").itemID
	})

	LoadSpriteAsync(slot7:getIcon(), "", function (slot0)
		if not IsNil(slot0_1.uiCurrencyIcon) then
			slot0_1.uiCurrencyIcon.sprite = slot0
		end
	end)
end

slot0_0.RefreshCurrency = function(slot0)
	setText(slot0.uiCurrencyText, StringHelper.ForamtNumber(getProxy(AuctionGameBaseProxy).gold))
end

slot0_0.OnRefreshText = function(slot0, slot1, slot2)
	local slot3
	print("揭示物品: id", slot2.id, "uid:", slot2.uid, "价值:", slot2.price, "当前总价值:", slot0.addValue + slot2.price)

	slot0.addValue = slot0.addValue + slot2.price

	setText(slot0.uiStoreHouseText, StringHelper.ForamtNumber(slot0.addValue))

	slot3 = slot0.addValue - AuctionGameTools.GetPreorderCurrentyCnt()

	setText(slot0.uiProceedsText, string.format("<color=%s>%s</color>", slot3 > 0 and "#03825F" or "#B13535", StringHelper.ForamtNumber(slot3)))
end

slot0_0.OnRefreshOver = function(slot0)
	setActive(slot0.uiCloseBtn, true)

	slot1 = slot0.addValue

	getProxy(AuctionGameBaseProxy):AddGold(slot1)
	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildPreorder(1, slot1))
	slot0:RefreshCurrency()
end

slot0_0.willExit = function(slot0)
	slot4 = slot0._tf

	slot0:UnOverlayPanel(slot0.uiAdaptTf, slot4)

	for slot4, slot5 in ipairs(slot0.eventList) do
		slot0:disconnect(slot5)
	end

	slot0._loader:RemoveInst(slot0.uiPaintingTf)
	slot0.storeView:willExit()

	slot0.storeView = nil
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.uiCloseBtn) then
		slot0_0.super.onBackPressed(slot0)
	end
end

return slot0_0
