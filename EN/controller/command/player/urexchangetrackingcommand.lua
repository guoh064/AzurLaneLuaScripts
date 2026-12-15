slot0 = class("UrExchangeTrackingCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot6
	slot2 = slot1:getBody()
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(11212, {
		track_typ = slot2.trackType,
		ship_tid = slot2.arg1,
		from = slot2.arg2
	})
end

return slot0
