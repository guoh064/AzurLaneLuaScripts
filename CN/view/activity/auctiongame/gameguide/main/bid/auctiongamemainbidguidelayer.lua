local slot0_0
AuctionGameMainBidLayer = import("view.activity.AuctionGame.game.main.bid.AuctionGameMainBidLayer")
slot0_0 = class("AuctionGameMainBidGuideLayer", AuctionGameMainBidLayer)

slot0_0.init = function(slot0_1)
	slot0_0.super.init(slot0_1)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiBidBtn, function ()
		local slot0, slot1, slot3
		if slot0_1.startBid == true then
			return
		end

		slot0 = slot0_1.inputNum

		if slot0_1.bided then
			return
		end

		slot1 = getProxy(AuctionGameProxy)

		if slot1:GetAuctionState() ~= AuctionGameConst.AUCTION_PHASE.BID then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auction_game_wait_bid_phase"))
			pg.SystemGuideMgr.GetInstance():PlayByGuideId("AUCTION_GUIDE_5")

			return
		end

		slot3 = pg.auction_session[slot1:GetAuctionID()].bottom_price

		if slot0 < slot3 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auction_game_min_bid", slot3))
			pg.SystemGuideMgr.GetInstance():PlayByGuideId("AUCTION_GUIDE_5")

			return
		end

		if getProxy(AuctionGameBaseProxy).gold < slot0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auction_game_exceeds_max_value"))
			pg.SystemGuideMgr.GetInstance():PlayByGuideId("AUCTION_GUIDE_5")

			return
		end

		slot0_1.startBid = true

		quickPlayAnimation(slot0_1.uiBidAnimationTf, "Anim_AuctionGameEntranceUI_matchBtn_click")
	end, AuctionGameConst.SOUND_EFFECT.BID)
end

slot0_0.didEnter = function(slot0)
	local slot2
	slot0_0.super.didEnter(slot0)

	slot2 = getProxy(AuctionGameProxy):GetRound()

	if slot2 == 1 then
		-- Nothing
	elseif slot2 >= 2 then
		slot0.inputNum = 100000
	end

	slot0:RefreshUI()
end

slot0_0.OnClickBidBtn = function(slot0)
	local slot1
	slot1 = slot0.inputNum

	if getProxy(AuctionGameProxy):GetRound() == 1 then
		AuctionGameTools.GuideBided(slot1)
	else
		AuctionGameTools.GuideBided2(slot1)
	end
end

return slot0_0
