slot0 = class("ExitIslandCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.callback
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21204, {
		island_id = slot2.id
	}, 21205, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland()

			if slot1:IsPrivate() then
				slot2 = slot1:GetSystemTipInfos()

				getProxy(SystemTipProxy):SetIslandTipData(slot2.awardCnt, slot2.emptyCnt, slot2.timestamps, slot2.postFlag)
			end

			getProxy(IslandProxy):ExitIsland()
			slot0_1:sendNotification(GAME.ISLAND_EXIT_DONE)

			if slot4_1 then
				slot4_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
