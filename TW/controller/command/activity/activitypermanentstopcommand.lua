slot0 = class("ActivityPermanentStopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.activity_id
	slot4_1 = slot2.callback
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11208, {
		typ = 2,
		activity_id = slot3_1
	}, 11209, function (slot0)
		if slot0.result == 0 then
			getProxy(ActivityPermanentProxy):StopNowActivity(slot3_1)

			if getProxy(ActivityProxy):RawGetActivityById(slot3_1) then
				getProxy(ActivityProxy):deleteActivityById(slot3_1)
			end

			slot0_1:sendNotification(GAME.ACTIVITY_PERMANENT_STOP_DONE, {
				activity_id = slot3_1
			})
			existCall(slot4_1)
		else
			warning("error permanent")
		end
	end)
end

return slot0
