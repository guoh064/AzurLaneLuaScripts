local slot0_0
slot0_0 = class("IslandAchievementHelper")

slot0_0.GetRuntimeData = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = getProxy(IslandProxy)
	slot2_1 = slot2_1:GetIsland()
	slot3_1 = slot2_1:GetCharacterAgency()

	return switch(slot0_1, {
		[IslandAchievementType.ISLAND_LV] = function ()
			return slot2_1:GetLevel()
		end,
		[IslandAchievementType.FINISH_MAIN_TASK] = function ()
			return slot2_1:GetTaskAgency():IsFinishTask(slot1_1) and 1 or 0
		end,
		[IslandAchievementType.SHIP_LV] = function ()
			local slot1
			slot1 = slot3_1

			return underscore.reduce(slot1:GetShips(), 0, function (slot0, slot1)
				return slot0 + (slot1_1 <= slot1:GetLevel() and 1 or 0)
			end)
		end,
		[IslandAchievementType.SHIP_SKILL_LV] = function ()
			local slot1
			slot1 = slot3_1

			return underscore.reduce(slot1:GetShips(), 0, function (slot0, slot1)
				local slot2
				slot2 = slot1:GetSkill()

				return slot0 + (slot2:IsUnlock() and slot1_1 <= slot2:GetLevel() and 1 or 0)
			end)
		end,
		[IslandAchievementType.SHIP_ATTR_LV_1] = function ()
			local slot1
			slot1 = slot3_1

			return underscore.reduce(slot1:GetShips(), 0, function (slot0, slot1)
				return slot0 + (slot1:GetAttrGradeCnt(slot1_1) >= 1 and 1 or 0)
			end)
		end,
		[IslandAchievementType.SHIP_ATTR_LV_2] = function ()
			local slot1
			slot1 = slot3_1

			return underscore.reduce(slot1:GetShips(), 0, function (slot0, slot1)
				return slot0 + (slot1:GetAttrGradeCnt(slot1_1) >= 2 and 1 or 0)
			end)
		end,
		[IslandAchievementType.SHIP_ATTR_LV_3] = function ()
			local slot1
			slot1 = slot3_1

			return underscore.reduce(slot1:GetShips(), 0, function (slot0, slot1)
				return slot0 + (slot1:GetAttrGradeCnt(slot1_1) >= 3 and 1 or 0)
			end)
		end,
		[IslandAchievementType.SHIP_ATTR_LV_4] = function ()
			local slot1
			slot1 = slot3_1

			return underscore.reduce(slot1:GetShips(), 0, function (slot0, slot1)
				return slot0 + (slot1:GetAttrGradeCnt(slot1_1) >= 4 and 1 or 0)
			end)
		end,
		[IslandAchievementType.SHIP_ATTR_LV_5] = function ()
			local slot1
			slot1 = slot3_1

			return underscore.reduce(slot1:GetShips(), 0, function (slot0, slot1)
				return slot0 + (slot1:GetAttrGradeCnt(slot1_1) >= 5 and 1 or 0)
			end)
		end,
		[IslandAchievementType.SHIP_ATTR_LV_6] = function ()
			local slot1
			slot1 = slot3_1

			return underscore.reduce(slot1:GetShips(), 0, function (slot0, slot1)
				return slot0 + (slot1:GetAttrGradeCnt(slot1_1) >= 6 and 1 or 0)
			end)
		end,
		[IslandAchievementType.SHIP_SKIN] = function ()
			return slot3_1:GetAllSkinCnt()
		end,
		[IslandAchievementType.SHIP_DRESS_TYPE] = function ()
			return slot3_1:GetDiffDressCntByType(slot1_1)
		end,
		[IslandAchievementType.COMMANDER_DRESS_TYPE] = function ()
			return #slot2_1:GetDressUpAgency():GetHasDressByType(slot1_1)
		end,
		[IslandAchievementType.SEASON_RANK] = function ()
			return slot2_1:GetSeasonAgency():GetHighestRank() <= slot1_1 and 1 or 0
		end,
		[IslandAchievementType.SEASON_NUM] = function ()
			return slot2_1:GetSeasonAgency():GetSeasonNum()
		end,
		[IslandAchievementType.FINISH_TECH] = function ()
			return slot2_1:GetTechnologyAgency():GetAllTypeFinishCnt()
		end,
		[IslandAchievementType.FINISH_TYPE_TECH] = function ()
			return slot2_1:GetTechnologyAgency():GetFinishCntByType(slot1_1)
		end,
		[IslandAchievementType.RESTAURANT_SALES] = function ()
			local slot0
			slot0 = slot2_1:GetManageAgency():GetRestaurant(slot1_1)

			return slot0 and slot0:GetSales() or 0
		end,
		[IslandAchievementType.FURNITURE] = function ()
			return slot1_1 == 0 and #slot2_1:GetAgoraAgency():GetFurnitures() or #slot2_1:GetAgoraAgency():GetFurnituresByType(slot1_1)
		end,
		[IslandAchievementType.ACTION] = function ()
			return #slot2_1:GetActionAgency():GetActionList()
		end
	}, function ()
		assert(false, "not exist runtime achv type: " .. slot0_1)
	end)
end

slot0_0.UpdateRecord = function(slot0, slot1, slot2)
	local slot3
	slot3 = getProxy(IslandProxy):GetIsland():GetAchievementAgency()

	if slot3:CheckRecordExist(slot0, slot1) then
		slot3:UpdateRecord(slot0, slot1, slot2)
	end
end

slot0_0.UpdateRecordWithAdd = function(slot0, slot1, slot2)
	local slot3
	slot3 = getProxy(IslandProxy):GetIsland():GetAchievementAgency()

	if slot3:CheckRecordExist(slot0, slot1) then
		slot3:UpdateRecordWithAdd(slot0, slot1, slot2)
	end
end

slot0_0.OnShipUpgrade = function(slot0, slot1)
	local slot2, slot3
	slot2 = IslandAchievementType.SHIP_LV
	slot3 = getProxy(IslandProxy):GetIsland():GetAchievementAgency()

	for slot8, slot9 in pairs(slot3:GetRecordsByType(slot2)) do
		if slot0 < slot8 and slot8 <= slot1 then
			slot3:UpdateRecord(slot2, slot8, slot9 + 1)
		end
	end
end

slot0_0.OnShipSkillUpgrade = function(slot0)
	local slot1, slot2
	slot1 = IslandAchievementType.SHIP_SKILL_LV
	slot2 = getProxy(IslandProxy):GetIsland():GetAchievementAgency()

	for slot7, slot8 in pairs(slot2:GetRecordsByType(slot1)) do
		if slot7 <= slot0 then
			slot2:UpdateRecord(slot1, slot7, slot8 + 1)
		end
	end
end

slot0_0.CheckAttrUpgrade = function(slot0, slot1)
	for slot5, slot6 in pairs(slot1:GetAttrs()) do
		if slot1:GetAttrGrade(slot5) ~= slot0:GetAttrGrade(slot5) then
			return true
		end
	end

	return false
end

slot0_0.OnShipAttrUpgrade = function(slot0, slot1)
	local slot2
	slot2 = getProxy(IslandProxy):GetIsland():GetAchievementAgency()

	if slot0_0.CheckAttrUpgrade(slot0, slot1) then
		for slot6, slot7 in ipairs(IslandAchievementType.GetAttrTypes()) do
			for slot12, slot13 in pairs(slot2:GetRecordsByType(slot7)) do
				slot2:UpdateRecord(slot7, slot12, slot0_0.GetRuntimeData(slot7, slot12))
			end
		end
	end
end

slot0_0.OnSeasonReset = function(slot0)
	local slot1, slot2
	slot1 = IslandAchievementType.SEASON_RANK
	slot2 = getProxy(IslandProxy):GetIsland():GetAchievementAgency()

	for slot7, slot8 in pairs(slot2:GetRecordsByType(slot1)) do
		if slot0 <= slot7 then
			slot2:UpdateRecord(slot1, slot7, 1)
		end
	end
end

slot0_0.OnFinishTechnolog = function(slot0)
	slot1 = getProxy(IslandProxy):GetIsland():GetAchievementAgency()

	slot1:UpdateRecordWithAdd(IslandAchievementType.FINISH_TECH, 0, 1)
	slot1:UpdateRecordWithAdd(IslandAchievementType.FINISH_TYPE_TECH, pg.island_technology_template[slot0].tech_belong, 1)
end

slot0_0.OnTakePhoto = function(slot0)
	local slot1
	slot1 = IslandAchievementType.TAKE_PHOTO

	if getProxy(IslandProxy):GetIsland():GetAchievementAgency():CheckRecordExist(slot1, slot0) then
		pg.m02:sendNotification(GAME.ISLAND_UPDATE_ACHV, {
			records = {
				{
					value = 1,
					event_type = slot1,
					event_arg = slot0
				}
			}
		})
	end
end

return slot0_0
