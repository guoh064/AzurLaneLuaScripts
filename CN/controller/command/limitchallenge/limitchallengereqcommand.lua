slot0 = class("LimitChallengeReqCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4
	slot2 = slot1:getBody()
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(24020, {
		type = 1
	}, 24021, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(LimitChallengeProxy)

			slot1:setTimeDataFromServer(slot0.times)
			slot1:setAwardedDataFromServer(slot0.awards)
			slot1:setCurMonthPassedIDList(slot0.pass_ids)
			slot0_1:sendNotification(LimitChallengeConst.REQ_CHALLENGE_INFO_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
