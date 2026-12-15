local slot0_0
slot0_0 = class("NewEducatePlan", import("model.vo.BaseVO"))
slot0_0.TYPE = {
	OTHER = 2,
	STUDY = 1
}
slot0_0.TYPE2NAME = {
	[slot0_0.TYPE.STUDY] = i18n("child2_plan_type1"),
	[slot0_0.TYPE.OTHER] = i18n("child2_plan_type2")
}

slot0_0.bindConfigTable = function(slot0)
	return pg.child2_plan
end

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.id = slot1
	slot0.configId = slot0.id
	slot0.isExtraPlan = slot2
end

slot0_0.IsShow = function(slot0)
	return slot0:getConfig("is_show") == 1
end

slot0_0.GetCostShowInfos = function(slot0)
	return NewEducateHelper.Config2Drops(slot0:getConfig("cost"))
end

slot0_0.GetCostWithBenefit = function(slot0, slot1)
	local slot2, slot3, slot9, slot10
	slot2 = {}
	slot3 = slot1[slot0.id]

	if slot3 then
		for slot7, slot8 in ipairs(slot0:GetCostShowInfos()) do
			slot9 = Clone(slot8)

			if slot3[slot8.type] then
				slot10 = slot3[slot8.type][slot8.id]

				if slot10 then
					slot9.number = NewEducateHelper.GetBenefitValue(slot8.number, slot10)
				end
			end

			table.insert(slot2, slot9)
		end

		return slot2
	else
		return slot0:GetCostShowInfos()
	end
end

slot0_0.GetAwardShowInfos = function(slot0)
	return NewEducateHelper.Config2Drops(slot0:getConfig("result_display"))
end

slot0_0.GetNextId = function(slot0_1)
	return underscore.detect(pg.child2_plan.get_id_list_by_group_id[slot0_1:getConfig("group_id")], function (slot0)
		return pg.child2_plan[slot0].level == slot0_1:getConfig("level") + 1
	end)
end

slot0_0.GetUpgradeConditions = function(slot0, slot1)
	return underscore.select(slot1:GetConditionIdsFromComplex(slot0:getConfig("level_condition")), function (slot0)
		local slot1
		slot1 = pg.child2_condition[slot0]

		return slot1.type == NewEducateConst.CONDITION_TYPE.DROP and slot1.param[1] == NewEducateConst.DROP_TYPE.ATTR
	end) or {}
end

slot0_0.IsExtraPlan = function(slot0)
	return slot0.isExtraPlan
end

slot0_0.GetAwardBg = function(slot0)
	return slot0:getConfig("type") == slot0_0.TYPE.STUDY and "desc_bg_orange" or "desc_bg_purple"
end

return slot0_0
