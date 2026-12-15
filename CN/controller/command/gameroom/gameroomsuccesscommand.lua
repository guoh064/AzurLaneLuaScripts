slot0 = class("GameRoomSuccessCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot6, slot8, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.roomId
	slot4_1 = slot2.times
	slot5_1 = slot2.score
	slot6 = getProxy(GameRoomProxy):lastMonthlyTicket()

	if getProxy(GameRoomProxy):lastTicketMax() == 0 or slot6 == 0 then
		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(26126, {
		roomid = slot3_1,
		times = slot4_1,
		score = slot5_1
	}, 26127, function (slot0)
		local slot1, slot3, slot4, slot5, slot6
		if slot0.result == 0 then
			getProxy(GameRoomProxy):storeGameScore(slot3_1, slot5_1)

			slot1 = getProxy(GameRoomProxy):lastTicketMax()
			slot3 = getProxy(PlayerProxy):getRawData()
			slot6 = slot4_1

			slot3:consume({
				[id2res(GameRoomProxy.coin_res_id)] = slot6 or 0
			})

			slot3 = PlayerConst.addTranDrop(slot0.drop_list)
			slot4 = slot3[1].count
			slot5 = getProxy(GameRoomProxy):lastMonthlyTicket()

			if slot5 < slot4 then
				slot4 = slot5
			end

			if slot1 < slot4 then
				slot4 = slot1
			end

			getProxy(GameRoomProxy):setMonthlyTicket(slot4)

			slot3[1].count = slot4

			if slot3[1].count ~= 0 then
				pg.m02:sendNotification(GAME.GAME_ROOM_AWARD_DONE, slot3)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
