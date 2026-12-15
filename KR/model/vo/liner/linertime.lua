local slot0_0
slot0_0 = class("LinerTime", import("model.vo.BaseVO"))
slot0_0.TYPE = {
	EVENT = 3,
	STORY = 4,
	TARGET = 1,
	EXPLORE = 2
}
slot0_0.EVENT_SUB_TYPE = {
	STORY = 2,
	CLUE = 1
}
slot0_0.BG_TYPE = {
	DAY = "day",
	NIGTH = "night",
	AURORA = "aurora",
	DUSK = "dusk"
}

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1
	slot0.configId = slot0.id
end

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_liner_time
end

slot0_0.GetTime = function(slot0)
	return slot0:getConfig("time")
end

slot0_0.GetStartTimeDesc = function(slot0)
	local slot1
	slot1 = slot0:GetTime()[1]
	slot3 = slot1 < 12 and "AM" or "PM"

	if slot1 > 12 then
		slot1 = slot1 - 12
	end

	return slot1 .. ":00 " .. slot3
end

slot0_0.GetEndTimeDesc = function(slot0)
	local slot1
	slot1 = slot0:GetTime()[2]
	slot3 = slot1 < 12 and "AM" or "PM"

	if slot1 > 12 then
		slot1 = slot1 - 12
	end

	return slot1 .. ":00 " .. slot3
end

slot0_0.GetLogDesc = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetTime()[1]
	slot2 = slot0:GetTime()[2] - 1
	slot3 = slot1 < 12 and "AM" or "PM"
	slot4 = slot2 < 12 and "AM" or "PM"
	slot5 = slot1 > 12 and slot1 - 12 or slot1

	if slot2 > 12 then
		slot2 = slot2 - 12
	end

	return string.format("%d:00 %s~%d:59 %s", slot5, slot3, slot2, slot4)
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.GetEventSubType = function(slot0, slot1_1)
	local slot2
	assert(slot0:GetType() == slot0_0.TYPE.EVENT, "error type")

	slot2 = underscore.detect(slot0:GetParamInfo(), function (slot0)
		return slot0[1] == slot1_1
	end)

	assert(slot2, "error roomId")

	return slot2[2]
end

slot0_0.GetParamInfo = function(slot0)
	return slot0:getConfig("param")
end

slot0_0.GetTargetRoomIds = function(slot0_1)
	local slot3, slot1_1
	slot1_1 = {}
	slot3 = slot0_1:GetType()

	switch(slot3, {
		[slot0_0.TYPE.TARGET] = function ()
			table.insert(slot1_1, tonumber(slot0_1:GetParamInfo()[1]))
		end,
		[slot0_0.TYPE.EXPLORE] = function ()
		end,
		[slot0_0.TYPE.EVENT] = function ()
			for slot3, slot4 in ipairs(slot0_1:GetParamInfo()) do
				table.insert(slot1_1, slot4[1])
			end
		end,
		[slot0_0.TYPE.STORY] = function ()
			table.insert(slot1_1, tonumber(slot0_1:GetParamInfo()[1]))
		end
	})

	return slot1_1
end

slot0_0.GetExploreCnt = function(slot0)
	if slot0:GetType() ~= slot0_0.TYPE.EXPLORE then
		return 0
	end

	return tonumber(slot0:GetParamInfo())
end

slot0_0.GetEventIds = function(slot0)
	local slot1
	if slot0:GetType() ~= slot0_0.TYPE.EVENT then
		return {}
	end

	slot1 = {}

	for slot5, slot6 in ipairs(slot0:GetParamInfo()) do
		slot1 = table.mergeArray(slot1, slot6[4], true)
	end

	return slot1
end

slot0_0.GetStory = function(slot0_1, slot1_1)
	local slot4, slot2_1
	slot2_1 = ""
	slot4 = slot0_1:GetType()

	switch(slot4, {
		[slot0_0.TYPE.TARGET] = function ()
			slot2_1 = slot0_1:GetParamInfo()[2]
		end,
		[slot0_0.TYPE.EXPLORE] = function ()
		end,
		[slot0_0.TYPE.EVENT] = function ()
			local slot0, slot1
			slot1 = slot0_1
			slot0 = underscore.detect(slot1:GetParamInfo(), function (slot0)
				return slot0[1] == slot1_1
			end)

			if slot0 and slot0[2] == slot0_0.EVENT_SUB_TYPE.STORY then
				slot2_1 = slot0[3]
			end
		end,
		[slot0_0.TYPE.STORY] = function ()
			slot2_1 = slot0_1:GetParamInfo()[2]
		end
	})

	return slot2_1
end

slot0_0.GetBeforDesc = function(slot0, slot1)
	local slot2
	slot2 = slot0:getConfig("desc_before")

	if type(slot2) == "table" then
		return HXSet.hxLan(slot2[slot1][1])
	else
		return HXSet.hxLan(slot2)
	end
end

slot0_0.GetAfterDesc = function(slot0, slot1)
	local slot2
	slot2 = slot0:getConfig("desc_after")

	if type(slot2) == "table" then
		return HXSet.hxLan(slot2[slot1][1])
	else
		return HXSet.hxLan(slot2)
	end
end

slot0_0.GetBgType = function(slot0)
	return slot0:getConfig("bg_name")
end

slot0_0.GetBgm = function(slot0, slot1)
	local slot3_1
	slot3_1 = "story-niceship-soft"

	switch(slot1 or slot0:GetBgType(), {
		[slot0_0.BG_TYPE.DAY] = function ()
			slot3_1 = "story-niceship-soft"
		end,
		[slot0_0.BG_TYPE.DUSK] = function ()
			slot3_1 = "story-richang-5"
		end,
		[slot0_0.BG_TYPE.NIGTH] = function ()
			slot3_1 = "story-richang-10"
		end,
		[slot0_0.BG_TYPE.AURORA] = function ()
			slot3_1 = "story-richang-quiet"
		end
	})

	return slot3_1
end

return slot0_0
