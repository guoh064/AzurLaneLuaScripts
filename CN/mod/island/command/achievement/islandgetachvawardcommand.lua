slot0 = class("IslandGetAchvAwardCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().ids
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21050, {
		id_list = slot3_1
	}, 21051, function (slot0)
		if slot0.result == 0 then
			getProxy(IslandProxy):GetIsland():GetAchievementAgency():AddGotIds(slot3_1)
			IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.ACHIEVEMENT)
			slot0_1:sendNotification(GAME.ISLAND_GET_ACHV_AWARD_DONE, {
				dropData = IslandDropHelper.AddItems(slot0),
				id = slot3_1[1]
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
