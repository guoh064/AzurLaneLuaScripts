slot0 = class("Challenge2ResetRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot7, slot2_1, slot3_1, slot6_1
	slot2_1 = slot1:getBody().mode
	slot3_1 = slot1:getBody().isInfiniteSeasonClear
	slot5 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)

	if not slot5 or slot5:isEnd() then
		return
	end

	slot6_1 = getProxy(ChallengeProxy)
	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(24011, {
		activity_id = slot5.id,
		mode = slot2_1
	}, 24012, function (slot0)
		if slot0.result == 0 then
			slot6_1:getUserChallengeInfoList()[slot2_1] = nil

			if slot3_1 == true then
				slot6_1:setCurMode(ChallengeProxy.MODE_CASUAL)
			end

			slot0_1:sendNotification(GAME.CHALLENGE2_RESET_DONE)
		end
	end)
end

return slot0
