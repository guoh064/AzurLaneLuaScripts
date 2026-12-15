slot0 = class("IslandShipSkillUpgradeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot3_1, slot4_1, slot6_1
	slot3_1 = slot1:getBody().id
	slot4_1 = getProxy(IslandProxy):GetIsland()
	slot6_1 = slot4_1:GetCharacterAgency():GetShipById(slot3_1)

	if not slot6_1 then
		return
	end

	if not slot6_1:CanUpgradeSkill() then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21611, {
		ship_id = slot3_1
	}, 21612, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = slot6_1:GetSkill()
			slot2 = slot1:GetUpgradeMaterial()

			slot1:Upgrade()

			slot3 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()

			for slot7, slot8 in ipairs(slot2) do
				slot3:RemoveItem(slot8.id, slot8.count)
			end

			IslandAchievementHelper.OnShipSkillUpgrade(slot1:GetLevel())
			slot4_1:GetGlobalBuffAgency():OnShipSkillUpgrade(slot3_1)
			slot0_1:sendNotification(GAME.ISLAND_SHIP_SKILL_UPGRADE_DONE)
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandShipSkillUpgrade(slot6_1.id, slot1.id, slot1:GetLevel()))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
