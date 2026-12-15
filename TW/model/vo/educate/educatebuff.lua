local slot0_0
slot0_0 = class("EducateBuff", import("model.vo.BaseVO"))
slot0_0.TYPE_ATTR = 1
slot0_0.TYPE_RES = 2
slot0_0.ADDITION_TYPE_RATIO = 1
slot0_0.ADDITION_TYPE_NUMBER = 2

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1.id
	slot0.configId = slot0.id
	slot0.endTime = slot1.time or EducateHelper.GetTimeAfterWeeks(getProxy(EducateProxy):GetCurTime(), slot0:getConfig("during_time"))
end

slot0_0.bindConfigTable = function(slot0)
	return pg.child_buff
end

slot0_0.GetReaminTime = function(slot0, slot1)
	return EducateHelper.GetDaysBetweenTimes(slot1 or getProxy(EducateProxy):GetCurTime(), slot0.endTime)
end

slot0_0.GetReaminWeek = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetReaminTime(slot1)

	if slot2 == 0 then
		return 0
	else
		return slot2 / 7
	end
end

slot0_0.ResetEndTime = function(slot0, slot1)
	slot0.endTime = EducateHelper.GetTimeAfterWeeks(slot1 or getProxy(EducateProxy):GetCurTime(), slot0:getConfig("during_time"))
end

slot0_0.IsEnd = function(slot0, slot1)
	return slot0:GetReaminTime(slot1) < 0
end

slot0_0.IsAttrType = function(slot0)
	return slot0:getConfig("effect")[1] == slot0_0.TYPE_ATTR
end

slot0_0.IsResType = function(slot0)
	return slot0:getConfig("effect")[1] == slot0_0.TYPE_RES
end

slot0_0.IsId = function(slot0, slot1)
	return slot0:getConfig("effect")[2] == slot1
end

slot0_0.IsRatio = function(slot0)
	return slot0:getConfig("effect")[3] == slot0_0.ADDITION_TYPE_RATIO
end

slot0_0.IsNumber = function(slot0)
	return slot0:getConfig("effect")[3] == slot0_0.ADDITION_TYPE_NUMBER
end

slot0_0.GetEffectValue = function(slot0)
	if slot0:IsRatio() then
		return slot0:getConfig("effect")[4] / 10000
	elseif slot0:IsNumber() then
		return slot0:getConfig("effect")[4]
	end

	return 0
end

slot0_0.GetBuffEffects = function(slot0)
	local slot1_1, slot2_1
	slot1_1 = 0
	slot2_1 = 0

	underscore.each(slot0, function (slot0)
		if slot0:IsRatio() then
			slot1_1 = slot1_1 + slot0:GetEffectValue()
		elseif slot0:IsNumber() then
			slot2_1 = slot2_1 + slot0:GetEffectValue()
		end
	end)

	return slot1_1, slot2_1
end

return slot0_0
