slot0 = class("GameTrackingCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(10991, {
		infos = slot1:getBody().infos
	})
end

return slot0
