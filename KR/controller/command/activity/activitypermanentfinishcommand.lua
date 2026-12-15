slot0 = class("ActivityPermanentFinishCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().activity_id
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(11208, {
		typ = 1,
		activity_id = slot3_1
	}, 11209, function (slot0)
		if slot0.result == 0 then
			getProxy(ActivityPermanentProxy):finishNowActivity(slot3_1)
			getProxy(ActivityProxy):deleteActivityById(slot3_1)
			slot0_1:sendNotification(GAME.ACTIVITY_PERMANENT_FINISH_DONE, {
				activity_id = slot3_1
			})
		else
			warning("error permanent")
		end
	end)
end

return slot0
