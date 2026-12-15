local slot0_0
slot0_0 = class("IslandFinishDelegationCommand", pm.SimpleCommand)
slot0_0.END_DELEGATION = "IslandFinishDelegationCommand:END_DELEGATION"

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.build_id
	slot4_1 = slot2.area_id
	slot5_1 = getProxy(IslandProxy)
	slot5_1 = slot5_1:GetIsland()
	slot6_1 = slot5_1:GetBuildingAgency()
	slot7_1 = slot5_1:GetCharacterAgency()
	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(21503, {
		build_id = slot3_1,
		area_id = slot4_1
	}, 21504, function (slot0)
		local slot1, slot2, slot3, slot4, slot6, slot7
		if slot0.result == 0 then
			slot1 = slot6_1:GetBuilding(slot3_1)

			if slot0.return_num and slot0.return_num > 0 then
				slot4 = slot1:GetDelegationSlotData(slot4_1):GetSlotRoleData():GetReturnExtraNum(slot0.return_num)
				slot6 = {}

				for slot10, slot11 in ipairs(pg.island_formula[slot1:GetDelegationSlotData(slot4_1):GetFormulaId()].commission_cost) do
					table.insert(slot6, {
						type = DROP_TYPE_ISLAND_ITEM,
						id = slot11[1],
						number = slot11[2] * slot0.return_num + slot4
					})
				end

				slot7 = IslandDropHelper.AddItems({
					drop_list = slot6
				})
			end

			slot1:UpdateDeleationRoleDataBySlotId(slot4_1, nil)

			slot2 = nil

			if #slot0.award > 0 then
				slot2 = true

				slot1:UpdateDeleationRewardDataBySlotId(slot4_1, slot0.award[1])
			end

			slot3 = slot7_1:GetShipById(slot0.ship_id)

			slot3:AddExp(slot0.add_exp)

			slot4 = nil

			if slot0.return_num ~= 0 then
				if slot0.add_exp > 0 then
					slot4 = {
						addShipId = slot0.ship_id,
						addExp = slot0.add_exp
					}
				end

				slot3:UpdateEnergy(slot0.cur_energy)
				slot3:UpdateEnergyBeginRecoverTime(slot0.recover_time)
			end

			slot5_1:DispatchEvent(slot0_0.END_DELEGATION, {
				build_id = slot3_1,
				ship_id = slot0.ship_id,
				area_id = slot4_1,
				remainReward = slot2
			})
			slot0_1:sendNotification(GAME.ISLAND_FINISH_DELEGATION_DONE, {
				slotId = slot4_1,
				addShipExpData = slot4
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0_0
