local slot0_0
slot0_0 = class("VoteStoryUtil")
slot0_0.ENTER_SCENE = 1
slot0_0.ENTER_MAIN_STAGE = 2
slot0_0.ENTER_SUB_STAGE = 3
slot0_0.ENTER_SCHEDULE = 4
slot0_0.ENTER_HALL = 5
slot0_0.ENTER_EXCHANGE = 6
slot0_0.END = 7

slot0_0.GetStoryNameByType = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.VOTE_ENTRANCE_ACT_ID)

	if not slot1 or slot1:isEnd() then
		return nil
	end

	return slot1:getConfig("config_client")[slot0 + 2]
end

slot0_0.FinalRaceIsEnd = function()
	local slot0, slot6
	slot0 = pg.activity_vote.all

	for slot4 = #slot0, 1, -1 do
		slot6 = pg.activity_vote[slot0[slot4]]

		if slot6.type == VoteConst.RACE_TYPE_FINAL then
			return pg.TimeMgr.GetInstance():parseTimeFromConfig(slot6.time_vote[2]) <= pg.TimeMgr.GetInstance():GetServerTime()
		end
	end

	return true
end

slot0_0.AllPreheatStoriesPlayed = function()
	if slot0_0.FinalRaceIsEnd() then
		return true
	end

	return _.all(_.map({
		slot0_0.ENTER_SCENE,
		slot0_0.ENTER_MAIN_STAGE,
		slot0_0.ENTER_SUB_STAGE,
		slot0_0.ENTER_SCHEDULE,
		slot0_0.ENTER_HALL,
		slot0_0.ENTER_EXCHANGE
	}, function (slot0)
		return slot0_0.GetStoryNameByType(slot0)
	end), function (slot0)
		return pg.NewStoryMgr.GetInstance():IsPlayed(slot0)
	end)
end

slot0_0.Notify = function(slot0)
	local slot4, slot1_1, slot5_1, slot6_1
	slot1_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_VOTE)

	if not slot1_1 or slot1_1:isEnd() then
		slot0_0.HandleEndStory()

		return
	end

	slot4 = pg.activity_vote[slot1_1:getConfig("config_id")].type == VoteConst.RACE_TYPE_PRE
	slot5_1 = {}
	slot6_1 = {}

	if slot0 == slot0_0.ENTER_SCENE then
		slot0_0.CollectEnterStory(slot4, slot5_1)
		slot0_0.CollectEnterGuide(slot4, slot6_1)
	elseif slot4 and slot0 == slot0_0.ENTER_MAIN_STAGE then
		slot0_0.CollectEnterMainStory(slot5_1)
	elseif slot4 and slot0 == slot0_0.ENTER_SUB_STAGE then
		slot0_0.CollectEnterSubStory(slot5_1)
	elseif slot4 and slot0 == slot0_0.ENTER_SCHEDULE then
		slot0_0.CollectEnterScheduleStory(slot5_1)
	elseif slot4 and slot0 == slot0_0.ENTER_HALL then
		slot0_0.CollectEnterHallStory(slot5_1)
	elseif slot4 and slot0 == slot0_0.ENTER_EXCHANGE then
		slot0_0.CollectEnterExchangeStory(slot5_1)
	end

	seriesAsync({
		function (slot0)
			slot0_0.Play(slot5_1, slot0)
		end,
		function (slot0)
			slot0_0.HandleCurrActStory(slot1_1, slot0)
		end,
		function (slot0)
			slot0_0.HandleGuide(slot6_1, slot0)
		end
	})
end

slot0_0.HandleGuide = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7_1 in ipairs(slot0) do
		table.insert(slot2, function (slot0)
			pg.NewGuideMgr.GetInstance():Play(slot7_1, nil, slot0)
		end)
	end

	seriesAsync(slot2, slot1)
end

slot0_0.HandleCurrActStory = function(slot0, slot1)
	if slot0_0.AllPreheatStoriesPlayed() then
		slot0_0.Play({
			slot0:getConfig("config_client")[1]
		}, slot1)
	else
		slot1()
	end
end

slot0_0.PreRaceIsEnd = function()
	local slot0
	slot0 = nil

	for slot4, slot5 in ipairs(pg.activity_vote.all) do
		if pg.activity_vote[slot5].type == VoteConst.RACE_TYPE_PRE then
			slot0 = slot5

			break
		end
	end

	if not slot0 then
		return false
	end

	return pg.TimeMgr.GetInstance():parseTimeFromConfig(pg.activity_vote[slot0].time_vote[2]) <= pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.HandleEndStory = function()
	if getProxy(VoteProxy):IsAllRaceEnd() then
		slot0_0.Play({
			slot0_0.GetStoryNameByType(slot0_0.END)
		})
	elseif slot0_0.PreRaceIsEnd() then
		slot0_0.Play(_.map({
			slot0_0.ENTER_SCENE,
			slot0_0.ENTER_MAIN_STAGE,
			slot0_0.ENTER_SUB_STAGE,
			slot0_0.ENTER_SCHEDULE,
			slot0_0.ENTER_HALL,
			slot0_0.ENTER_EXCHANGE
		}, function (slot0)
			return slot0_0.GetStoryNameByType(slot0)
		end))
	end
end

slot0_0.CollectEnterGuide = function(slot0, slot1)
	if slot0 and not pg.NewStoryMgr.GetInstance():IsPlayed(slot0_0.GetStoryNameByType(slot0_0.ENTER_SCENE)) then
		table.insert(slot1, "NG0042")
	end
end

slot0_0.CollectEnterStory = function(slot0, slot1)
	if slot0 then
		table.insert(slot1, slot0_0.GetStoryNameByType(slot0_0.ENTER_SCENE))
	else
		for slot7, slot8 in ipairs(_.map({
			slot0_0.ENTER_SCENE,
			slot0_0.ENTER_MAIN_STAGE,
			slot0_0.ENTER_SUB_STAGE,
			slot0_0.ENTER_SCHEDULE,
			slot0_0.ENTER_HALL,
			slot0_0.ENTER_EXCHANGE
		}, function (slot0)
			return slot0_0.GetStoryNameByType(slot0)
		end)) do
			table.insert(slot1, slot8)
		end

		for slot8, slot9 in ipairs(slot0_0.GetPrevRaceStories()) do
			table.insert(slot1, slot9)
		end
	end
end

slot0_0.GetPrevRaceStories = function()
	local slot0, slot7
	slot0 = {}
	slot1 = pg.TimeMgr.GetInstance():GetServerTime()

	for slot5, slot6 in ipairs(pg.activity_template.all) do
		slot7 = pg.activity_template[slot6]

		if slot7.type == ActivityConst.ACTIVITY_TYPE_VOTE and pg.TimeMgr.GetInstance():parseTimeFromConfig(slot7.time[3]) < slot1 then
			table.insert(slot0, slot7.config_client[1])
		end
	end

	return slot0
end

slot0_0.CollectEnterMainStory = function(slot0)
	table.insert(slot0, slot0_0.GetStoryNameByType(slot0_0.ENTER_MAIN_STAGE))
end

slot0_0.CollectEnterSubStory = function(slot0)
	table.insert(slot0, slot0_0.GetStoryNameByType(slot0_0.ENTER_SUB_STAGE))
end

slot0_0.CollectEnterScheduleStory = function(slot0)
	table.insert(slot0, slot0_0.GetStoryNameByType(slot0_0.ENTER_SCHEDULE))
end

slot0_0.CollectEnterHallStory = function(slot0)
	table.insert(slot0, slot0_0.GetStoryNameByType(slot0_0.ENTER_HALL))
end

slot0_0.CollectEnterExchangeStory = function(slot0)
	table.insert(slot0, slot0_0.GetStoryNameByType(slot0_0.ENTER_EXCHANGE))
end

slot0_0.Play = function(slot0, slot1)
	local slot3
	slot3 = {}

	for slot7, slot8_1 in ipairs(_.select(slot0, function (slot0)
		return not pg.NewStoryMgr.GetInstance():IsPlayed(slot0)
	end)) do
		table.insert(slot3, function (slot0)
			pg.NewStoryMgr.GetInstance():Play(slot8_1, slot0)
		end)
	end

	seriesAsync(slot3, slot1)
end

return slot0_0
