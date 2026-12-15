local slot0_0
slot0_0 = class("MainRequestVoteInfoSequence")

slot0_0.Execute = function(slot0_1, slot1)
	if not slot0_1:ExistVoteAct() then
		slot1()

		return
	end

	seriesAsync({
		function (slot0)
			slot0_1:RequestMainStage(slot0)
		end,
		function (slot0)
			slot0_1:RequestFunStage(slot0)
		end
	}, slot1)
end

slot0_0.ExistVoteAct = function(slot0)
	return MainVoteEntranceBtn.New():InShowTime()
end

slot0_0.RequestMainStage = function(slot0, slot1_1)
	local slot2
	slot2 = _.detect(pg.activity_vote.all, function (slot0)
		local slot1
		slot1 = pg.activity_vote[slot0]

		return pg.TimeMgr.GetInstance():inTime(slot1.time_vote) and slot1.is_in_game == 1 and slot1.type ~= VoteConst.RACE_TYPE_FUN
	end)

	if not slot2 or not slot0:ShouldRequestMainStage(slot2) then
		slot1_1()

		return
	end

	pg.m02:sendNotification(GAME.FETCH_VOTE_INFO, {
		voteId = slot2,
		callback = function ()
			slot0_0.lastRequestTime = pg.TimeMgr.GetInstance():GetServerTime()

			slot1_1()
		end
	})
end

slot0_0.ShouldRequestMainStage = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = getProxy(VoteProxy):RawGetVoteGroupByConfigId(slot1)
	slot3 = pg.TimeMgr.GetInstance():GetServerTime()

	if slot2 then
		slot4 = slot3 - (slot0_0.lastRequestTime or 0)

		if VoteConst.RankExpiredTime >= slot4 and slot2 then
			if slot2.configId == slot1 then
				slot4 = false
			end
		end
	else
		slot4 = true
	end

	return slot4
end

slot0_0.RequestFunStage = function(slot0, slot1_1)
	local slot2
	slot2 = _.detect(pg.activity_vote.all, function (slot0)
		local slot1
		slot1 = pg.activity_vote[slot0]

		return pg.TimeMgr.GetInstance():inTime(slot1.time_vote) and slot1.is_in_game == 1 and slot1.type == VoteConst.RACE_TYPE_FUN
	end)

	if not slot2 or not slot0:ShouldRequestFunStage(slot2) then
		slot1_1()

		return
	end

	pg.m02:sendNotification(GAME.FETCH_VOTE_INFO, {
		voteId = slot2,
		callback = function ()
			slot0_0.lastRequestTimeForFun = pg.TimeMgr.GetInstance():GetServerTime()

			slot1_1()
		end
	})
end

slot0_0.ShouldRequestFunStage = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = getProxy(VoteProxy):RawGetVoteGroupByConfigId(slot1)
	slot3 = pg.TimeMgr.GetInstance():GetServerTime()

	if slot2 then
		slot4 = slot3 - (slot0_0.lastRequestTimeForFun or 0)

		if VoteConst.RankExpiredTime >= slot4 and slot2 then
			if slot2.configId == slot1 then
				slot4 = false
			end
		end
	else
		slot4 = true
	end

	return slot4
end

return slot0_0
