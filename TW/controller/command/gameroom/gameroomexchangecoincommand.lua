slot0 = class("GameRoomExchangeCoinCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.times
	slot4_1 = slot2.price
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(26124, {
		times = slot3_1
	}, 26125, function (slot0)
		local slot1, slot2, slot3, slot7
		if slot0.result == 0 then
			slot0_1.coinMax = pg.gameset.game_coin_max.key_value
			slot0_1.myCoinCount = getProxy(GameRoomProxy):getCoin()
			slot1 = slot0_1.coinMax - slot0_1.myCoinCount

			if slot1 < slot3_1 then
				slot3_1 = slot1
			end

			slot2 = id2res(GameRoomProxy.coin_res_id)

			getProxy(GameRoomProxy):setPayCoinCount(slot3_1)

			slot3 = getProxy(PlayerProxy):getRawData()
			slot7 = slot3_1

			slot3:addResources({
				[slot2] = slot7 or 0
			})

			slot7 = slot4_1

			slot3:consume({
				gold = slot7 or 0
			})
			getProxy(PlayerProxy):updatePlayer(slot3)
			pg.m02:sendNotification(GAME.GAME_ROOM_AWARD_DONE, {
				{
					id = pg.player_resource[GameRoomProxy.coin_res_id].itemid,
					type = DROP_TYPE_ITEM,
					count = slot3_1
				}
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
