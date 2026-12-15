slot0 = class("IslandFinishTechImmdCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.techId
	slot4_1 = slot2.callback
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21522, {
		tech_id = slot3_1
	}, 21523, function (slot0)
		if slot0.result == 0 then
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandTechImmd(slot3_1))
			getProxy(IslandProxy):GetIsland():GetTechnologyAgency():GetTechnology(slot3_1):AddFinishedCnt()
			slot0_1:sendNotification(GAME.ISLAND_FINISH_TECH_IMMD_DONE, {
				dropData = IslandDropHelper.AddItems(slot0),
				callback = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
