slot0 = class("IslandUpgradeAgoraCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot7, slot8, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3 = getProxy(IslandProxy):GetIsland()
	slot4_1 = slot3:GetAgoraAgency()

	if not slot4_1:CanUpgrade() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_agora_max_level"))

		return
	end

	slot5_1 = slot4_1:GetUpgradeConsume()
	slot7 = slot3:GetInventoryAgency():GetOwnCount(slot5_1.id)

	if slot5_1 and slot7 < slot5_1.count then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(21305, {
		type = 0
	}, 21306, function (slot0)
		if slot0.result == 0 then
			slot4_1:Upgrade()
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandAgoraUpgrade(slot4_1:GetLevel()))

			if slot5_1 then
				slot0_1:sendNotification(GAME.CONSUME_ITEM, slot5_1)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
