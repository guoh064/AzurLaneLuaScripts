local slot0_0
slot0_0 = class("IslandAgoraAgency", import(".IslandBaseAgency"))
slot0_0.ADD_FURNITURE = "IslandAgoraAgency:ADD_FURNITURE"
slot0_0.AGORA_UPGRADE = "IslandAgoraAgency:AGORA_UPGRADE"
slot0_0.ADD_THEME = "IslandAgoraAgency:ADD_THEME"
slot0_0.DEL_THEME = "IslandAgoraAgency:DEL_THEME"
slot0_0.PLACEMENT_UPDATE = "IslandAgoraAgency:PLACEMENT_UPDATE"

slot0_0.OnInit = function(slot0, slot1)
	local slot7, slot8, slot9, slot10
	slot0.level = slot1.agora_level or 1
	slot0.maxLevel = table.getCount(IslandConst.AGORA_LEVEL_2_SIZE)
	slot0.furnitures = {}
	slot0.themes = {}
	slot0.systemThemes = {}
	slot0.isUpdateThemes = false

	for slot5, slot6_1 in ipairs(pg.island_furniture_theme.all) do
		slot7 = pg.island_furniture_theme[slot6_1]
		slot8, slot9 = pcall(function ()
			return require("Mod.Island.Agora.theme.theme_" .. slot6_1)
		end)

		if not slot8 then
			slot9 = {
				id = slot6_1,
				placed_data = {}
			}
		end

		slot10 = IslandTheme.New(slot9)

		slot10:SetName(slot7.name)
		table.insert(slot0.systemThemes, slot10)
	end

	slot0.placedData = IslandTheme.New(slot1)
	slot0.capacityList = {
		pg.island_set.island_build_capacity.key_value_int
	}
	slot0.consumeList = {}

	for slot5, slot6 in ipairs(pg.island_set.island_build_expansion.key_value_varchar) do
		table.insert(slot0.capacityList, slot6[3])
		table.insert(slot0.consumeList, slot6[2])
	end
end

slot0_0.InitPrivateData = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}

	for slot6, slot7 in ipairs(slot1.furniture_list) do
		table.insert(slot2, IslandFurniture.New(slot7))
	end

	slot3 = pg.island_set.island_pre_placement.key_value_varchar

	if slot3[1] then
		local slot4_1
		slot4_1 = slot3[1][1]

		if _.all(slot2, function (slot0)
			return slot0.id ~= slot4_1
		end) then
			table.insert(slot2, IslandFurniture.New({
				count = 1,
				id = slot4_1
			}))
		end
	end

	if slot3[2] then
		local slot4_1_1
		slot4_1_1 = slot3[2][1]

		if _.all(slot2, function (slot0)
			return slot0.id ~= slot4_1_1
		end) then
			table.insert(slot2, IslandFurniture.New({
				count = 1,
				id = slot4_1_1
			}))
		end
	end

	slot0.furnitures = slot2
end

slot0_0.RawAddFurniture = function(slot0, slot1_1, slot2)
	local slot3
	assert(isa(slot1_1, IslandFurniture), "IslandAgoraAgency:AddFurniture: furniture must be IslandFurniture")

	slot3 = _.detect(slot0.furnitures, function (slot0)
		return slot0.id == slot1_1.id
	end)

	if slot3 then
		slot3.count = slot3.count + 1
	else
		table.insert(slot0.furnitures, slot1_1)
	end
end

slot0_0.AddFurniture = function(slot0, slot1_1, slot2)
	local slot3
	assert(isa(slot1_1, IslandFurniture), "IslandAgoraAgency:AddFurniture: furniture must be IslandFurniture")

	slot3 = _.detect(slot0.furnitures, function (slot0)
		return slot0.id == slot1_1.id
	end)

	if not slot3 then
		slot1_1:SetNew(true)
	end

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandFurnitureAdd(slot1_1.id, slot2 or ""))

	if slot3 then
		slot3.count = slot3.count + (slot1_1.count or 1)

		slot0:DispatchEvent(slot0_0.ADD_FURNITURE, slot3)
	else
		IslandAchievementHelper.UpdateRecordWithAdd(IslandAchievementType.FURNITURE, 0, 1)
		IslandAchievementHelper.UpdateRecordWithAdd(IslandAchievementType.FURNITURE, pg.island_furniture_template[slot1_1.id].type, 1)
		table.insert(slot0.furnitures, slot1_1)
		slot0:DispatchEvent(slot0_0.ADD_FURNITURE, slot1_1)
	end
end

slot0_0.ClearNew = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.furnitures) do
		if slot6.configId == slot1 then
			slot6:SetNew(false)
		end
	end
end

slot0_0.ClearAllNew = function(slot0)
	for slot4, slot5 in ipairs(slot0.furnitures) do
		slot5:SetNew(false)
	end
end

slot0_0.GetSystemThemes = function(slot0)
	return slot0.systemThemes
end

slot0_0.AddTheme = function(slot0, slot1)
	table.insert(slot0.themes, slot1)
	slot0:DispatchEvent(slot0_0.ADD_THEME, slot1)
end

slot0_0.DelTheme = function(slot0, slot1_1)
	local slot2
	slot2 = _.detect(slot0.themes, function (slot0)
		return slot0.id == slot1_1
	end)

	if slot2 then
		table.removebyvalue(slot0.themes, slot2)
		slot0:DispatchEvent(slot0_0.DEL_THEME, slot1_1)
	end
end

slot0_0.GetThemes = function(slot0)
	return slot0.themes
end

slot0_0.SetThemes = function(slot0, slot1)
	slot0.themes = slot1

	for slot5, slot6 in ipairs(slot0.themes) do
		slot0:DispatchEvent(slot0_0.ADD_THEME, slot6)
	end

	slot0.isUpdateThemes = true
end

slot0_0.IsUpdateThemes = function(slot0)
	return slot0.isUpdateThemes
end

slot0_0.GetFurnitures = function(slot0)
	return slot0.furnitures
end

slot0_0.GetFurnituresByType = function(slot0, slot1_1)
	return underscore.select(slot0.furnitures, function (slot0)
		return pg.island_furniture_template[slot0.id].type == slot1_1
	end)
end

slot0_0.GetPlacedData = function(slot0)
	return slot0.placedData
end

slot0_0.GetCapacity = function(slot0)
	return slot0.capacityList[slot0.level] or 0
end

slot0_0.GetNextCapacity = function(slot0)
	if not slot0:CanUpgrade() then
		return slot0:GetCapacity()
	end

	return slot0.capacityList[slot0.level + 1] or 0
end

slot0_0.GetLevel = function(slot0)
	return slot0.level
end

slot0_0.CanUpgrade = function(slot0)
	return slot0.level < slot0.maxLevel
end

slot0_0.GetUpgradeConsume = function(slot0)
	local slot1
	if not slot0:CanUpgrade() then
		return nil
	end

	slot1 = slot0.consumeList[slot0.level]
	slot1 = slot1 or {}

	return Drop.New({
		type = slot1[1],
		id = slot1[2],
		count = slot1[3]
	})
end

slot0_0.Upgrade = function(slot0)
	slot0.level = slot0.level + 1

	slot0:DispatchEvent(slot0_0.AGORA_UPGRADE, slot0.level, slot0:GetCapacity())
end

slot0_0.UpdatePlacedData = function(slot0, slot1, slot2)
	slot0.placedData = IslandTheme.New({
		placed_data = slot1
	})

	if not slot2 then
		slot0:DispatchEvent(slot0_0.PLACEMENT_UPDATE, slot0.placedData)
	end
end

return slot0_0
