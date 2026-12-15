slot0 = class("PlayRoomJoinRoomCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(23007, {
		room_id = slot2_1.id
	}, 23008, function (slot0)
		local slot1
		if slot0.result == 0 then
			PlayRoomTools.SetGameTypeID(slot2_1.gameType)

			slot1 = getProxy(PlayRoomProxy)

			slot1:UpdateRoomData(slot0.room)
			slot1:ClearInviteList()
			slot1:ClearInviteRecordList()
			slot0_1:sendNotification(GAME.PLAY_ROOM_JOIN_ROOM_DONE, {
				gameType = slot2_1.gameType
			})
		elseif slot2_1.id == 0 and slot0.result == 20 then
			slot0_1:sendNotification(GAME.PLAY_ROOM_JOIN_ROOM_QUICK_FAIL)
		elseif slot0.result == 19 then
			PlayRoomTools.ShowPunishementBox(slot0.cd)
		elseif slot0.result == 6 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("match_room_full2"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
