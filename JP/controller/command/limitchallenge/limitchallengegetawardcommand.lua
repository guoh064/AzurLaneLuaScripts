slot0 = class("LimitChallengeGetAwardCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot2_1
	slot2_1 = slot1:getBody()
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(24022, {
		challengeids = slot2_1.challengeIDList
	}, 24023, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(LimitChallengeProxy)

			for slot5, slot6 in ipairs(slot2_1.challengeIDList) do
				slot1:setAwarded(slot6)
			end

			pg.m02:sendNotification(LimitChallengeConst.GET_CHALLENGE_AWARD_DONE, {
				awards = PlayerConst.addTranDrop(slot0.drop_list)
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
