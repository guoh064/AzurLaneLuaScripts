local slot0_0
slot0_0 = class("LinerActivity", import("model.vo.Activity"))

slot0_0.Ctor = function(slot0, slot1)
	local slot2, slot3
	slot0_0.super.Ctor(slot0, slot1)

	slot0.curFinishEvents = {}
	slot2 = ipairs
	slot3 = slot1.date1_key_value_list or {}

	for slot5, slot6 in slot2(slot3) do
		if not slot0.curFinishEvents[slot6.key] then
			slot0.curFinishEvents[slot6.key] = {}
		end

		table.insert(slot0.curFinishEvents[slot6.key], slot6.value)
	end

	slot0.timeGroupIds = slot0:getConfig("config_data")[1]
	slot0.roomGroupIds = slot0:getConfig("config_data")[2]
	slot0.eventGroupIds = slot0:getConfig("config_data")[3]
	slot0.times = {}
	slot0.timeMaxIdx = 1
	slot0.timeIdx2Day = {}
	slot2 = 1

	for slot6, slot7 in ipairs(slot0.timeGroupIds) do
		for slot11, slot12 in ipairs(pg.activity_liner_time_group[slot7].ids) do
			slot0.timeMaxIdx = slot2
			slot0.times[slot2] = LinerTime.New(slot12)
			slot0.timeIdx2Day[slot2] = slot6
			slot2 = slot2 + 1
		end
	end

	if slot0.data2 == 0 then
		slot0.data2 = 1
	end
end

slot0_0.GetTimeGroupIds = function(slot0)
	return slot0.timeGroupIds
end

slot0_0.GetRoomGroupIds = function(slot0)
	return slot0.roomGroupIds
end

slot0_0.GetEventGroupIds = function(slot0)
	return slot0.eventGroupIds
end

slot0_0.UpdateRoomIdx = function(slot0, slot1)
	slot0.data2 = slot1 and 1 or slot0.data2 + 1
end

slot0_0.GetRoomIdx = function(slot0)
	return slot0.data2
end

slot0_0.UpdateTimeIdx = function(slot0)
	slot0.data1 = slot0.data1 + 1

	slot0:ClearCurEventInfo()
end

slot0_0.GetCurIdx = function(slot0)
	return math.min(slot0.data1, slot0.timeMaxIdx)
end

slot0_0.GetTimeMaxIdx = function(slot0)
	return slot0.timeMaxIdx
end

slot0_0.IsFinishAllTime = function(slot0)
	return slot0.timeMaxIdx < slot0.data1
end

slot0_0.GetFinishTimeIds = function(slot0)
	local slot1
	slot1 = {}
	slot2 = slot0:GetCurIdx()

	for slot6 = 1, slot0.data1 - 1 do
		table.insert(slot1, slot0.times[slot6].id)
	end

	return slot1
end

slot0_0.GetDayByIdx = function(slot0, slot1)
	return slot0.timeIdx2Day[slot1]
end

slot0_0.GetTimeByIdx = function(slot0, slot1)
	return slot0.times[slot1]
end

slot0_0.GetCurTime = function(slot0)
	return slot0.times[slot0:GetCurIdx()]
end

slot0_0.CheckTimeFinish = function(slot0_1, slot1_1)
	local slot4, slot2_1
	slot2_1 = slot1_1 or slot0_1:GetCurTime()
	slot4 = slot2_1:GetType()

	return switch(slot4, {
		[LinerTime.TYPE.TARGET] = function ()
			return pg.NewStoryMgr.GetInstance():IsPlayed(slot2_1:GetStory())
		end,
		[LinerTime.TYPE.EXPLORE] = function ()
			return slot0_1:GetRemainExploreCnt() == 0
		end,
		[LinerTime.TYPE.EVENT] = function ()
			if slot0_1:GetRoomIdx() ~= #slot2_1:GetParamInfo() then
				return false
			else
				return slot0_1:CheckRoomFinish(slot1_1)
			end
		end,
		[LinerTime.TYPE.STORY] = function ()
			return pg.NewStoryMgr.GetInstance():IsPlayed(slot2_1:GetStory())
		end
	}, function ()
		return false
	end)
end

slot0_0.CheckRoomFinish = function(slot0, slot1)
	local slot2, slot4_1
	slot2 = slot1 or slot0:GetCurTime()

	if slot2:GetType() ~= LinerTime.TYPE.EVENT then
		return false
	end

	slot4_1 = slot2:GetParamInfo()[slot0:GetRoomIdx()]

	if slot4_1[2] == LinerTime.EVENT_SUB_TYPE.CLUE then
		local slot5_1
		slot5_1 = slot0:GetCurEventInfo()

		return underscore.all(slot4_1[4], function (slot0)
			local slot1
			slot1 = slot4_1[1]

			if not slot5_1[slot1] then
				return false
			end

			return table.contains(slot5_1[slot1], slot0)
		end)
	elseif slot4_1[2] == LinerTime.EVENT_SUB_TYPE.STORY then
		return pg.NewStoryMgr.GetInstance():IsPlayed(slot4_1[3])
	end

	return false
end

slot0_0.GetRemainExploreCnt = function(slot0)
	local slot1
	slot1 = 0

	for slot5 = 1, slot0:GetCurIdx() do
		slot1 = slot1 + slot0.times[slot5]:GetExploreCnt()
	end

	return slot1 - #slot0:GetExploredRoomIds()
end

slot0_0.GetTimeId2ExploredIds = function(slot0)
	local slot1, slot2, slot3, slot8, slot9
	slot1 = {}
	slot2 = 1
	slot3 = slot0:GetExploredRoomIds()

	for slot7 = 1, slot0:GetCurIdx() do
		slot8 = slot0.times[slot7]

		if slot8:GetType() == LinerTime.TYPE.EXPLORE then
			slot1[slot8.id] = {}
			slot9 = slot8:GetExploreCnt()
			slot13 = #slot3

			for slot13 = slot2, math.min(slot2 + slot9 - 1, slot13) do
				table.insert(slot1[slot8.id], slot3[slot13])
			end

			slot2 = slot2 + slot9
		end
	end

	return slot1
end

slot0_0.GetExploredRoomIds = function(slot0)
	return slot0.data4_list
end

slot0_0.AddExploredRoom = function(slot0, slot1)
	table.insert(slot0:GetExploredRoomIds(), slot1)
end

slot0_0.GetCurEventInfo = function(slot0)
	return slot0.curFinishEvents
end

slot0_0.ClearCurEventInfo = function(slot0)
	slot0.curFinishEvents = {}
end

slot0_0.AddEvent = function(slot0, slot1, slot2)
	if not slot0.curFinishEvents[slot1] then
		slot0.curFinishEvents[slot1] = {}
	end

	table.insert(slot0.curFinishEvents[slot1], slot2)
end

slot0_0.GetFinishEventIds = function(slot0)
	local slot1
	slot1 = {}

	for slot5 = 1, slot0:GetCurIdx() - 1 do
		slot1 = table.mergeArray(slot1, slot0.times[slot5]:GetEventIds(), true)
	end

	for slot5, slot6 in pairs(slot0:GetCurEventInfo()) do
		slot1 = table.mergeArray(slot1, slot6, true)
	end

	return slot1
end

slot0_0.AddTimeAwardFlag = function(slot0, slot1)
	slot0.data1_list[slot1] = 1
end

slot0_0.IsGotTimeAward = function(slot0, slot1)
	return slot0.data1_list[slot1] and slot0.data1_list[slot1] ~= 0
end

slot0_0.AddRoomAwardFlag = function(slot0, slot1)
	slot0.data2_list[slot1] = 1
end

slot0_0.IsGotRoomAward = function(slot0, slot1)
	return slot0.data2_list[slot1] and slot0.data2_list[slot1] ~= 0
end

slot0_0.AddEventAwardFlag = function(slot0, slot1, slot2)
	slot0.data3_list[slot1] = slot2
end

slot0_0.IsGotEventAward = function(slot0, slot1)
	return slot0.data3_list[slot1] and slot0.data3_list[slot1] ~= 0
end

slot0_0.GetEventAwardFlag = function(slot0, slot1)
	return slot0.data3_list[slot1]
end

slot0_0.GetAllExploreRoomIds = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.roomGroupIds) do
		slot1 = table.mergeArray(slot1, pg.activity_liner_room_group[slot6].ids, true)
	end

	return slot1
end

slot0_0.GetBgmName = function(slot0)
	if slot0:IsFinishAllTime() and pg.NewStoryMgr.GetInstance():IsPlayed(slot0:getConfig("config_client").endingstory[1]) then
		return slot0:GetCurTime():GetBgm(slot0:GetReallyTimeType(os.date("*t", os.time()).hour))
	else
		return slot0:GetCurTime():GetBgm()
	end
end

slot0_0.GetReallyTimeType = function(slot0, slot1)
	local slot8
	for slot6, slot7 in ipairs(slot0:getConfig("config_client").endingtime) do
		slot8 = slot7[1]

		if slot8[1] <= slot1 and slot1 < slot8[2] then
			return slot7[2]
		end
	end

	return LinerTime.BG_TYPE.DAY
end

return slot0_0
