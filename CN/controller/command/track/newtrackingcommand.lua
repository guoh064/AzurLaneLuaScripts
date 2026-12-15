slot0 = class("NewTrackingCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot5, slot6, slot8
	slot2 = slot1:getBody()
	slot3 = slot2.type
	slot4 = slot2.eventId
	slot5 = slot2.para1
	slot5 = slot5 or ""
	slot6 = slot2.para2
	slot6 = slot6 or ""

	print(slot3, slot4, slot5, slot6)

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(10992, {
		track_type = slot3,
		event_id = slot4,
		para1 = slot5,
		para2 = slot6,
		para3 = slot2.para3 or ""
	})
end

return slot0
