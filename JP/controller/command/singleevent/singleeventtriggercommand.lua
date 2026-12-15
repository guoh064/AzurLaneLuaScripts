slot0 = class("SingleEventTriggerCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(11202, {
		cmd = 1,
		activity_id = slot2_1.actId,
		arg1 = slot2_1.eventId
	}, 11203, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = getProxy(ActivityProxy):getActivityById(slot2_1.actId)

			slot1:AddFinishEvent(slot2_1.eventId)
			getProxy(ActivityProxy):updateActivity(slot1)

			slot2 = PlayerConst.addTranDrop(slot0.award_list)

			pg.m02:sendNotification(GAME.SINGLE_EVENT_TRIGGER_DONE, {
				activity = slot1,
				eventId = slot2_1.eventId,
				awards = slot2
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("Trigger single event failed:" .. slot0.result)
		end
	end)
end

return slot0
