slot0 = class("AuctionGameSwitchEmojiCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(AuctionGameProxy)
	slot4_1 = slot3_1:GetSwitchEmojiFlag() == 0 and 1 or 0

	pg.ConnectionMgr.GetInstance():Send(23416, {
		switch = slot4_1
	}, 23417, function (slot0)
		if slot0.result == 0 then
			slot3_1:SetSwitchEmojiFlag(slot4_1)
			slot0_1:sendNotification(GAME.AUCTION_GAME_SWITCH_EMOJI_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end, false)
end

return slot0
