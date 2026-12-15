local slot0_0
slot0_0 = class("IslandProductSlotUnitVO", import(".IslandUnitVO"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.slotId = slot1.slotId
	slot0.isSelfIsland = slot1.isSelfIsland

	slot0:ChangeSlotType(slot1.slotType)
	slot0:StartPlantGrowthTime(slot1.formula_id)
end

slot0_0.ChangeSlotType = function(slot0, slot1)
	slot0.slotType = slot1

	slot0:BindSlotData()
	slot0:InitGrowthEndTime()
end

slot0_0.InitGrowthEndTime = function(slot0_1)
	if not slot0_1.slotData then
		return
	end

	switch(slot0_1.slotType, {
		[IslandProductConst.ProductSlotType.HandPlant] = function ()
			slot0_1.logic_startTime = slot0_1.slotData.start_time
			slot0_1.end_time = slot0_1.slotData.end_time
		end,
		[IslandProductConst.ProductSlotType.RoleDelegation] = function ()
			local slot0
			slot0 = slot0_1.slotData:GetSlotRoleData()

			if slot0 then
				slot0_1.logic_startTime = slot0.start_time
				slot0_1.end_time = slot0_1.logic_startTime + slot0.cost_time_list[1]
			else
				slot0_1.logic_startTime = pg.TimeMgr.GetInstance():GetServerTime()
				slot0_1.end_time = slot0_1.logic_startTime
			end
		end
	})
end

slot0_0.GetEndProductEndTime = function(slot0)
	if not slot0.slotData then
		return
	end

	if slot0.slotType == IslandProductConst.ProductSlotType.HandPlant then
		return slot0.slotData.end_time
	else
		return slot0.slotData.end_time
	end
end

slot0_0.StartPlantGrowthTime = function(slot0, slot1, slot2)
	local slot3
	slot0.formula_id = slot1

	if not slot0.formula_id then
		slot3 = {}
		slot0.productProcess = slot3

		return
	end

	slot0.startGrowthTime = slot2 or slot0.logic_startTime
	slot0.productProcess = {}
	slot5 = slot0.end_time - slot0.startGrowthTime

	for slot9, slot10 in ipairs(pg.island_formula[slot0.formula_id].unitid) do
		table.insert(slot0.productProcess, {
			startTime = math.floor(slot10[1] * slot5) + slot0.startGrowthTime,
			model = slot10[2]
		})
	end
end

slot0_0.StartDelegateSlotPerform = function(slot0)
	slot0:StartPlantGrowthTime(slot0.slotData:GetFormulaId(), pg.TimeMgr.GetInstance():GetServerTime())
end

slot0_0.BindSlotData = function(slot0_1)
	switch(slot0_1.slotType, {
		[IslandProductConst.ProductSlotType.HandPlant] = function ()
			slot0_1.slotData = slot0_1:HandPlantSlotData()
		end,
		[IslandProductConst.ProductSlotType.RoleDelegation] = function ()
			slot0_1.slotData = slot0_1:HandDelegationData()
		end
	})
end

slot0_0.GetProductProcess = function(slot0)
	return slot0.productProcess
end

slot0_0.HandPlantSlotData = function(slot0)
	local slot1, slot2, slot4, slot5
	slot1 = nil
	slot1 = (not slot0.isSelfIsland or getProxy(IslandProxy):GetIsland():GetBuildingAgency()) and getProxy(IslandProxy):GetSharedIsland():GetBuildingAgency()
	slot2 = slot0.slotId
	slot4 = slot1:GetBuilding(pg.island_production_slot[slot2].place)

	if not slot4 then
		return nil
	end

	slot5 = slot4:GetHandPlantSlotData(slot2)

	if slot5 then
		return slot5
	end

	return nil
end

slot0_0.HandDelegationData = function(slot0)
	local slot1, slot5, slot6
	slot1 = nil
	slot1 = (not slot0.isSelfIsland or getProxy(IslandProxy):GetIsland():GetBuildingAgency()) and getProxy(IslandProxy):GetSharedIsland():GetBuildingAgency()
	slot2 = slot0.slotId
	slot3 = pg.island_production_slot[slot2].exclusion_slot[1]
	slot5 = slot1:GetBuilding(pg.island_production_slot[slot2].place)

	if not slot5 then
		return nil
	end

	slot6 = slot5:GetDelegationSlotData(slot3)

	if slot6 then
		return slot6
	end

	return nil
end

slot0_0.SetHighLight = function(slot0, slot1)
	slot0.isHighLight = slot1
end

slot0_0.GetHighLight = function(slot0, slot1)
	return slot0.isHighLight
end

return slot0_0
