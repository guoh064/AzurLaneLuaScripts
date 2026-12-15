slot0 = class("AuctionGameEventSelectedIDCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(AuctionGameProxy)
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(23402, {
		event_id = slot2_1
	}, 23403, function (slot0)
		if slot0.result == 0 then
			slot3_1:SetPersonalEventSelectedID(slot2_1)
			slot3_1:UpdateEventEffect(slot0.public_event_effect)
			slot0_1:sendNotification(GAME.AUCTION_GAME_EVENT_SELECTED_ID_DONE, slot0)
		elseif slot0.result == 12 then
			slot0_1:sendNotification(GAME.AUCTION_GAME_KICK)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end, false)
end

return slot0
