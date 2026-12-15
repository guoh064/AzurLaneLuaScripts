local slot0_0
slot0_0 = class("IslandSlotHandPlantCommand", pm.SimpleCommand)
slot0_0.START_HANDPLANT_DONE = "IslandSlotHandPlantCommand:START_HANDPLANT_DONE"

slot0_0.execute = function(slot0, slot1)
	local slot2, slot3, slot13, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot11_1, slot12_1
	slot2 = slot1:getBody()
	slot3 = slot2.slot_list
	slot5_1 = pg.island_production_slot[slot3[1]].place
	slot6_1 = slot2.formula_id
	slot7_1 = pg.island_formula[slot6_1]
	slot8_1 = #slot3
	slot9_1 = getProxy(IslandProxy)
	slot9_1 = slot9_1:GetIsland()
	slot9_1 = slot9_1:GetInventoryAgency()

	if not (function (slot0)
		for slot4, slot5 in ipairs(slot0) do
			if slot9_1:GetItemById(slot5[1]):GetCount() < slot5[2] * slot8_1 then
				return false
			end
		end

		return true
	end)(slot7_1.cost) then
		pg.TipsMgr.GetInstance():ShowTips("种子数量不够")

		return
	end

	slot11_1 = getProxy(IslandProxy)
	slot11_1 = slot11_1:GetIsland()
	slot12_1 = slot11_1:GetBuildingAgency()
	slot13 = pg.ConnectionMgr.GetInstance()

	slot13:Send(21509, {
		build_id = slot5_1,
		slot_list = slot3,
		formula_id = slot6_1
	}, 21510, function (slot0)
		if slot0.result == 0 then
			for slot4, slot5 in ipairs(slot0.hand_list) do
				slot12_1:GetBuilding(slot5_1):UpdateHandPlantDataBySlotId(slot5)

				for slot11, slot12 in ipairs(slot7_1.cost) do
					slot9_1:RemoveItem(slot12[1], slot12[2])
				end

				slot11_1:DispatchEvent(slot0_0.START_HANDPLANT_DONE, {
					build_id = slot5_1,
					area_id = slot5.id,
					formula_id = slot6_1
				})
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0_0
