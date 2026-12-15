slot0 = class("IslandSyncControlCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(21209, {
		island_id = slot2_1.islandId,
		obj_id = slot2_1.objId,
		slot_id = slot2_1.slotId,
		op = slot2_1.op,
		status = slot2_1.status,
		type = slot2_1.type
	}, 21210, function (slot0)
		existCall(slot2_1.onResult, slot0.result)
	end)
end

return slot0
