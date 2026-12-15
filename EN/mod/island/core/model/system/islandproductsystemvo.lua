local slot0_0
slot0_0 = class("IslandProductSystemVO", import(".IslandSystemVO"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.isSelf = slot0:IsSelf(slot3)
	slot0.productPlaceId = slot1
	slot0.building = slot2
	slot0.unitDic = {}
	slot0.delegateSlotUnits = {}
	slot0.delegateUnitsId = 1
	slot0.commissionEffectDic = {}

	slot0:InitCfgData()
end

slot0_0.GetType = function(slot0)
	return IslandConst.SYSTEM_TYPE_PRODUCT
end

slot0_0.GetBehaviourTree = function(slot0)
	return nil
end

slot0_0.IsSelf = function(slot0, slot1)
	return getProxy(PlayerProxy):getRawData().id == slot1
end

slot0_0.InitCfgData = function(slot0)
	slot0.slotToUnitDic = {}

	slot0:InitCommissionCfgData()
	slot0:InitHandPlantCfg()
	slot0:InitHandCollectCfg()
	slot0:InitCommissionEffectCfg()
end

slot0_0.InitCommissionEffectCfg = function(slot0)
	for slot5, slot6 in ipairs(pg.island_set.island_fishery_bubble_vfx.key_value_varchar) do
		slot0.commissionEffectDic[slot6[1]] = slot6[2]
	end
end

slot0_0.InitHandPlantCfg = function(slot0)
	local slot7, slot8
	if not table.contains({
		IslandProductConst.FarmlandPlaceId,
		IslandProductConst.OrchardPlaceId,
		IslandProductConst.GardenPlaceId
	}, slot0.productPlaceId) then
		return
	end

	slot0.workUnitDic = {}
	slot2 = ipairs
	slot3 = pg.island_production_farm.get_id_list_by_place_id[slot0.productPlaceId] or {}

	for slot5, slot6 in slot2(slot3) do
		slot7 = pg.island_production_farm[slot6]
		slot8 = slot7.objId
		slot0.slotToUnitDic[slot7.slotId] = slot8

		if not slot0.workUnitDic[slot8] then
			slot0.workUnitDic[slot8] = {
				idle_unit = slot7.idle_unit,
				work_unit = slot7.work_unit
			}
		end
	end
end

slot0_0.InitHandCollectCfg = function(slot0)
	local slot6
	for slot4, slot5 in ipairs(pg.island_production_mining.all) do
		slot6 = pg.island_production_mining[slot5]

		if not slot0.slotToUnitDic[slot6.slotId] then
			slot0.slotToUnitDic[slot6.slotId] = slot6.objId
		end
	end
end

slot0_0.GetUnitDatas = function(slot0)
	slot1 = {}

	slot0:GenHandCollectSlot(slot1)
	slot0:GenHandPlantSlot(slot1)
	slot0:GenAnimalBySlot(slot1)
	slot0:GenPlaceModelUnit(slot1)
	slot0:GenPlaceSlotModelUnit(slot1)

	return slot1
end

slot0_0.GenPlaceSlotModelUnit = function(slot0, slot1)
	local slot12
	if not table.contains({
		IslandProductConst.FisheryPlaceId
	}, slot0.productPlaceId) then
		return
	end

	slot3 = pg.island_production_slot.get_id_list_by_place[slot0.productPlaceId] or {}

	for slot7, slot8 in ipairs(slot3) do
		if pg.island_production_slot[slot8].type == 9 then
			slot12 = pg.island_production_commission[slot0:GetCommissionSlotId(slot8)].unlockObjid

			if slot12 ~= 0 and (slot0.building == nil or slot0.building:GetDelegationSlotData(slot8) == nil) then
				table.insert(slot1, IslandDataConvertor.WorldObj2IslandUnit(pg.island_world_objects[slot12]))
			end
		end
	end
end

slot0_0.GenPlaceModelUnit = function(slot0, slot1)
	if not table.contains(IslandProductConst.haveModelPlaces, slot0.productPlaceId) then
		return
	end

	table.insert(slot1, slot0:GetPlaceModelUnit(slot0.building ~= nil))
end

slot0_0.GetPlaceModelId = function(slot0, slot1)
	if slot1 then
		return pg.island_production_place[slot0.productPlaceId].unlocked_obj
	else
		return pg.island_production_place[slot0.productPlaceId].locked_obj
	end
end

slot0_0.GetPlaceModelUnit = function(slot0, slot1)
	return IslandDataConvertor.WorldObj2IslandUnit(pg.island_world_objects[slot0:GetPlaceModelId(slot1)])
end

slot0_0.InitCommissionCfgData = function(slot0)
	slot0.slotCommissionDic = {}

	for slot6, slot7 in ipairs(pg.island_production_place[slot0.productPlaceId].commission_slot) do
		slot0.slotCommissionDic[pg.island_production_commission[slot7].slot] = slot7
	end
end

slot0_0.GetCommissionSlotId = function(slot0, slot1)
	return slot0.slotCommissionDic[slot1]
end

slot0_0.GenHandCollectSlot = function(slot0, slot1)
	if not slot0.building or not slot0.isSelf then
		return
	end

	slot0:GenHandCollectSlotInSlotPlace(slot1)
end

slot0_0.GenHandCollectSlotInSlotPlace = function(slot0, slot1)
	local slot2, slot9
	slot2 = slot0.building:GetBuildingCollectData()

	if not slot2 then
		return
	end

	for slot7, slot8 in pairs(slot2:GetCollectSlotDatasDic()) do
		slot9 = slot0:GenHandCollectSlotByDataNew(slot8)

		if slot9 then
			table.insert(slot1, slot9)
		end
	end
end

slot0_0.GetHandCollectSlotBySlotId = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.building

	if not slot2 then
		slot3 = slot0.isSelf and getProxy(IslandProxy):GetIsland()
		slot3 = slot3 or getProxy(IslandProxy):GetSharedIsland()
		slot2 = slot3:GetBuildingAgency():GetBuilding(slot0.productPlaceId)
	end

	return slot0.slotToUnitDic[slot2:GetBuildingCollectData():GetCollectSlotData(slot1).configId]
end

slot0_0.GenHandCollectSlotByDataNew = function(slot0, slot1)
	slot2 = slot0.productPlaceId == IslandProductConst.FellingPlaceId
	slot3 = slot0.slotToUnitDic[slot1.configId]
	slot6 = pg.island_formula[pg.island_production_slot[slot1.configId].formula[1]].unitid[1][2]

	if slot1:GetCanCollectTimeStamps() == 0 or slot2 then
		return slot0:CollectSlotObj2IslandUnit(pg.island_world_objects[slot3] or {}, {
			unitId = slot6,
			typ = IslandConst.UNIT_TYPE_ITEM_HANDLE_COLLECT,
			slotId = slot1.configId
		})
	end
end

slot0_0.InitHandCollectSlotBySlotId = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.building

	if not slot2 then
		slot3 = slot0.isSelf and getProxy(IslandProxy):GetIsland()
		slot3 = slot3 or getProxy(IslandProxy):GetSharedIsland()
		slot2 = slot3:GetBuildingAgency():GetBuilding(slot0.productPlaceId)
	end

	return slot0:GenHandCollectSlotByDataNew(slot2:GetCollectSlotData(slot1))
end

slot0_0.GenHandPlantSlot = function(slot0, slot1)
	local slot7, slot9, slot12, slot13, slot15
	slot2 = ipairs
	slot3 = pg.island_production_farm.get_id_list_by_place_id[slot0.productPlaceId] or {}

	for slot5, slot6 in slot2(slot3) do
		slot7 = pg.island_production_farm[slot6]
		slot8 = slot7.objId
		slot9 = slot7.slotId
		slot10 = slot7.unlock_unit
		slot11 = IslandProductConst.ProductSlotType.HandPlant
		slot12 = nil

		if slot0.building then
			slot13 = slot0.building.handSlotData[slot9]

			if slot13 then
				slot10 = slot7.idle_unit
				slot12 = slot13:GetPlantFormulaId() or nil

				if slot12 then
					slot10 = slot7.work_unit
				else
					slot15 = slot0.building:GetDelegationSlotData(pg.island_production_slot[slot9].exclusion_slot[1])

					if slot15 and not slot15:CanStartDelegation() then
						slot10 = slot7.work_unit
						slot11 = IslandProductConst.ProductSlotType.RoleDelegation
						slot12 = slot15:GetFormulaId()
					end
				end
			end
		end

		table.insert(slot1, slot0:ProductSlotObj2IslandUnit(pg.island_world_objects[slot8] or {}, {
			unitId = slot10,
			typ = IslandConst.UNIT_TYPE_ITEM_HANDLE_PLANTING,
			formula_id = slot12,
			slotId = slot9,
			slotType = slot11
		}))
	end
end

slot0_0.GenAnimalBySlot = function(slot0, slot1)
	if not slot0.building then
		return
	end

	if slot0.productPlaceId ~= IslandProductConst.PasturePlaceId then
		return
	end

	for slot5, slot6 in pairs(slot0.building:GetDelegationSlotDatas()) do
		slot7 = pg.island_production_slot[slot5]
		slot9 = pg.island_production_commission[slot0:GetCommissionSlotId(slot5)]

		for slot13, slot14 in ipairs(slot6:GetPartList()) do
			slot17 = IslandCalcUtil.GetRandomPointOnCircle(BuildVector3((pg.island_world_objects[slot9.birthplace] or {}).param.position), 5)

			table.insert(slot1, slot0:ProductAniObj2IslandUnit(pg.island_ranch_animal[slot14], {
				slot17.x,
				slot17.y,
				slot17.z
			}))
		end
	end
end

slot0_0.GenAnimalByAnialConfig = function(slot0, slot1, slot2)
	slot7 = IslandCalcUtil.GetRandomPointOnCircle(BuildVector3((pg.island_world_objects[pg.island_production_commission[slot0:GetCommissionSlotId(slot2)].birthplace] or {}).param.position), 5)

	return slot0:ProductAniObj2IslandUnit(pg.island_ranch_animal[slot1], {
		slot7.x,
		slot7.y,
		slot7.z
	})
end

slot0_0.GenHandPlantUnitBySlotData = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = slot0:GetUnitIdBySlotId(slot1)
	slot4 = slot0.workUnitDic[slot3]
	slot5 = slot2 and slot4.work_unit
	slot5 = slot5 or slot4.idle_unit
	slot6 = slot0.unitDic[slot3]

	if slot6 then
		slot6.modelId = slot5

		slot6:ChangeSlotType(IslandProductConst.ProductSlotType.HandPlant)
		slot6:StartPlantGrowthTime(slot2)
	else
		slot6 = slot0:ProductSlotObj2IslandUnit(pg.island_world_objects[slot3] or {}, {
			unitId = slot5,
			typ = IslandConst.UNIT_TYPE_ITEM_HANDLE_PLANTING,
			formula_id = slot2,
			slotId = slot1,
			slotType = IslandProductConst.ProductSlotType.HandPlant
		})
	end

	return slot6
end

slot0_0.GetUnitIdBySlotId = function(slot0, slot1)
	return slot0.slotToUnitDic[slot1]
end

slot0_0.GetUnitVOByUnitId = function(slot0, slot1)
	return slot0.unitDic[slot1]
end

slot0_0.ProductSlotObj2IslandUnit = function(slot0, slot1, slot2)
	local slot4
	slot2 = slot2 or {}
	slot4 = {
		id = slot1.id,
		modelId = slot2.unitId or slot1.unitId,
		type = slot2.typ or slot1.type,
		name = slot1.name,
		position = slot1.param.position,
		rotation = slot1.param.rotation,
		scale = slot1.param.scale or {
			1,
			1,
			1
		},
		behaviourTree = slot1.behaviourTree,
		isDynamic = slot1.gen_type == IslandConst.UNIT_GEN_TYPE_DYNAMIC,
		showCondition = slot1.show_param or {},
		hideCondition = slot1.hide_param or {},
		formula_id = slot2.formula_id,
		slotId = slot2.slotId,
		slotType = slot2.slotType,
		isSelfIsland = slot0.isSelf
	}
	slot3 = IslandProductSlotUnitVO.New(slot4)
	slot0.unitDic[slot3.id] = slot3

	return slot3
end

slot0_0.CollectSlotObj2IslandUnit = function(slot0, slot1, slot2)
	local slot4
	slot2 = slot2 or {}
	slot4 = {
		id = slot1.id,
		modelId = slot2.unitId or slot1.unitId,
		type = slot2.typ or slot1.type,
		name = slot1.name,
		position = slot1.param.position,
		rotation = slot1.param.rotation,
		scale = slot1.param.scale or {
			1,
			1,
			1
		},
		behaviourTree = slot1.behaviourTree,
		isDynamic = slot1.gen_type == IslandConst.UNIT_GEN_TYPE_DYNAMIC,
		showCondition = slot1.show_param or {},
		hideCondition = slot1.hide_param or {},
		formula_id = slot2.formula_id,
		slotId = slot2.slotId,
		slotType = slot2.slotType,
		isSelfIsland = slot0.isSelf
	}

	return IslandCollectSlotUnitVO.New(slot4)
end

slot0_0.ProductAniObj2IslandUnit = function(slot0, slot1, slot2)
	return IslandUnitVO.New({
		behaviourTree = "island/nodecanvas/system/system_npc_animal",
		id = slot1.id,
		modelId = slot1.unit_id,
		type = IslandConst.UNIT_TYPE_SYSTEM_DELEAGTION_ANIMATION,
		name = "system_unit" .. slot1.id,
		position = slot2,
		rotation = Vector3.zero,
		scale = Vector3.one
	})
end

slot0_0.GetDelegateUnitsByBuildIdAndSlotId = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4_1
	slot4_1 = {}

	switch(slot1, {
		[IslandProductConst.FisheryPlaceId] = function ()
			slot4_1 = slot0_1:GetDelegateFishUnits(slot2_1, slot3_1)
		end
	})

	return slot4_1
end

slot0_0.GetDelegateEffectsByCommissonId = function(slot0, slot1)
	return slot0.commissionEffectDic[slot0:GetCommissionSlotId(slot1)]
end

slot0_0.GenUnitByDelegateEffectId = function(slot0, slot1)
	local slot2
	slot2 = pg.island_world_objects[slot1]

	if slot2 then
		return IslandDataConvertor.WorldObj2IslandUnit(slot2, {
			typ = IslandConst.UNIT_TYPE_ITEM
		})
	end
end

slot0_0.GetDelegateFishUnits = function(slot0, slot1, slot2)
	local slot3, slot4, slot9
	slot3 = {}
	slot4 = slot0:GetCommissionSlotId(slot1)
	slot6 = pg.island_formula[slot2]
	slot7 = slot6.unitid[1][1]
	slot8 = pg.island_world_objects[pg.island_production_commission[slot4].performanceObjid]
	slot9 = math.random(slot6.unitid[2][1], slot6.unitid[2][2])
	slot10 = slot6.unitid[2][3]

	for slot14 = 1, slot9 do
		slot15 = slot0.delegateUnitsId
		slot0.delegateSlotUnits[slot4] = slot0.delegateSlotUnits[slot4] or {}

		table.insert(slot0.delegateSlotUnits[slot4], slot15)

		slot0.delegateUnitsId = slot0.delegateUnitsId + 1

		table.insert(slot3, slot0:GenDelegateFishUnit(slot15, slot7, slot8, slot10))
	end

	return slot3
end

slot0_0.GetDelegatUnitsBySlotId = function(slot0, slot1)
	return slot0.delegateSlotUnits[slot0:GetCommissionSlotId(slot1)] or {}
end

slot0_0.GetDelegateSlotUnits = function(slot0)
	return slot0.delegateSlotUnits
end

slot0_0.GenDelegateFishUnit = function(slot0, slot1, slot2, slot3, slot4)
	return IslandDelegateFishVO.New({
		behaviourTree = "",
		id = slot1,
		modelId = slot2,
		type = IslandConst.UNIT_TYPE_DELEGATE_FISH,
		name = pg.island_unit_character[slot2].id,
		position = slot3.param.position,
		rotation = Vector3.zero,
		scale = Vector3.one,
		speed = slot4
	})
end

return slot0_0
