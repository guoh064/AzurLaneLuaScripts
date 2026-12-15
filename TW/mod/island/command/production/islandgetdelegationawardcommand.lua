slot0 = class("IslandGetDelegationAwardCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot10, slot12, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot11_1
	slot2 = slot1:getBody()
	slot3 = slot2.type
	slot4_1 = slot2.build_id
	slot5_1 = slot2.area_id
	slot6_1 = slot2.type
	slot7_1 = slot2.callback
	slot8_1 = getProxy(IslandProxy)
	slot8_1 = slot8_1:GetIsland()
	slot9_1 = slot8_1:GetBuildingAgency()
	slot10 = slot8_1:GetCharacterAgency()
	slot11_1 = slot2.isPost
	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(21505, {
		build_id = slot4_1,
		area_id = slot5_1,
		type = slot6_1
	}, 21506, function (slot0)
		local slot1, slot2, slot3, slot4
		if slot0.result == 0 then
			slot1 = slot9_1:GetBuilding(slot4_1)

			if slot4_1 == IslandTechnologyAgency.PLACE_ID then
				slot8_1:GetTechnologyAgency():AddFinishCntByFormulatId(slot1:GetDelegationSlotData(slot5_1):GetFormulaId())
			end

			slot2 = slot1:GetShipAddExpData(slot5_1)

			slot1:UpdateDeleationRewardDataBySlotId(slot5_1, nil)

			if slot6_1 == 1 then
				slot4 = slot1:GetDelegationSlotData(slot5_1):GetSlotRoleData()

				if slot4 then
					slot4:OnGetAwardMidway(slot0.start_time, slot0.rest_time_list, slot0.get_times)
				end
			end

			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandGetDelegationAward(slot11_1 and 1 or 0, slot0.drop_list))

			slot3 = {}

			for slot7, slot8 in ipairs(slot0.drop_list) do
				table.insert(slot3, slot8)
			end

			table.insert(slot3, {
				id = 0,
				type = VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT,
				count = slot0.pt_award or 0
			})

			slot4 = IslandDropHelper.AddItems({
				drop_list = slot3
			})

			slot0_1:sendNotification(GAME.ISLAND_GET_DELEGATION_AWARD_DONE, {
				slotId = slot5_1,
				dropData = slot4,
				callback = slot7_1,
				addShipExpData = slot2
			})

			if slot6_1 == 2 then
				slot8_1:DispatchEvent(IslandBuildingAgency.SLOT_RESET_DELEGATION_STATE_DONE, {
					build_id = slot4_1,
					area_id = slot5_1
				})
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
