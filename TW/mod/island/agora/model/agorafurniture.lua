local slot0_0
slot0_0 = class("AgoraFurniture", import(".AgoraPlaceableItem"))

slot0_0.Ctor = function(slot0, slot1)
	slot0.configId = slot1.configId
	slot0.time = slot1.time or slot0.configId
	slot0.isNew = defaultValue(slot1.isNew, false)
	slot0.config = pg.island_furniture_template[slot0.configId]

	assert(slot0.config, slot0.configId)
	slot0_0.super.Ctor(slot0, slot1, Vector2(slot0.config.size[1], slot0.config.size[2]))
end

slot0_0.IsNew = function(slot0)
	return slot0.isNew
end

slot0_0.ClearNew = function(slot0)
	slot0.isNew = false
end

slot0_0.GetMapType = function(slot0)
	if slot0:IsNewTileType() then
		return IslandConst.AGORA_MAP_TYPE_NEWTILE
	elseif slot0:IsBuildingType() then
		return IslandConst.AGORA_MAP_TYPE_BUILDING
	else
		return IslandConst.AGORA_MAP_TYPE_COMMON
	end
end

slot0_0.CanInteraction = function(slot0)
	return slot0.config.interact_point ~= "" and #slot0.config.interact_point > 0
end

slot0_0.GetInteractionPoints = function(slot0)
	if not slot0:CanInteraction() then
		return {}
	end

	return slot0.config.interact_point
end

slot0_0.Read = function(slot0)
	return false
end

slot0_0.HasBt = function(slot0)
	return slot0.config.bt ~= nil and slot0.config.bt ~= ""
end

slot0_0.GetBt = function(slot0)
	return slot0.config.bt
end

slot0_0.GetResPath = function(slot0)
	return slot0.config.model
end

slot0_0.GetTimeline = function(slot0)
	return slot0.timelineInfo
end

slot0_0.HasTimeline = function(slot0)
	return #slot0.timelineInfo > 0
end

slot0_0.GetName = function(slot0)
	return slot0.config.name
end

slot0_0.GetCost = function(slot0)
	return slot0.config.capacityCost
end

slot0_0.GetRarity = function(slot0)
	return slot0.config.rarity
end

slot0_0.GetIcon = function(slot0)
	return slot0.config.icon
end

slot0_0.GetType = function(slot0)
	return slot0.config.type
end

slot0_0.GetTime = function(slot0)
	return slot0.time
end

slot0_0.GetDesc = function(slot0)
	return slot0.config.describe or ""
end

slot0_0.IsOptionalShapeType = function(slot0)
	return slot0:GetType() == AgoraFurnitureType.FLOOR or slot0:GetType() == AgoraFurnitureType.TILE
end

slot0_0.IsFoundationType = function(slot0)
	return slot0:GetType() == AgoraFurnitureType.FOUNDATION
end

slot0_0.IsBuildingType = function(slot0)
	return slot0:GetType() == AgoraFurnitureType.BUILDING
end

slot0_0.IsNewTileType = function(slot0)
	return slot0:GetType() == AgoraFurnitureType.TILE_NEW
end

slot0_0.CanSelect = function(slot0)
	return true
end

slot0_0.CanOp = function(slot0)
	if slot0:IsFoundationType() or slot0:IsBuildingType() then
		return false
	end

	return true
end

slot0_0.IsFloor = function(slot0)
	return slot0:GetType() == AgoraFurnitureType.FLOOR
end

slot0_0.IsTile = function(slot0)
	return slot0:GetType() == AgoraFurnitureType.TILE
end

slot0_0.Match = function(slot0, slot1)
	if slot1 == "" or not slot1 then
		return true
	end

	if string.find(string.lower(slot0:GetName()), string.lower(slot1)) then
		return true
	end

	return false
end

slot0_0.ToPlacementData = function(slot0)
	local slot1
	slot1 = slot0_0.super.ToPlacementData(slot0)
	slot1.configId = slot0.configId

	return slot1
end

return slot0_0
