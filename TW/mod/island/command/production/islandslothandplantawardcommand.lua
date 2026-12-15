local slot0_0
slot0_0 = class("IslandSlotHandPlantAwardCommand", pm.SimpleCommand)
slot0_0.START_HANDPLANT_AWARD_DONE = "IslandSlotHandPlantCommand:START_HANDPLANT_AWARD_DONE"

slot0_0.execute = function(slot0_1, slot1)
	local slot8, slot3_1, slot5_1, slot6_1, slot7_1
	slot3_1 = slot1:getBody().slot_list
	slot5_1 = pg.island_production_slot[slot3_1[1]].place
	slot6_1 = getProxy(IslandProxy)
	slot6_1 = slot6_1:GetIsland()
	slot7_1 = slot6_1:GetBuildingAgency()
	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(21511, {
		build_id = slot5_1,
		area_ids = slot3_1
	}, 21512, function (slot0)
		local slot1, slot3
		if slot0.result == 0 then
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.drop_list) do
				table.insert(slot1, slot6)
			end

			slot0_1:sendNotification(GAME.ISLAND_DROPMAIN_AWARD, {
				dropData = IslandDropHelper.AddItems({
					drop_list = slot1
				})
			})

			slot3 = slot7_1:GetBuilding(slot5_1)

			for slot7, slot8 in ipairs(slot3_1) do
				slot3:UpdateHandPlantDataBySlotId({
					formula_id = 0,
					end_time = 0,
					state = 0,
					id = slot8
				})
				slot6_1:DispatchEvent(slot0_0.START_HANDPLANT_AWARD_DONE, {
					build_id = slot5_1,
					area_id = slot8
				})
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0_0
