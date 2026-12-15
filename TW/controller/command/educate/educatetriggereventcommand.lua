slot0 = class("EducateTriggerEventCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback
	slot4_1 = slot2.eventId

	pg.ConnectionMgr.GetInstance():Send(27016, {
		eventid = slot4_1
	}, 27017, function (slot0)
		if slot0.result == 0 then
			EducateHelper.UpdateDropsData(slot0.drops)
			getProxy(EducateProxy):GetEventProxy():RemoveEvent(slot4_1)
			slot0_1:sendNotification(GAME.EDUCATE_TRIGGER_EVENT_DONE, {
				id = slot4_1,
				drops = slot0.drops,
				cb = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate trigger event error: ", slot0.result))
		end
	end)
end

return slot0
