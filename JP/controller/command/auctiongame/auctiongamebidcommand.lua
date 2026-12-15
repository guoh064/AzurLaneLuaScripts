slot0 = class("AuctionGameBidCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(23405, {
		price = slot2_1
	}, 23406, function (slot0)
		if slot0.result == 0 then
			getProxy(AuctionGameProxy):FinishBid(slot2_1)
			slot0_1:sendNotification(GAME.AUCTION_GAME_BID_DONE, slot2_1)
		elseif slot0.result == 12 then
			slot0_1:sendNotification(GAME.AUCTION_GAME_KICK)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end, false)
end

return slot0
