slot0 = class("GetShipCntCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().callback
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(11800, {
		type = 0
	}, 11801, function (slot0)
		slot3_1(slot0.ship_count)
	end)
end

return slot0
