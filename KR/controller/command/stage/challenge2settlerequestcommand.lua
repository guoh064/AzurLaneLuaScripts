slot0 = class("Challenge2SettleRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot5
	slot2 = slot1:getBody()
	slot4 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)

	if not slot4 or slot4:isEnd() then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(24009, {
		activity_id = slot4.id
	}, 24010, function (slot0)
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.CHALLENGE2_SETTLE_DONE)
		end
	end)
end

return slot0
