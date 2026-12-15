local slot0_0
slot0_0 = class("IslandPlayer", import("model.vo.PlayerAttire"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.id = slot1.id

	slot0:Flush(slot1)

	slot0.position = Vector3.zero
	slot0.rotation = Vector3.zero

	slot0:InitDressupData(slot1)
end

slot0_0.Flush = function(slot0, slot1)
	slot0_0.super.Flush(slot0, slot1)

	slot0.name = slot1.name
	slot0.level = slot1.level
	slot0.mapId = slot1.map_id
end

slot0_0.GetModelId = function(slot0)
	return 0
end

slot0_0.GetDressByType = function(slot0, slot1)
	return slot0.currentDressTypeDic[slot1] or 0
end

slot0_0.GetCurrentColorByDressId = function(slot0, slot1)
	return slot0.dressColorDic[slot1] or 0
end

slot0_0.GetHairFaceBodyDress = function(slot0)
	return slot0:GetDressByType(IslandShipDressHelperNew.DressType.Hair), slot0:GetDressByType(IslandShipDressHelperNew.DressType.Face), slot0:GetDressByType(IslandShipDressHelperNew.DressType.Body)
end

slot0_0.GetCurCommderId = function(slot0)
	slot1, slot2, slot3 = slot0:GetHairFaceBodyDress()

	return IslandShipDressHelper.GetCurCommanderId(slot1, slot2, slot3)
end

slot0_0.IsSelf = function(slot0)
	return slot0.id == getProxy(PlayerProxy):getRawData().id
end

slot0_0.GetName = function(slot0)
	return slot0.name
end

slot0_0.GetLevel = function(slot0)
	return slot0.level
end

slot0_0.GetIcon = function(slot0)
	return pg.ship_skin_template[slot0.character].painting
end

slot0_0.GetLoaction = function(slot0)
	if not slot0.mapId or not pg.island_map[slot0.mapId] then
		return ""
	end

	return pg.island_map[slot0.mapId].name
end

slot0_0.SetPosition = function(slot0, slot1)
	slot0.position = slot1
end

slot0_0.SetRotation = function(slot0, slot1)
	slot0.rotation = slot1
end

slot0_0.UpdateName = function(slot0, slot1)
	slot0.name = slot1
end

slot0_0.InitDressupData = function(slot0, slot1)
	slot0.currentDressTypeDic = {}
	slot2 = ipairs
	slot3 = slot1.cur_dress or {}

	for slot5, slot6 in slot2(slot3) do
		slot0.currentDressTypeDic[slot6.type] = slot6.id
	end

	slot0.dressColorDic = {}
	slot2 = ipairs
	slot3 = slot1.dress_color or {}

	for slot5, slot6 in slot2(slot3) do
		slot0.dressColorDic[slot6.id] = slot6.color
	end
end

slot0_0.ChangeDressupData = function(slot0, slot1, slot2)
	slot0.currentDressTypeDic = {}
	slot3 = ipairs
	slot4 = slot1 or {}

	for slot6, slot7 in slot3(slot4) do
		slot0.currentDressTypeDic[slot7.type] = slot7.id
	end

	slot0.dressColorDic = {}
	slot3 = ipairs
	slot4 = slot2 or {}

	for slot6, slot7 in slot3(slot4) do
		slot0.dressColorDic[slot7.id] = slot7.color
	end
end

slot0_0.IsInMap = function(slot0, slot1)
	return slot0.mapId == slot1
end

return slot0_0
