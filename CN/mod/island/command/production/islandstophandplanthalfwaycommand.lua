slot0 = class("IslandStopHandPlantHalfWayCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.build_id
	slot4_1 = slot2.slot_list
	slot5_1 = getProxy(IslandProxy)
	slot5_1 = slot5_1:GetIsland()
	slot6_1 = slot5_1:GetBuildingAgency()
	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21516, {
		build_id = slot3_1,
		slot_list = slot4_1
	}, 21517, function (slot0)
		local slot6
		if slot0.result == 0 then
			for slot4, slot5 in ipairs(slot4_1) do
				slot6 = slot6_1:GetBuilding(slot3_1)

				slot6:UpdateHandPlantDataBySlotId({
					formula_id = 0,
					end_time = 0,
					state = 0,
					id = slot5
				})
				slot5_1:DispatchEvent(IslandSlotHandPlantAwardCommand.START_HANDPLANT_AWARD_DONE, {
					build_id = slot3_1,
					area_id = slot5
				})
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
