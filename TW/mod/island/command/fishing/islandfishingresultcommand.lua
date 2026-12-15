slot0 = class("IslandFishingResultCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot10, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.callback
	slot4_1 = slot2.fishId
	slot5_1 = slot2.weight
	slot6_1 = slot2.cupType
	slot8_1 = slot2.op
	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(21062, {
		island_id = slot2.islandId,
		point_id = slot2.fishPointId,
		end_result = slot8_1
	}, 21063, function (slot0)
		if slot0.result == 0 then
			if slot8_1 == IslandConst.FISHING_OP_SUCCESS then
				getProxy(IslandProxy):GetIsland():GetFishingAgency():AddFish(slot4_1, slot5_1, slot6_1)
				IslandBookHelper.OnFishingEnd(slot4_1)
			end

			if slot3_1 then
				slot3_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
