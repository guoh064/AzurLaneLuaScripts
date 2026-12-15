local slot0_0
slot0_0 = class("EducatePlan", import("model.vo.BaseVO"))
slot0_0.RARITY2BG = {
	"plan_icon_grey",
	"plan_icon_purple",
	"plan_icon_yellow"
}
slot0_0.TYPE_SCHOOL = 1
slot0_0.TYPE_INTEREST = 2
slot0_0.TYPE_COMMUNITY = 3
slot0_0.TYPE_FREETIME = 4
slot0_0.TYPE_FREETIME_2 = 5

slot0_0.bindConfigTable = function(slot0)
	return pg.child_plan
end

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1
	slot0.configId = slot0.id
end

slot0_0.GetIconBgName = function(slot0)
	return slot0_0.RARITY2BG[slot0:getConfig("rare")]
end

slot0_0.IsInStage = function(slot0, slot1)
	return #slot0:getConfig("stage") == 0 or table.contains(slot0:getConfig("stage"), slot1)
end

slot0_0.GetType = function(slot0)
	if slot0:getConfig("type") == slot0_0.TYPE_FREETIME_2 then
		return slot0_0.TYPE_FREETIME
	end

	return slot0:getConfig("type")
end

slot0_0.IsInTime = function(slot0, slot1_1, slot2_1)
	return underscore.any(slot0:getConfig("time"), function (slot0)
		return slot0[1] == slot1_1 and slot0[2] == slot2_1
	end)
end

slot0_0.IsShow = function(slot0, slot1, slot2, slot3)
	return slot0:IsInStage(slot1) and slot0:IsInTime(slot2, slot3)
end

slot0_0.IsMatchAttr = function(slot0, slot1_1)
	return underscore.all(slot0:getConfig("ability"), function (slot0)
		return slot0[3] <= slot1_1:GetAttrById(slot0[2])
	end)
end

slot0_0.ExistNextPlanCanFill = function(slot0, slot1)
	local slot2, slot5
	slot2 = slot0:getConfig("pre_next")

	if slot2 == 0 then
		return false
	end

	slot5 = EducatePlan.New(slot2)

	return pg.child_plan[slot2].pre[2] <= getProxy(EducateProxy):GetPlanProxy():GetHistoryCntById(slot0.id) and slot5:IsMatchAttr(slot1)
end

slot0_0.IsMatchPre = function(slot0, slot1)
	local slot2
	slot2 = slot0:getConfig("pre")

	if #slot2 == 0 then
		return true
	end

	return slot2[2] <= slot1
end

slot0_0.GetCost = function(slot0)
	return slot0:getConfig("cost_resource1"), slot0:getConfig("cost_resource2"), slot0:getConfig("cost_resource3")
end

slot0_0.GetResult = function(slot0)
	return slot0:getConfig("result_display")
end

slot0_0.CheckResult = function(slot0, slot1_1, slot2_1)
	return underscore.any(slot0:GetResult(), function (slot0)
		return slot0[1] == slot1_1 and slot0[2] == slot2_1 and slot0[3] > 0
	end)
end

slot0_0.CheckResultBySubType = function(slot0, slot1_1, slot2_1)
	return underscore.any(slot0:GetResult(), function (slot0)
		return slot0[1] == slot1_1 and EducateHelper.IsMatchSubType(slot2_1, slot0[2]) and slot0[3] > 0
	end)
end

slot0_0.GetAttrResultValue = function(slot0, slot1_1)
	local slot2
	slot2 = underscore.select(slot0:GetResult(), function (slot0)
		return slot0[1] == EducateConst.DROP_TYPE_ATTR and slot0[2] == slot1_1 and slot0[3] > 0
	end)

	return slot2 and slot2[3] or 0
end

slot0_0.GetPerformance = function(slot0)
	return slot0:getConfig("performance")
end

return slot0_0
