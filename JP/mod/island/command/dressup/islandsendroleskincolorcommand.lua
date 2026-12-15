slot0 = class("IslandSendRoleSkinColorCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot7, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.ship_id
	slot4_1 = slot2.skin_id
	slot5_1 = slot2.color_id
	slot6 = getProxy(IslandProxy)
	slot6 = slot6:GetIsland()
	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21619, {
		ship_id = slot3_1,
		color_id = slot5_1
	}, 21620, function (slot0)
		local slot1, slot3
		if slot0.result == 0 then
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandUnlockColor(slot3_1, slot5_1))

			slot1 = getProxy(IslandProxy):GetIsland()

			slot1:GetCharacterAgency():AddSkinColor(slot3_1, slot4_1, slot5_1)
			IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.SKIN_ALL_COLOR)
			IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.SKIN_COLOR)

			slot3 = slot1:GetInventoryAgency()

			for slot9, slot10 in ipairs(pg.island_skin_colordiff_template[slot5_1].cost) do
				slot3:RemoveItem(slot10[1], slot10[2])
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("common_buy_success"))
			slot0_1:sendNotification(GAME.ISLAND_BUY_ROLE_SKIN_COLOR_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
