slot0 = class("Challenge2InfoRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot7, slot3_1, slot6_1
	slot3_1 = slot1:getBody().callback
	slot5 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)
	slot6_1 = getProxy(ChallengeProxy)

	if not slot5 or slot5:isEnd() then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(24004, {
		activity_id = slot5.id
	}, 24005, function (slot0)
		if slot0.result == 0 then
			slot6_1:updateSeasonChallenge(slot0.current_challenge)

			for slot4, slot5 in ipairs(slot0.user_challenge) do
				slot6_1:updateCurrentChallenge(slot5)
			end

			if slot3_1 then
				slot3_1()
			end

			slot0_1:sendNotification(GAME.CHALLENGE2_INFO_DONE)
		else
			originalPrint("reqquest challenge info fail, data.result: " .. slot0.result)
		end
	end)
end

return slot0
