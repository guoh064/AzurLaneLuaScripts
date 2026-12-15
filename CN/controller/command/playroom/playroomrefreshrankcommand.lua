slot0 = class("PlayRoomRefreshRankCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().gameType
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(23025, {
		game_type = slot3_1
	}, 23026, function (slot0)
		getProxy(PlayRoomProxy):UpdateRankData(slot3_1, slot0)
		slot0_1:sendNotification(GAME.PLAY_ROOM_REFRESH_RANK_DONE)
	end, false)
end

return slot0
