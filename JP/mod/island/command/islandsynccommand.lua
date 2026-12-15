local slot0, slot1_0
slot0 = class("IslandSyncCommand", pm.SimpleCommand)

slot1_0 = function(...)
	if false then
		warning(...)
	end
end

slot0.execute = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getBody()
	slot3 = _.map(slot2.data, function (slot0)
		return slot0:Pack()
	end)

	slot1_0("send")
	_.each(slot2.data, function (slot0)
		slot1_0(slot0:toString())
	end)

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21211, {
		island_id = slot2.islandId,
		sync_ob_list = slot3
	})
end

return slot0
