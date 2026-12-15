slot0 = class("IslandUnlockTechCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.techId
	slot4_1 = slot2.callback
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21520, {
		tech_id = slot3_1
	}, 21521, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland()
			slot2 = slot1:GetTechnologyAgency()

			slot2:RemoveLockId(slot3_1)
			slot1:GetAblityAgency():AddAblity(slot2:GetTechnology(slot3_1):GetAbilityId())
			existCall(slot4_1)
			slot0_1:sendNotification(GAME.ISLAND_UNLOCK_TECH_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
