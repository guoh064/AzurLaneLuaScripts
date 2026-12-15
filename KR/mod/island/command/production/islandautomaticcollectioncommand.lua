slot0 = class("IslandAutomaticCollectionCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot11, slot3_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot6_1 = slot2.gatherData
	slot7_1 = getProxy(IslandProxy)
	slot7_1 = slot7_1:GetIsland()
	slot8_1 = slot7_1:GetBuildingAgency()
	slot9_1 = getProxy(IslandProxy)
	slot9_1 = slot9_1:GetIsland()
	slot9_1 = slot9_1:GetInventoryAgency()

	slot10_1 = function(slot0)
		local slot1, slot2
		slot1 = pairs
		slot2 = slot6_1
		slot2 = slot2 or {}

		for slot4, slot5 in slot1(slot2) do
			if slot5.id == slot0 then
				return slot5.pos
			end
		end

		return nil
	end

	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(21539, {
		type = slot3_1 - 1,
		ship_list = slot2.ship_list
	}, 21540, function (slot0)
		local slot1, slot2, slot6, slot7
		if slot0.result == 0 then
			slot1 = ipairs
			slot2 = slot0.ship_list or {}

			for slot4, slot5 in slot1(slot2) do
				slot6 = slot7_1:GetCharacterAgency():GetShipById(slot5.ship_id)

				slot6:UpdateEnergy(slot5.cur_power)
				slot6:UpdateEnergyBeginRecoverTime(slot5.recover_time)
				slot6:AddExp(slot5.add_exp)
			end

			slot1 = ipairs
			slot2 = slot0.gather_list or {}

			for slot4, slot5 in slot1(slot2) do
				slot6 = slot10_1(slot5)

				if slot6 then
					slot7_1:DispatchEvent(IslandGatherCollectAgency.RemoveGatherUnit, {
						unitId = slot6
					})
				end
			end

			slot1 = ipairs
			slot2 = slot0.build_refresh or {}

			for slot4, slot5 in slot1(slot2) do
				slot6 = slot8_1:GetBuilding(slot5.build_id)
				slot7 = slot6:GetBuildingCollectData()

				slot7:SetAllTakeColelct()
				slot7:UpdateCollectRefreshtTime(slot5.refresh_time)

				for slot11, slot12 in pairs(slot7:GetCollectSlotDatasDic()) do
					slot6:UpdateCollectDataBySlotId({
						id = slot12.id
					}, 1)
				end
			end

			slot0_1:sendNotification(GAME.ISLAND_TAKE_AUTO_COLLECTION_DONE, {
				dropData = IslandDropHelper.AddItems(slot0),
				selectType = slot3_1
			})
			slot9_1:RemoveItem(1, slot0.cost_gold)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
