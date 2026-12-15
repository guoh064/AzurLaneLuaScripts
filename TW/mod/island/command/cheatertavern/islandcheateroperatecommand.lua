slot0 = class("IslandCheaterOperateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot4_1 = slot2.arg_list
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(23103, {
		type = slot3_1,
		arg_list = slot4_1
	}, 23104, function (slot0)
		if slot0.result == 0 then
			switch(slot3_1, {
				[IslandCheaterTavernConst.PlayerOperateType.PutCard] = function ()
					getProxy(IslandProxy):GetIsland():GetCheaterTavernAgency():MainPlayerPutCard(slot4_1)
				end,
				[IslandCheaterTavernConst.PlayerOperateType.Query] = function ()
				end,
				[IslandCheaterTavernConst.PlayerOperateType.Shoot] = function ()
				end
			})
			slot0_1:sendNotification(GAME.ISLAND_PLAYER_CHEATER_OPERATE_DONE, {
				type = slot3_1,
				arg_list = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end, false)
end

return slot0
