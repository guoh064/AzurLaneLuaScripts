slot0 = class("ClickMingShiCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(PlayerProxy)
	slot4_1 = slot3_1:getData()
	slot4_1.mingshiCount = slot4_1.mingshiCount + 1
	slot5 = getProxy(ActivityProxy):getActivityById(mingshiActivityId)

	if slot5 and not slot5:isEnd() and not LOCK_CLICK_MINGSHI and getProxy(TaskProxy):getmingshiTaskID(slot4_1.mingshiCount) > 0 then
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = mingshiActivityId
		})
	end

	if slot4_1.mingshiflag >= 2 then
		slot3_1:updatePlayer(slot4_1)

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(11506, {
		state = 0
	}, 11507, function (slot0)
		if slot0.result == 0 then
			slot4_1.chargeExp = slot4_1.chargeExp + 5
			slot4_1.mingshiflag = slot4_1.mingshiflag + 1

			slot0_1:sendNotification(GAME.CLICK_MING_SHI_SUCCESS)
		else
			slot4_1.mingshiflag = 2
		end

		slot3_1:updatePlayer(slot4_1)
	end)
end

return slot0
