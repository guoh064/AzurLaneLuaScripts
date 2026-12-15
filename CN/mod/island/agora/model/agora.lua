local slot0_0
slot0_0 = class("Agora", import(".AgoraPlaceableArea"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1.size)

	slot0.placeableList = slot1.placeableList
	slot0.themes = slot1.themes
	slot0.systemThemes = slot1.systemThemes
	slot0.capacity = slot1.capacity
	slot0.maxCustomThemeCnt = pg.island_set.build_self_theme_num.key_value_int
	slot0.virtualInteractUnitData = {}
end

slot0_0.GetSystemThemes = function(slot0)
	return slot0.systemThemes
end

slot0_0.GetSystemTheme = function(slot0, slot1_1)
	return _.detect(slot0.systemThemes, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0_0.GetMaxCustomThemeCnt = function(slot0)
	return slot0.maxCustomThemeCnt
end

slot0_0.GetThemes = function(slot0)
	return slot0.themes
end

slot0_0.AddTheme = function(slot0, slot1)
	table.insert(slot0.themes, slot1)
	slot0:DispatchEvent(ISLAND_AGORA_EVT.THEME_UPDATE)
end

slot0_0.DeleteTheme = function(slot0, slot1_1)
	local slot2
	slot2 = _.detect(slot0.themes, function (slot0)
		return slot0.id == slot1_1
	end)

	if slot2 then
		table.removebyvalue(slot0.themes, slot2)
		slot0:DispatchEvent(ISLAND_AGORA_EVT.THEME_UPDATE)
	end
end

slot0_0.GetTheme = function(slot0, slot1_1)
	return _.detect(slot0.themes, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0_0.GetUseableThemeId = function(slot0_1)
	local slot1
	slot1 = function(slot0)
		for slot4, slot5 in ipairs(slot0_1.themes) do
			if slot5.id == slot0 then
				return true
			end
		end

		return false
	end

	for slot5 = 1, slot0_1.maxCustomThemeCnt do
		if not slot1(slot5) then
			return slot5
		end
	end

	return nil
end

slot0_0.UpdateCapacity = function(slot0, slot1)
	slot0.capacity = slot1
end

slot0_0.GetMaxCapacity = function(slot0)
	return slot0.capacity
end

slot0_0.GetCapacity = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.placedlist) do
		slot1 = slot1 + slot6:GetCost()
	end

	return slot1
end

slot0_0.IsMaxCapacity = function(slot0)
	return slot0:GetMaxCapacity() <= slot0:GetCapacity()
end

slot0_0.IsMaxCapacityWhenAdd = function(slot0, slot1)
	return slot0:GetMaxCapacity() < slot0:GetCapacity() + slot1
end

slot0_0.AddPlaceable = function(slot0, slot1)
	if slot0.placeableList[slot1.id] then
		return
	end

	slot0.placeableList[slot1.id] = slot1
end

slot0_0.AddPlaceableList = function(slot0, slot1)
	slot0.placeableList[slot1.id] = slot1
end

slot0_0.GetPlaceableList = function(slot0)
	return slot0.placeableList
end

slot0_0.GetPlaceableItem = function(slot0, slot1)
	return slot0.placeableList[slot1]
end

slot0_0.PlaceItem = function(slot0, slot1, slot2, slot3, slot4)
	slot5 = slot0.placeableList[slot1]

	slot5:UpdatePosition(slot2)
	slot5:UpdateRotation(slot3)
	slot0:AddItem(slot5)
	slot0:DispatchEvent(ISLAND_AGORA_EVT.GEN_ITEM, slot5, slot4)
	slot0:AddVirtualInteractUnitData(slot1, slot5)
end

slot0_0.UnPlaceItem = function(slot0, slot1)
	slot2 = slot0.placeableList[slot1]

	slot0:RemoveVirtualInteractUnitData(slot1, slot2)
	slot0:RemoveItem(slot2)
	slot0:DispatchEvent(ISLAND_AGORA_EVT.REMOVE_ITEM, slot2)
end

slot0_0.GetBuilding = function(slot0)
	for slot4, slot5 in pairs(slot0.placedlist) do
		if slot5:IsBuildingType() then
			return slot5
		end
	end

	return nil
end

slot0_0.GetFoundation = function(slot0)
	for slot4, slot5 in pairs(slot0.placedlist) do
		if slot5:IsFoundationType() then
			return slot5
		end
	end

	return nil
end

slot0_0.GetPlacedListWithoutFoundationAndBuilding = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.placedlist) do
		if not slot6:IsBuildingType() then
			if not slot6:IsFoundationType() then
				table.insert(slot1, slot6)
			end
		end
	end

	return slot1
end

slot0_0.HasTileCell = function(slot0, slot1)
	return not slot0:GetTileCell(slot1):IsEmpty()
end

slot0_0.IsSameTile = function(slot0, slot1, slot2, slot3)
	return slot0:GetTileCell(slot3):IsSameValue(slot1, slot2)
end

slot0_0.PlaceTile = function(slot0, slot1, slot2, slot3)
	if slot0:IsSameTile(slot1, slot2, slot3) then
		return
	end

	slot0:FillTileLayer(slot1, slot2, slot3)
	slot0:DispatchEvent(ISLAND_AGORA_EVT.FILL_TILE_CELL, slot0:GetTileCell(slot3))
end

slot0_0.UnPlaceTile = function(slot0, slot1)
	if not slot0:HasTileCell(slot1) then
		return
	end

	slot0:ClearTileLayer(slot1)
	slot0:DispatchEvent(ISLAND_AGORA_EVT.CLEAR_TILE_CELL, slot1)
end

slot0_0.HasFloorCell = function(slot0, slot1)
	return not slot0:GetFloorCell(slot1):IsEmpty()
end

slot0_0.IsSameFloor = function(slot0, slot1, slot2, slot3)
	return slot0:GetFloorCell(slot3):IsSameValue(slot1, slot2)
end

slot0_0.PlaceFloor = function(slot0, slot1, slot2, slot3)
	if slot0:IsSameFloor(slot1, slot2, slot3) then
		return
	end

	slot0:FillFloorLayer(slot1, slot2, slot3)
	slot0:DispatchEvent(ISLAND_AGORA_EVT.FILL_FLOOR_CELL, slot0:GetFloorCell(slot3))
end

slot0_0.UnPlaceFloor = function(slot0, slot1)
	if not slot0:HasFloorCell(slot1) then
		return
	end

	slot0:ClearFloorLayer(slot1)
	slot0:DispatchEvent(ISLAND_AGORA_EVT.CLEAR_FLOOR_CELL, slot1)
end

slot0_0.AddVirtualInteractUnitData = function(slot0_1, slot1, slot2_1)
	local slot8, slot10, slot11
	if slot2_1:CanInteraction() then
		for slot6, slot7 in ipairs(slot2_1:GetInteractionPoints()) do
			local slot9_1, slot12_1
			slot8 = AgoraCalc.GetVirtualInteractUnitId(slot1, slot6)
			slot9_1 = pg.island_interact_point[slot7]
			slot10 = slot2_1:GetRotation()
			slot11 = AgoraCalc.GetAreaCenterPos(slot2_1:GetArea()) + Vector3(unpack(slot9_1.offset)) * Quaternion.Euler(0, slot10.y, 0) + IslandConst.AGORA_POSITION_OFFSET
			slot12_1 = IslandDataConvertor.GenInteractUnitByAgoraFurniture({
				id = slot8,
				pointId = slot7,
				position = {
					slot11.x,
					slot11.y,
					slot11.z
				},
				rotation = {
					slot10.x,
					slot10.y,
					slot10.z
				}
			})
			slot0_1.virtualInteractUnitData[slot8] = slot12_1

			slot2_1:AddListener(ISLAND_AGORA_EVT.ITEM_POSITION_UPDATE, function (slot0, slot1)
				slot0_1:DispatchEvent(ISLAND_EVT.RESET_UNIT_POS, slot12_1.id, IslandConst.UNIT_LIST_OBJ, AgoraCalc.GetAreaCenterPos(slot1) + Vector3(unpack(slot9_1.offset)) * Quaternion.Euler(0, slot2_1:GetRotation().y, 0) + IslandConst.AGORA_POSITION_OFFSET)
			end)
			slot2_1:AddListener(ISLAND_AGORA_EVT.ITEM_DIR_UPDATE, function (slot0, slot1)
				slot0_1:DispatchEvent(ISLAND_EVT.RESET_UNIT_ROT, slot12_1.id, IslandConst.UNIT_LIST_OBJ, slot1)
			end)
			slot0_1:DispatchEvent(ISLAND_EVT.GEN_UNIT, slot12_1)
		end
	end
end

slot0_0.RemoveVirtualInteractUnitData = function(slot0, slot1, slot2)
	if slot2:CanInteraction() then
		for slot6, slot7 in ipairs(slot2:GetInteractionPoints()) do
			slot8 = AgoraCalc.GetVirtualInteractUnitId(slot1, slot6)
			slot0.virtualInteractUnitData[slot8] = nil

			slot0:DispatchEvent(ISLAND_EVT.RMOVE_UNIT, IslandConst.UNIT_LIST_OBJ, slot8)
		end
	end
end

slot0_0.GetVirtualInteractUnitData = function(slot0, slot1)
	return slot0.virtualInteractUnitData[slot1]
end

slot0_0.GetAllVirtualInteractUnitData = function(slot0)
	return slot0.virtualInteractUnitData
end

slot0_0.GetPlacedInfoList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.placedlist) do
		table.insert(slot1, {
			count = 1,
			icon = slot6:GetIcon(),
			name = slot6:GetName(),
			capacity = slot6:GetCost()
		})
	end

	return slot1
end

slot0_0.IsBuilding = function(slot0, slot1)
	return slot0:GetPlaceableItem(slot1):IsBuildingType()
end

slot0_0.IsFoundation = function(slot0, slot1)
	return slot0:GetPlaceableItem(slot1):IsFoundationType()
end

return slot0_0
