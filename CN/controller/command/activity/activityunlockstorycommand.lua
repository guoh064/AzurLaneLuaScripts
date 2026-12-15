slot0 = class("ActivityUnlockStoryCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = getProxy(ActivityProxy)
	slot3 = slot3:getActivityById(slot2_1.activity_id)

	assert(slot3)

	slot4 = slot3:getConfig("type")
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11202, {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd,
		arg1 = slot2_1.arg1
	}, 11203, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(ActivityProxy):getActivityById(slot2_1.activity_id)
			slot1.data1 = slot1.data1 - 1

			getProxy(ActivityProxy):updateActivity(slot1)
			slot0_1:sendNotification(GAME.ACTIVITY_STORYUNLOCKED_DONE, {
				storyId = slot2_1.arg1
			})
		end
	end)
end

return slot0
