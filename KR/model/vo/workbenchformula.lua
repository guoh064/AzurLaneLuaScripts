local slot0_0
slot0_0 = class("WorkBenchFormula", import("model.vo.BaseVO"))

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_workbench_recipe
end

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.times = slot0.times or 0
	slot0.unlock = true
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetIconPath = function(slot0)
	return slot0:getConfig("icon")
end

slot0_0.GetLockLimit = function(slot0)
	return FilterVarchar(slot0:getConfig("recipe_lock"))
end

slot0_0.GetLockDesc = function(slot0)
	return slot0:getConfig("lock_display")
end

slot0_0.BuildFromActivity = function(slot0_1)
	local slot2
	slot0_1.unlock = (function ()
		local slot0, slot1
		slot0 = slot0_1:GetLockLimit()

		if slot0 and slot0[1] == 1 then
			slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2)

			assert(slot1)

			return slot0[3] <= slot1:GetBuildingLevel(slot0[2])
		end

		return true
	end)()
	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_WORKBENCH)

	assert(slot2)

	slot0_1.times = slot2:GetFormulaUseCount(slot0_1:GetConfigID())
end

slot0_0.IsUnlock = function(slot0)
	return slot0.unlock
end

slot0_0.GetMaxLimit = function(slot0)
	return slot0:getConfig("item_num")
end

slot0_0.SetUsedCount = function(slot0, slot1)
	slot0.times = slot1
end

slot0_0.GetUsedCount = function(slot0)
	return slot0.times
end

slot0_0.IsAvaliable = function(slot0)
	return slot0:GetMaxLimit() <= 0 or slot0:GetUsedCount() < slot0:GetMaxLimit()
end

slot0_0.GetProduction = function(slot0)
	return slot0:getConfig("item_id")
end

slot0_0.GetMaterials = function(slot0)
	return slot0:getConfig("recipe")
end

return slot0_0
