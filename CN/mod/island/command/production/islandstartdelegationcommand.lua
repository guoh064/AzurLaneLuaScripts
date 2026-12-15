local slot0_0
slot0_0 = class("IslandStartDelegationCommand", pm.SimpleCommand)
slot0_0.START_DELEGATION = "IslandStartDelegationCommand:START_DELEGATION"

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.build_id
	slot4_1 = slot2.area_id
	slot5_1 = slot2.ship_id
	slot6_1 = slot2.formula_id
	slot7_1 = slot2.num
	slot8_1 = getProxy(IslandProxy):GetIsland()
	slot9_1 = slot8_1:GetBuildingAgency()
	slot10_1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot11_1 = slot2.extraCost
	slot11_1 = slot11_1 or 0

	pg.ConnectionMgr.GetInstance():Send(21501, {
		build_id = slot3_1,
		area_id = slot4_1,
		ship_id = slot5_1,
		formula_id = slot6_1,
		num = slot7_1
	}, 21502, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = slot9_1:GetBuilding(slot3_1)

			slot1:UpdateDeleationRoleDataBySlotId(slot0.ship_appoint.id, slot0.ship_appoint)

			slot2 = slot8_1:GetCharacterAgency():GetShipById(slot5_1)

			slot2:UpdateEnergy(slot0.ship_power)

			slot3 = slot1:GetDelegationSlotData(slot0.ship_appoint.id)

			slot2:UpdateEnergyBeginRecoverTime(slot3:GetRoleDelegateFinishTime())
			slot2:UpdateState(slot3_1 == IslandTechnologyAgency.PLACE_ID and IslandShip.STATE_DELEGATION or IslandShip.STATE_TECHNOLOGY, slot3_1)

			for slot12, slot13 in ipairs(pg.island_formula[slot3:GetFormulaId()].commission_cost) do
				slot10_1:RemoveItem(slot13[1], (slot13[2] + slot11_1) * slot7_1)
			end

			slot8_1:DispatchEvent(slot0_0.START_DELEGATION, {
				build_id = slot3_1,
				ship_id = slot5_1,
				area_id = slot4_1,
				formula_id = slot6_1
			})
			slot0_1:sendNotification(GAME.ISLAND_START_DELEGATION_DONE, {
				slotId = slot4_1
			})
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandStartDelegation(slot5_1, slot3_1, slot4_1, slot6_1, slot7_1))
			PlayerPrefs.SetString(slot0_0.GetLocalKeyForLastData(slot4_1), PackIntToString(slot5_1, slot6_1))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0_0.GetLocalKeyForLastData = function(slot0)
	return "LAST_DELEGATE" .. tostring(slot0) .. "_" .. getProxy(PlayerProxy):getData().id
end

return slot0_0
