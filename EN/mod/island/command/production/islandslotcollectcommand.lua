local slot0_0
slot0_0 = class("IslandSlotCollectCommand", pm.SimpleCommand)
slot0_0.START_HAND_COLLECT_DONE = "IslandSlotCollectCommand:START_HAND_COLLECT_DONE"

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.build_id
	slot4_1 = slot2.area_id
	slot5_1 = getProxy(IslandProxy)
	slot5_1 = slot5_1:GetIsland()
	slot6_1 = slot5_1:GetBuildingAgency()
	slot7_1 = slot2.type
	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(21507, {
		build_id = slot3_1,
		area_id = slot4_1,
		type = slot7_1
	}, 21508, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = slot6_1:GetBuilding(slot3_1)
			slot2 = {
				id = slot4_1
			}

			if slot7_1 == 2 then
				slot2 = {
					id = slot4_1
				}
			end

			slot1:GetBuildingCollectData():UpdateCollectRefreshtTime(slot0.refresh_time)
			slot1:GetBuildingCollectData():UpdateGetCollectNum(slot7_1)
			slot1:UpdateCollectDataBySlotId(slot2, slot7_1)
			slot0_1:sendNotification(GAME.ISLAND_DROPMAIN_AWARD, {
				dropData = IslandDropHelper.AddItems(slot0)
			})
			slot5_1:DispatchEvent(slot0_0.START_HAND_COLLECT_DONE, {
				build_id = slot3_1,
				area_id = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0_0
