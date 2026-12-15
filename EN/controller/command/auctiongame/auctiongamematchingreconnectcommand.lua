slot0 = class("AuctionGameMatchingReconnectCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(23428, {
		arg = 1
	}, 23429, function (slot0)
		slot0_1:sendNotification(GAME.AUCTION_GAME_MATCHING_RECONNECT_DONE, slot0.state)
	end, false)
end

return slot0
