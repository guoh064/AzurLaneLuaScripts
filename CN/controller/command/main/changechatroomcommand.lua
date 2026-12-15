local slot0, slot1_0
slot0 = class("ChangeChatRoomCommand", pm.SimpleCommand)
slot1_0 = 99

slot0.execute = function(slot0_1, slot1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(PlayerProxy)

	if not slot3_1 then
		return
	end

	slot4_1 = slot3_1:getData()

	if not slot4_1 then
		return
	end

	if not slot2_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("main_notificationLayer_not_roomId"))

		return
	end

	if slot1_0 < slot2_1 or slot2_1 < 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("main_notificationLayer_roomId_invaild"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11401, {
		room_id = slot2_1
	}, 11402, function (slot0)
		if slot0.result == 0 then
			slot4_1:changeChatRoom(slot0.room_id or slot2_1)
			slot3_1:updatePlayer(slot4_1)
			getProxy(ChatProxy):clearMsg()
			slot0_1:sendNotification(GAME.CHANGE_CHAT_ROOM_DONE, slot4_1)
		elseif slot0.result == 6 then
			slot0_1:sendNotification(GAME.CHAT_ROOM_MAX_NUMBER)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("player_change_chat_room_erro", slot0.result))
		end
	end)
end

return slot0
