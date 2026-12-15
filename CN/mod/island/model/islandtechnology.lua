local slot0_0
slot0_0 = class("IslandTechnology", import("model.vo.BaseVO"))
slot0_0.STATUS = {
	STUDYING = "studying",
	NORMAL = "normal",
	RECEIVE = "receive",
	FINISHED = "finished",
	LOCK = "lock",
	UNLOCK = "unlock"
}
slot0_0.UNLOCK_TYPE = {
	FINISH_TASK = 1,
	LEVEL = 0,
	EXIST_ABILITY = 2,
	FINISH_TECHNOLOGY = 3
}

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.id = slot1
	slot0.configId = slot1
	slot0.finishedCnt = slot2 or 0
end

slot0_0.SetFinishedCnt = function(slot0, slot1)
	slot0.finishedCnt = slot1
end

slot0_0.AddFinishedCnt = function(slot0)
	slot0.finishedCnt = slot0.finishedCnt + 1

	if slot0.finishedCnt == 1 then
		IslandAchievementHelper.OnFinishTechnolog(slot0.id)
		IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.TECHNOLOGY)
	end
end

slot0_0.GetFinishedCnt = function(slot0)
	return slot0.finishedCnt
end

slot0_0.bindConfigTable = function(slot0)
	return pg.island_technology_template
end

slot0_0.IsAutoType = function(slot0)
	return slot0:getConfig("auto_finish") == 0
end

slot0_0.CheckFinishImmd = function(slot0)
	return slot0:IsUnlock() and slot0:IsAutoType() and slot0.finishedCnt == 0
end

slot0_0.GetFormulaId = function(slot0)
	return slot0:getConfig("formula_id")
end

slot0_0.IsOnceType = function(slot0)
	return slot0:getConfig("tech_repeat")[1] == 0
end

slot0_0.IsNoLimitType = function(slot0)
	return not slot0:IsOnceType() and slot0:getConfig("tech_repeat")[2] == 0
end

slot0_0.GetMaxFinishedCnt = function(slot0)
	return slot0:IsOnceType() and 1 or slot0:getConfig("tech_repeat")[2]
end

slot0_0.CheckRemainCnt = function(slot0)
	return slot0:IsNoLimitType() or slot0:GetMaxFinishedCnt() - slot0.finishedCnt > 0
end

slot0_0.GetAbilityId = function(slot0)
	return pg.island_formula[slot0:GetFormulaId()].unlock_type
end

slot0_0.IsUnlock = function(slot0)
	local slot1
	slot1 = slot0:GetAbilityId()

	return slot1 == 0 or getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(slot1)
end

slot0_0.GetCostItems = function(slot0)
	local slot1_1
	slot1_1 = {}

	underscore.each(pg.island_formula[slot0:GetFormulaId()].commission_cost, function (slot0)
		table.insert(slot1_1, Drop.New({
			type = DROP_TYPE_ISLAND_ITEM,
			id = slot0[1],
			count = slot0[2]
		}))
	end)

	return slot1_1
end

slot0_0.CanUnlock = function(slot0_1)
	local slot1
	if getProxy(IslandProxy):GetIsland():GetLevel() < slot0_1:getConfig("island_level") then
		return false
	end

	slot1 = slot0_1:getConfig("sys_unlock")

	if slot1 == "" or #slot1 == 0 then
		return true
	end

	return underscore.all(slot1, function (slot0)
		return slot0_1:MatchCondition(slot0)
	end)
end

slot0_0.MatchCondition = function(slot0_1, slot1)
	local slot3_1
	slot3_1 = slot1[2]

	return switch(slot1[1], {
		[slot0_0.UNLOCK_TYPE.LEVEL] = function ()
			return slot0_1:getConfig("island_level") <= getProxy(IslandProxy):GetIsland():GetLevel()
		end,
		[slot0_0.UNLOCK_TYPE.FINISH_TASK] = function ()
			return getProxy(IslandProxy):GetIsland():GetTaskAgency():IsFinishTask(slot3_1)
		end,
		[slot0_0.UNLOCK_TYPE.EXIST_ABILITY] = function ()
			return getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(slot3_1)
		end,
		[slot0_0.UNLOCK_TYPE.FINISH_TECHNOLOGY] = function ()
			return getProxy(IslandProxy):GetIsland():GetTechnologyAgency():IsFinishedTech(slot3_1)
		end
	}, function ()
		return false
	end)
end

slot0_0.GetStatus = function(slot0)
	local slot1
	if not slot0:IsUnlock() then
		return slot0:CanUnlock() and slot0_0.STATUS.UNLOCK or slot0_0.STATUS.LOCK
	end

	slot1 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetDelegationSlotDataByTechId(slot0.id)

	if slot1 then
		return slot1:GetSlotRewardData() and slot0_0.STATUS.RECEIVE or slot0_0.STATUS.STUDYING
	else
		return slot0:CheckRemainCnt() and slot0_0.STATUS.NORMAL or slot0_0.STATUS.FINISHED
	end
end

slot0_0.GetSlotId = function(slot0)
	local slot1, slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetBuildingAgency()
	slot2 = slot1
	slot1 = slot1.GetDelegationSlotDataByTechId(slot2, slot0.id)

	return slot1 and slot1.id
end

slot0_0.GetUnlockText = function(slot0)
	local slot2_1
	slot2_1 = slot0[2]

	return switch(slot0[1], {
		[slot0_0.UNLOCK_TYPE.LEVEL] = function ()
			return i18n("island_tech_unlock_tip0", slot2_1)
		end,
		[slot0_0.UNLOCK_TYPE.FINISH_TASK] = function ()
			return i18n("island_tech_unlock_tip1", pg.island_task[slot2_1].name)
		end,
		[slot0_0.UNLOCK_TYPE.EXIST_ABILITY] = function ()
			return i18n("island_tech_unlock_tip2", pg.island_ability_template[slot2_1].unlock_text)
		end,
		[slot0_0.UNLOCK_TYPE.FINISH_TECHNOLOGY] = function ()
			return i18n("island_tech_unlock_tip3", pg.island_technology_template[slot2_1].tech_name)
		end
	})
end

return slot0_0
