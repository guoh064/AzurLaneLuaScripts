slot0 = class("IslandHeartBeatCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(21215, {
		island_id = slot1:getBody().islandId
	})
end

return slot0
