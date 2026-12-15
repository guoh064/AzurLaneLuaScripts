slot0 = class("EducateTriggerSpecEventCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3_1, slot2_1, slot4_1, slot5_1
	slot3_1 = slot1
	slot2_1 = slot1.getBody(slot3_1)
	slot3_1 = slot2_1 and slot2_1.callback
	slot4_1 = slot2_1.eventId
	slot5_1 = pg.child_event_special[slot4_1].type

	pg.ConnectionMgr.GetInstance():Send(27027, {
		spec_events_id = slot4_1
	}, 27028, function (slot0)
		if slot0.result == 0 then
			EducateHelper.UpdateDropsData(slot0.drops)
			getProxy(EducateProxy):GetEventProxy():AddFinishSpecEvent(slot4_1)

			if slot5_1 == EducateSpecialEvent.TYPE_BUBBLE_DISCOUNT then
				getProxy(EducateProxy):GetShopProxy():AddDiscountEventById(slot4_1)
			end

			slot0_1:sendNotification(GAME.EDUCATE_TRIGGER_SPEC_EVENT_DONE, {
				siteId = slot2_1.siteId,
				id = slot4_1,
				type = slot5_1,
				drops = slot0.drops,
				cb = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate trigger specEvent error: ", slot0.result))
		end
	end)
end

return slot0
