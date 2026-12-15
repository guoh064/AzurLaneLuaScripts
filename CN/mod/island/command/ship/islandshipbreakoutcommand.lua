slot0 = class("IslandShipBreakOutCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot3_1, slot4_1, slot6_1
	slot3_1 = slot1:getBody().id
	slot4_1 = getProxy(IslandProxy):GetIsland()
	slot6_1 = slot4_1:GetCharacterAgency():GetShipById(slot3_1)

	if not slot6_1 then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21601, {
		ship_id = slot3_1
	}, 21602, function (slot0)
		local slot1, slot3, slot5, slot6
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()

			for slot6, slot7 in ipairs(slot6_1:GetBreakoutMatrials()) do
				slot1:RemoveItem(slot7.id, slot7.count)
			end

			slot3 = Clone(slot6_1)

			slot6_1:UpgradeBreakOut()

			slot5 = slot6_1:GetSkill():IsUnlock()
			slot6 = not slot3:GetSkill():IsUnlock() and slot5

			if slot6 then
				slot4_1:GetGlobalBuffAgency():OnShipSkillUnlock(slot3_1)
				getProxy(IslandProxy):GetIsland():GetCharacterAgency():DispatchEvent(IslandCharacterAgency.SHIP_SKILL_STATE_CHANGE, slot6_1.id, true)
			end

			slot0_1:sendNotification(GAME.ISLAND_SHIP_BREAKOUT_DONE, {
				newShip = slot6_1,
				oldShip = slot3,
				isUnlockSkill = slot6
			})
			IslandBookHelper.OnShipUpgradeOrBreakOut(slot3_1)
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandShipBreakout(slot3_1, slot6_1:GetBreakLevel()))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
