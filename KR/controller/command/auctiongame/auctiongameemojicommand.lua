slot0 = class("AuctionGameEmojiCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(23413, {
		expression_id = slot1:getBody()
	}, 23414, function (slot0)
		if slot0.result == 0 then
			getProxy(AuctionGameProxy):SetSendEmojiTimestamp(pg.TimeMgr.GetInstance():GetServerTime())
			slot0_1:sendNotification(GAME.AUCTION_GAME_EMOJI_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
