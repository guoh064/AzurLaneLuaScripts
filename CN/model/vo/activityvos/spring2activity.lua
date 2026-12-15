local slot0_0
slot0_0 = class("Spring2Activity", import("model.vo.ActivityVOs.ITaskActivity"))
slot0_0.OPERATION_SETSHIP = 1

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	for slot4 = 1, slot0:GetSlotCount() do
		slot0.data1_list[slot4] = slot0.data1_list[slot4] or 0
	end
end

slot0_0.GetSlotCount = function(slot0)
	return slot0:getConfig("config_data")[2]
end

slot0_0.GetTotalSlotCount = function(slot0)
	return slot0:getConfig("config_data")[2]
end

slot0_0.GetAvaliableShipIds = function(slot0)
	return _.filter(slot0.data1_list, function (slot0)
		return slot0 > 0
	end)
end

slot0_0.GetShipIds = function(slot0)
	return slot0.data1_list
end

slot0_0.SetShipIds = function(slot0_1, slot1)
	table.Foreach(slot1, function (slot0, slot1)
		slot0_1.data1_list[slot1.key] = slot1.value
	end)
end

slot0_0.GetEnergyRecoverAddition = function(slot0)
	return slot0:getConfig("config_data")[1]
end

slot0_0.GetUnlockTaskIds = function(slot0)
	return _.flatten(slot0:GetTaskIdsByDay())
end

slot0_0.GetFinishedTaskIds = function(slot0)
	return slot0.data2_list
end

slot0_0.GetTaskIdsByDay = function(slot0)
	return slot0:getConfig("config_data")[3]
end

slot0_0.readyToAchieve = function(slot0)
	assert(isa(slot0, Spring2Activity))

	slot2 = getProxy(ActivityTaskProxy)

	return _.any(slot2:getTaskVOsByActId(slot0:GetConfigID()), function (slot0)
		local slot2, slot3
		slot3 = slot0
		slot2 = slot0.isOver(slot3)

		return slot0:isFinish() and not slot2
	end)
end

return slot0_0
