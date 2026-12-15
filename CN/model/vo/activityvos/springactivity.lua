local slot0_0
slot0_0 = class("SpringActivity", import("model.vo.Activity"))
slot0_0.ActivityType = ActivityConst.ACTIVITY_TYPE_HOTSPRING
slot0_0.OPERATION_UNLOCK = 1
slot0_0.OPERATION_SETSHIP = 2

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	for slot4 = 1, slot0:GetSlotCount() do
		slot0.data1_list[slot4] = slot0.data1_list[slot4] or 0
	end
end

slot0_0.GetSlotCount = function(slot0)
	return slot0.data1 + slot0:GetInitialSlotCount()
end

slot0_0.AddSlotCount = function(slot0)
	slot0.data1 = slot0.data1 + 1
	slot0.data1_list[slot0:GetSlotCount()] = 0
	slot1, slot2 = slot0:GetUpgradeCost()
	slot0.data2 = math.max(0, slot0.data2 - slot2)
end

slot0_0.GetInitialSlotCount = function(slot0)
	return slot0:getConfig("config_data")[1][5] or 0
end

slot0_0.GetUnlockableSlotCount = function(slot0)
	return slot0:getConfig("config_data")[1][3]
end

slot0_0.GetTotalSlotCount = function(slot0)
	return slot0:GetInitialSlotCount() + slot0:GetUnlockableSlotCount()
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
	return slot0:getConfig("config_data")[1][4]
end

slot0_0.GetCoins = function(slot0)
	return slot0.data2
end

slot0_0.GetUpgradeCost = function(slot0)
	return slot0:getConfig("config_data")[1][1], slot0:getConfig("config_data")[1][2]
end

return slot0_0
