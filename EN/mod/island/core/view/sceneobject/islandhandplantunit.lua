local slot0_0
slot0_0 = class("IslandHandPlantUnit", import(".IslandSlotBaseUnit"))
PlantStateType = {
	Planting = 3,
	Locked = 1,
	Delegate = 5,
	CanHarvest = 4,
	CanPlant = 2
}

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)
	slot0:InitData()

	slot0.emptyName = pg.island_set.farm_empty_state_info.key_value_varchar[1]
	slot0.emptyIcon = pg.island_set.farm_empty_state_info.key_value_varchar[2]
end

slot0_0.InitData = function(slot0_1)
	local slot2
	slot0_1.handDate = slot0_1.data.slotData
	slot0_1.slotType = slot0_1.data.slotType
	slot0_1.slotState = slot0_1:GetPlantStateType()
	slot2 = (slot0_1.data:GetEndProductEndTime() or 0) - pg.TimeMgr.GetInstance():GetServerTime()

	if slot2 > 0 then
		slot0_1.stateTimer = Timer.New(function ()
			slot0_1.slotState = slot0_1:GetPlantStateType()

			slot0_1:NotifiyCore(ISLAND_EVT.UPDATE_HUD, tonumber(slot0_1.id))
		end, slot2, 1)

		slot0_1.stateTimer:Start()
	end
end

slot0_0.GetPlantType = function(slot0)
	return slot0.slotState
end

slot0_0.LoadProductItemByPath = function(slot0_1, slot1)
	if slot0_1.productItemGo then
		slot0_1:UnLoadSceneItemRes(slot0_1.productItemPath, slot0_1.productItemGo)
	end

	slot0_1.productItemPath = slot1

	slot0_1:LoadSceneItemRes(slot0_1.productItemPath, function (slot0)
		setParent(slot0, slot0_1:GetView().root)

		slot0.transform.position = slot0_1.position
		slot0.transform.eulerAngles = slot0_1.rotation
		slot0_1.productItemGo = slot0
	end)
end

slot0_0.InitProductItem = function(slot0_1)
	local slot4, slot1_1, slot2_1, slot3_1
	slot1_1 = slot0_1.data:GetProductProcess()

	if not slot1_1 or #slot1_1 == 0 then
		return
	end

	slot2_1 = #slot1_1

	slot3_1 = function()
		slot0_1:LoadProductItemByPath(pg.island_unit_item[slot1_1[slot0_1.processIndex].model].model)

		if slot0_1.processIndex < slot2_1 then
			slot0_1.delayTimer = Timer.New(function ()
				slot0_1.processIndex = slot0_1.processIndex + 1

				slot3_1()
			end, slot1_1[slot0_1.processIndex + 1].startTime - pg.TimeMgr.GetInstance():GetServerTime(), 1)

			slot0_1.delayTimer:Start()
		end
	end

	slot4 = pg.TimeMgr.GetInstance():GetServerTime()

	for slot8 = slot2_1, 1, -1 do
		if slot1_1[slot8].startTime <= slot4 or slot8 == 1 then
			slot0_1.processIndex = slot8

			slot3_1()

			break
		end
	end
end

slot0_0.CanCheckByPlayer = function(slot0)
	return slot0.data.slotType == IslandProductConst.ProductSlotType.HandPlant and slot0.data.slotData ~= nil
end

slot0_0.OnStart = function(slot0)
	slot0:HighLightDisPlayHandle()
	slot0:InitProductItem()
	slot0:InitEffectItem()
end

slot0_0.InitEffectItem = function(slot0_1)
	local slot3, slot1_1
	if slot0_1.slotState ~= PlantStateType.Planting and slot0_1.slotState ~= PlantStateType.CanHarvest then
		return
	end

	slot1_1 = function()
		slot0_1.effectPath = pg.island_unit_item[pg.island_formula[slot0_1.handDate.formula_id].collectable_vfx].model

		slot0_1:LoadSceneEffectItemRes(slot0_1.effectPath, function (slot0)
			setParent(slot0, slot0_1:GetView().root)

			slot0_1.effectGo = slot0
			slot0_1.effectGo.transform.position = slot0_1.position
			slot0_1.effectGo.transform.eulerAngles = slot0_1.rotation
		end)
	end

	slot3 = (slot0_1.data:GetEndProductEndTime() or 0) - pg.TimeMgr.GetInstance():GetServerTime()

	if slot3 > 0 then
		slot0_1.effectTimer = Timer.New(function ()
			slot1_1()
		end, slot3, 1)

		slot0_1.effectTimer:Start()
	else
		slot1_1()
	end
end

slot0_0.SetHighLight = function(slot0, slot1)
	local slot2
	slot0.data:SetHighLight(slot1)

	if not slot0._go then
		return
	end

	slot2 = GetOrAddComponent(slot0._go, "HighlightController")

	if slot1 then
		slot2:HighlightOn()
	else
		slot2:HighlightOff()
	end
end

slot0_0.HighLightDisPlayHandle = function(slot0)
	if slot0.data:GetHighLight() then
		GetOrAddComponent(slot0._go, "HighlightController"):HighlightOn()
	end
end

slot0_0.CanPlant = function(slot0)
	return slot0.slotState == PlantStateType.CanPlant
end

slot0_0.CanHarvest = function(slot0)
	return slot0.slotState == PlantStateType.CanHarvest
end

slot0_0.GetHudInfo = function(slot0)
	local slot1, slot3
	slot1 = {}

	if table.contains({
		PlantStateType.Locked,
		PlantStateType.Delegate
	}, slot0.slotState) then
		slot1.needShowHud = false

		return slot1
	end

	slot1.needShowHud = true
	slot3 = slot0.handDate:GetPlantFormulaId()

	if not slot3 then
		slot1.name = slot0.emptyName
		slot1.itemIcon = "island/" .. slot0.emptyIcon
	else
		slot4 = pg.island_formula[slot3]
		slot1.name = slot4.name
		slot1.itemIcon = "island/" .. pg.island_item_data_template[slot4.item_id].icon
	end

	slot1.hudState = {}

	if slot0.slotState == PlantStateType.CanPlant then
		slot1.hudState.stateText = i18n("island_production_plantable")
	elseif slot0.slotState == PlantStateType.Planting then
		slot1.hudState.stateEndTime = slot0.handDate.end_time
	else
		slot1.hudState.stateText = i18n("island_production_harvestable")
	end

	return slot1
end

slot0_0.GetPlantStateType = function(slot0)
	if slot0.data.slotType ~= IslandProductConst.ProductSlotType.HandPlant then
		return PlantStateType.Delegate
	end

	if not slot0.handDate then
		return PlantStateType.Locked
	end

	if slot0.handDate.state == 0 then
		return PlantStateType.CanPlant
	elseif slot0.handDate.end_time - pg.TimeMgr.GetInstance():GetServerTime() <= 0 then
		return PlantStateType.CanHarvest
	else
		return PlantStateType.Planting
	end
end

slot0_0.OnDispose = function(slot0)
	slot0_0.super.OnDispose(slot0)

	if slot0.effectGo then
		slot0:UnLoadSceneItemRes(slot0.effectPath, slot0.effectGo)
	end

	if slot0.productItemGo then
		slot0:UnLoadSceneItemRes(slot0.productItemPath, slot0.productItemGo)
	end

	if slot0.delayTimer then
		slot0.delayTimer:Stop()

		slot0.delayTimer = nil
	end

	if slot0.effectTimer then
		slot0.effectTimer:Stop()

		slot0.effectTimer = nil
	end

	if slot0.stateTimer then
		slot0.stateTimer:Stop()

		slot0.stateTimer = nil
	end
end

slot0_0.DelegateSlotStartPerform = function(slot0)
	slot0.data:StartDelegateSlotPerform()
	slot0:InitProductItem()
end

return slot0_0
