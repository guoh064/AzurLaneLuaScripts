slot0 = class("EnterMapCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.callback
	getProxy(IslandProxy).isSwitchMaProcess = true
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21213, {
		island_id = slot2_1.islandId,
		map_id = slot2_1.mapId
	}, 21214, function (slot0)
		local slot1, slot2
		getProxy(IslandProxy).isSwitchMaProcess = false

		if slot0.result == 0 then
			slot1 = slot0_1:IsSelf(slot2_1.islandId)
			slot2 = slot1 and getProxy(IslandProxy):GetIsland()
			slot2 = slot2 or getProxy(IslandProxy):GetSharedIsland()

			slot2:GetWildCollectAgency():InitGatherData(slot0, slot2_1.islandId, slot1)
			slot2:GetVisitorAgency():InitMapVisitorList(slot2_1.mapId)
			slot2:GetActivityNpcAgency():InitNpcList(slot0.npc_list or {})
			slot2:GetInteractSyncAgency():ApplyMapSnapshot(slot0.object_list, slot2_1.mapId)
			existCall(slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.IsSelf = function(slot0, slot1)
	return getProxy(PlayerProxy):getRawData().id == slot1
end

return slot0
