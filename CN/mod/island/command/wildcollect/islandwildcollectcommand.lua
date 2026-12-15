slot0 = class("IslandWildCollectCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot7, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.fragment_id
	slot5_1 = slot2.unitId
	slot6_1 = getProxy(IslandProxy)
	slot6_1 = slot6_1:GetIsland()
	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21529, {
		island_id = slot2.island_id,
		fragment_id = slot4_1
	}, 21530, function (slot0)
		if slot0.result == 0 then
			slot6_1:GetWildCollectAgency():AddCollectFragment(slot4_1)
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandWildCollect(slot4_1))
			slot6_1:DispatchEvent(IslandGatherCollectAgency.RemoveGatherUnit, {
				unitId = slot5_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
