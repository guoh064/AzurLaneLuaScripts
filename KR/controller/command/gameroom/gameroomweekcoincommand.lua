slot0 = class("GameRoomWeekCoinCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(26122, {
		type = 0
	}, 26123, function (slot0)
		local slot1, slot2, slot3, slot5
		slot1 = nil

		if slot0.result == 0 then
			slot0_1.coinMax = pg.gameset.game_coin_max.key_value
			slot0_1.myCoinCount = getProxy(GameRoomProxy):getCoin()
			slot2 = slot0_1.coinMax - slot0_1.myCoinCount
			slot3 = pg.gameset.game_coin_initial.key_value

			if slot2 < slot3 then
				slot3 = slot2
			end

			slot5 = getProxy(PlayerProxy):getRawData()

			slot5:addResources({
				[id2res(GameRoomProxy.coin_res_id)] = slot3 or 0
			})
			getProxy(GameRoomProxy):setWeekly()
			pg.m02:sendNotification(GAME.GAME_ROOM_AWARD_DONE, {
				{
					id = pg.player_resource[GameRoomProxy.coin_res_id].itemid,
					type = DROP_TYPE_ITEM,
					count = slot3
				}
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
