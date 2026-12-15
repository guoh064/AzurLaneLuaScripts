slot0 = class("PlayRoomKickCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(23013, {
		user_id = slot1:getBody().id
	}, 23014, function (slot0)
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.PLAY_ROOM_KICK_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end, false)
end

return slot0
