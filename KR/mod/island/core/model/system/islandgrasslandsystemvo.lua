local slot0_0
slot0_0 = class("IslandGrassLandSystemVO", import(".IslandGroundSystemVO"))

slot0_0.GetType = function(slot0)
	return IslandConst.SYSTEM_TYPE_GRASSLAND
end

slot0_0.GetAssetPath = function(slot0)
	return nil
end

slot0_0.MapPoint2GroundPoint = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.super.MapPoint2GroundPoint(slot0, slot1)

	return Vector2(slot2.x - 1, slot2.y - 1)
end

return slot0_0
