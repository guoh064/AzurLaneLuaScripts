slot0 = class("IslandAddDelegationCommand", pm.SimpleCommand)
slot0.END_DELEGATION = "IslandAddDelegationCommand:END_DELEGATION"

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.build_id
	slot4_1 = slot2.area_id
	slot5_1 = slot2.add_num
	slot6_1 = slot2.extraCost
	slot6_1 = slot6_1 or 0
	slot7_1 = getProxy(IslandProxy):GetIsland()
	slot8_1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot9_1 = slot7_1:GetBuildingAgency()

	pg.ConnectionMgr.GetInstance():Send(21537, {
		build_id = slot3_1,
		area_id = slot4_1,
		add_num = slot5_1
	}, 21538, function (slot0)
		local slot2, slot3, slot5, slot7
		if slot0.result == 0 then
			slot2 = slot9_1:GetBuilding(slot3_1):GetDelegationSlotData(slot4_1)
			slot3 = slot2:GetSlotRoleData()

			slot3:AddCostList(slot0.cost_time_list)
			slot3:AddExtraList(slot0.times_extra)

			slot5 = pg.island_formula[slot2:GetFormulaId()]

			for slot10, slot11 in ipairs(slot5.commission_cost) do
				slot8_1:RemoveItem(slot11[1], (slot11[2] + slot6_1) * slot5_1)
			end

			slot7 = slot7_1:GetCharacterAgency():GetShipById(slot3.ship_id)

			slot7:UpdateEnergy(slot7:GetCurrentEnergy() - math.max(math.floor(slot5.stamina_cost * (1 - IslandProductCostHelper.GetReducePercentInPlace(slot3.ship_id, slot3_1))), 1) * slot5_1)
			slot7:UpdateEnergyBeginRecoverTime(slot3:GetFinishTime())
			slot0_1:sendNotification(GAME.ISLAND_FINISH_DELEGATION_DONE, {
				slotId = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
