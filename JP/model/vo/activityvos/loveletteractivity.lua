local slot0_0
slot0_0 = class("LoveLetterActivity", import("model.vo.Activity"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)
end

slot0_0.GetDailyProgress = function(slot0)
	return slot0.data2, slot0:getConfig("config_data")[2] * slot0:getNDay()
end

slot0_0.AddDailyProgress = function(slot0, slot1)
	slot0.data2 = slot0.data2 + slot1

	assert(slot0.data2 <= slot0:getConfig("config_data")[2] * slot0:getNDay())
end

slot0_0.DayReset = function(slot0)
end

slot0_0.SetTargetGroupId = function(slot0, slot1)
	slot0.data1 = slot1
end

slot0_0.GetTargetGroupId = function(slot0)
	return slot0.data1
end

slot0_0.AddChangeCount = function(slot0)
	slot0.data3 = slot0.data3 + 1
end

slot0_0.GetChangeCount = function(slot0)
	return slot0.data3, slot0:getConfig("config_data")[3]
end

slot0_0.IsLimitExpItem = function(slot0, slot1)
	return slot1 == slot0:getConfig("config_data")[1]
end

slot0_0.FilterExp = function(slot0, slot1)
	slot2, slot3 = slot0:GetDailyProgress()

	return math.min(slot1, slot3 - slot2)
end

return slot0_0
