slot0 = class("AuctionGameMainBidLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AuctionGameMainBidUI"
end

slot0.init = function(slot0_1)
	local slot1, slot2, slot5, slot4_1
	slot0_1.bidEventCom = GetComponent(slot0_1.uiBidAnimationTf, typeof(DftAniEvent))
	slot1 = slot0_1.bidEventCom

	slot1:SetEndEvent(function ()
		slot0_1:OnClickBidBtn()
	end)

	slot4_1 = function()
		slot0_1:closeView()
	end

	onButton(slot0_1, slot0_1.uiCloseBtn, slot4_1, SOUND_BACK)

	for slot4_1 = 0, 9 do
		onButton(slot0_1, slot0_1[string.format("uiNumBtn%s", slot4_1)], function ()
			slot0_1:AddNum(slot4_1)
			slot0_1:RefreshNumText()
		end, AuctionGameConst.SOUND_EFFECT.BID_KEYPAD)
	end

	onButton(slot0_1, slot0_1.uiBtn00, function ()
		slot0_1:MultiplierNum(100)
		slot0_1:RefreshNumText()
	end, AuctionGameConst.SOUND_EFFECT.BID_KEYPAD)
	onButton(slot0_1, slot0_1.uiBtn000, function ()
		slot0_1:MultiplierNum(1000)
		slot0_1:RefreshNumText()
	end, AuctionGameConst.SOUND_EFFECT.BID_KEYPAD)
	onButton(slot0_1, slot0_1.uiMultiplierBtn, function ()
		slot0_1:MultiplierNum(slot0_1.multiplierNum)
		slot0_1:RefreshNumText()
	end, AuctionGameConst.SOUND_EFFECT.BID_KEYPAD)
	onButton(slot0_1, slot0_1.uiDeleteBtn, function ()
		slot0_1:DeleteNum()
		slot0_1:RefreshNumText()
	end, AuctionGameConst.SOUND_EFFECT.BID_KEYPAD)
	onButton(slot0_1, slot0_1.uiClearBtn, function ()
		slot0_1.inputNum = 0

		slot0_1:RefreshNumText()
	end, AuctionGameConst.SOUND_EFFECT.BID_KEYPAD)
	onButton(slot0_1, slot0_1.uiBidBtn, function ()
		local slot0, slot1, slot2, slot3
		if slot0_1.startBid == true then
			return
		end

		slot0 = slot0_1.inputNum

		if slot0_1.bided then
			return
		end

		slot1 = getProxy(AuctionGameProxy)
		slot2 = slot1:GetAuctionState()

		if pg.TimeMgr.GetInstance():GetServerTime() < slot1:GetTimestamp() and slot2 ~= AuctionGameConst.AUCTION_PHASE.BID then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auction_game_wait_bid_phase"))

			return
		end

		slot3 = pg.auction_session[slot1:GetAuctionID()].bottom_price

		if slot0 < slot3 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auction_game_min_bid", slot3))

			return
		end

		if getProxy(AuctionGameBaseProxy).gold < slot0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auction_game_exceeds_max_value"))

			return
		end

		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = AuctionGameMainMsgLayer,
			mediator = AuctionGameMainMsgMediator,
			data = {
				content = i18n("auction_game_bid_confirm", StringHelper.ForamtNumber(slot0)),
				comformCallback = function ()
					slot0_1.startBid = true

					quickPlayAnimation(slot0_1.uiBidAnimationTf, "Anim_AuctionGameEntranceUI_matchBtn_click")
				end
			}
		}))
	end, AuctionGameConst.SOUND_EFFECT.BID)
	setText(slot0_1.uiCurrencyTitleText, i18n("auction_main_pt"))

	slot1 = getProxy(ActivityProxy)
	slot2 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_AUCTION_GAME)
	slot5 = Drop.New({
		type = DROP_TYPE_VITEM,
		id = slot2:getConfig("config_client").itemID
	})

	LoadSpriteAsync(slot5:getIcon(), "", function (slot0)
		if not IsNil(slot0_1.uiCurrencyIcon) then
			slot0_1.uiCurrencyIcon.sprite = slot0
		end
	end)
	setText(slot0_1.uiCurrencyText, StringHelper.ForamtNumber(AuctionGameTools.GetCurrencyCnt()))
	setText(slot0_1.uiClearText, i18n("auction_bid_keyboard_clear"))
end

slot0.didEnter = function(slot0)
	local slot1, slot2
	slot0:OverlayPanel(slot0._tf, {
		pbList = {
			slot0.uiBg
		}
	})
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(AuctionGameConst.SOUND_EFFECT.EXPAND_POPUP)

	slot1 = getProxy(AuctionGameProxy)
	slot2 = slot1:GetRound()

	if slot2 <= 1 then
		slot0.inputNum = 0
	else
		slot0.inputNum = slot1:GetRoundEventAndBidInfoList()[slot2 - 1][getProxy(PlayerProxy):getPlayerId()].bidValue or 0
	end

	slot0.maxValue = AuctionGameTools.GetCurrencyCnt()

	slot0:RefreshUI()

	if slot2 >= 5 then
		setText(slot0.uiMultiplierDescText, i18n("auction_round_instant_buy", "--"))
	else
		setText(slot0.uiMultiplierDescText, i18n("auction_round_instant_buy", slot0.multiplierNum))
	end
end

slot0.RefreshUI = function(slot0)
	if getProxy(AuctionGameProxy):GetRound() == 0 then
		slot2 = 1
	end

	slot0.multiplierNum = tonumber(pg.auction_round[slot2].one_hit)

	setText(slot0.uiMultiplierText, string.format("%s", slot0.multiplierNum))
	slot0:RefreshNumText()
end

slot0.AddNum = function(slot0, slot1)
	if slot1 == 0 and slot0.inputNum == 0 then
		return
	end

	slot0.inputNum = slot0.inputNum * 10 + slot1

	if slot0.maxValue < slot0.inputNum then
		slot0.inputNum = slot0.maxValue
	end
end

slot0.DeleteNum = function(slot0)
	if slot0.inputNum == 0 then
		return
	end

	slot0.inputNum = math.floor(slot0.inputNum / 10)
end

slot0.MultiplierNum = function(slot0, slot1)
	if slot0.inputNum == 0 then
		return
	end

	slot0.inputNum = math.ceil(slot0.inputNum * slot1)

	if slot0.maxValue < slot0.inputNum then
		slot0.inputNum = slot0.maxValue
	end
end

slot0.RefreshNumText = function(slot0)
	setText(slot0.uiInputText, StringHelper.ForamtNumber(slot0.inputNum))
end

slot0.OnClickBidBtn = function(slot0)
	slot0.startBid = false
	slot1 = getProxy(AuctionGameProxy)

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildAuctionBid(slot1:GetAuctionID(), slot1:GetRound(), pg.gameset.auction_bid_time.key_value - (slot1:GetTimestamp() - pg.TimeMgr.GetInstance():GetServerTime()), slot0.inputNum, 0))
	slot0:emit(AuctionGameMainBidMediator.BID, slot0.inputNum)
end

slot0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	slot0.bidEventCom:SetEndEvent(nil)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(AuctionGameConst.SOUND_EFFECT.COLLAPSE_POPUP)
end

return slot0
