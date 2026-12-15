slot0 = class("PlayRoomInviteCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(23021, {
		user_id = slot2_1.id
	}, 23022, function (slot0)
		if slot0.result == 0 then
			getProxy(PlayRoomProxy):AddInviteRecord(slot2_1.id)
			slot0_1:sendNotification(GAME.PLAY_ROOM_INVITE_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end, false)
end

return slot0
