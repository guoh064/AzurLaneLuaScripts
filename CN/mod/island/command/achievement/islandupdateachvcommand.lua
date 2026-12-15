slot0 = class("IslandUpdateAchvCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21052, {
		event_list = slot1:getBody().records
	})
end

return slot0
