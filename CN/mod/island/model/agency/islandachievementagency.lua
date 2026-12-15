local slot0_0
slot0_0 = class("IslandAchievementAgency", import(".IslandBaseAgency"))
slot0_0.NEW_CAN_GET = "IslandAchievementAgency.NEW_CAN_GET"

slot0_0.OnInit = function(slot0, slot1)
	local slot2, slot8
	slot2 = slot1.achievement_sys
	slot0.gotList = slot2.finish_list or {}
	slot0.recordDic = {}
	slot3 = ipairs
	slot4 = slot2.achieve_list or {}

	for slot6, slot7 in slot3(slot4) do
		slot8 = slot7.event_type
		slot9 = slot7.event_arg
		slot10 = slot7.value

		if not slot0.recordDic[slot8] then
			slot0.recordDic[slot8] = {}
		end

		slot0.recordDic[slot8][slot9] = slot10
	end
end

slot0_0.InitRuntimeRecords = function(slot0)
	local slot9, slot10
	slot1 = IslandAchievementType.GetRuntimeTypes()
	slot2 = IslandAchievementType.GetClientTypes()

	for slot6, slot7 in ipairs(pg.island_achievement.all) do
		slot8 = pg.island_achievement[slot7]
		slot9 = slot8.target_type
		slot10 = slot8.target_value1

		if table.contains(slot1, slot9) then
			if not slot0.recordDic[slot9] then
				slot0.recordDic[slot9] = {}
			end

			if not slot0.recordDic[slot9][slot10] then
				slot0.recordDic[slot9][slot10] = IslandAchievementHelper.GetRuntimeData(slot9, slot10)
			end
		elseif table.contains(slot2, slot9) then
			if not slot0.recordDic[slot9] then
				slot0.recordDic[slot9] = {}
			end

			if not slot0.recordDic[slot9][slot10] then
				slot0.recordDic[slot9][slot10] = 0
			end
		end
	end

	slot0:BuildDataDic()
end

slot0_0.BuildDataDic = function(slot0)
	local slot6, slot12, slot13, slot14
	slot0.groupDic = {}
	slot0.achvDic = {}

	for slot4, slot5 in pairs(pg.island_achievement.get_id_list_by_group) do
		slot6 = IslandAchievementGroup.New(slot4, slot5)

		for slot10, slot11 in ipairs(slot5) do
			slot12 = slot6:GetAchvById(slot11)

			if table.contains(slot0.gotList, slot11) then
				slot12:SetStatus(IslandAchievement.STATUS.GOT)
			else
				slot12:SetStatus(slot0:IsCanGet(slot12) and IslandAchievement.STATUS.GET or IslandAchievement.STATUS.NORMAL)
			end

			slot13 = slot12:GetType()
			slot14 = slot12:GetParam()

			if not slot0.achvDic[slot13] then
				slot0.achvDic[slot13] = {}
			end

			if not slot0.achvDic[slot13][slot14] then
				slot0.achvDic[slot13][slot14] = {}
			end

			table.insert(slot0.achvDic[slot13][slot14], slot12)
		end

		slot0.groupDic[slot4] = slot6
	end
end

slot0_0.GetRecordsByType = function(slot0, slot1)
	return slot0.recordDic[slot1] or {}
end

slot0_0.IsGot = function(slot0, slot1)
	return table.contains(slot0.gotList, slot1)
end

slot0_0.GetGotList = function(slot0)
	return slot0.gotList
end

slot0_0.GetGotGroupMaxStageList = function(slot0)
	local slot2, slot3, slot9, slot10
	slot1 = pg.island_achievement
	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(slot0.gotList) do
		slot9 = slot1[slot8].group
		slot10 = slot1[slot8].stage

		if not slot2[slot9] or slot2[slot9] < slot10 then
			slot2[slot9] = slot10
			slot3[slot9] = slot8
		end
	end

	return underscore.values(slot3)
end

slot0_0.UpdataAchLv = function(slot0, slot1)
	local slot2, slot4
	slot2 = {}
	slot4 = {}

	for slot8, slot9 in ipairs(slot0:GetGotGroupMaxStageList()) do
		slot4[pg.island_achievement[slot9].group] = slot9
	end

	for slot8, slot9 in ipairs(slot1) do
		table.insert(slot2, slot4[pg.island_achievement[slot9].group])
	end

	slot4 = nil

	return slot2
end

slot0_0.GetGroup = function(slot0, slot1)
	return slot0.groupDic[slot1]
end

slot0_0.IsCanGet = function(slot0, slot1)
	local slot2, slot5
	if slot1:GetStatus() == IslandAchievement.STATUS.GOT then
		return
	end

	slot2 = slot1:GetType()
	slot3 = slot1:GetParam()
	slot4 = slot1:GetNum()

	if not slot0.recordDic[slot2] then
		return false
	end

	slot5 = slot0.recordDic[slot2][slot3]

	return slot5 and slot4 <= slot5
end

slot0_0.GetCurProgress = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetType()
	slot3 = slot1:GetParam()
	slot4 = slot1:GetNum()

	if not slot0.recordDic[slot2] then
		return 0
	end

	return slot0.recordDic[slot2][slot3] or 0
end

slot0_0.GetTotalCnt = function(slot0_1)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0_1.groupDic) do
		slot1 = underscore.reduce(slot6:GetSortAchvList(), slot1, function (slot0, slot1)
			return slot0 + (slot1:IsHideType() and (slot0_1:IsCanGet(slot1) and 1 or 0) or 1)
		end)
	end

	return slot1
end

slot0_0.CheckRecordExist = function(slot0, slot1, slot2)
	return slot0.recordDic[slot1] and slot0.recordDic[slot1][slot2]
end

slot0_0.UpdateRecord = function(slot0, slot1, slot2, slot3)
	if not slot0.recordDic[slot1] then
		slot0.recordDic[slot1] = {}
	end

	slot4 = slot0.recordDic[slot1][slot2] or 0
	slot0.recordDic[slot1][slot2] = slot3

	slot0:CheckAchvStatus(slot1, slot2)
end

slot0_0.UpdateRecordWithAdd = function(slot0, slot1, slot2, slot3)
	if not slot0.recordDic[slot1] then
		slot0.recordDic[slot1] = {}
	end

	slot0.recordDic[slot1][slot2] = (slot0.recordDic[slot1][slot2] or 0) + slot3

	slot0:CheckAchvStatus(slot1, slot2)
end

slot0_0.CheckAchvStatus = function(slot0, slot1, slot2)
	if not slot0.achvDic[slot1] or not slot0.achvDic[slot1][slot2] then
		return
	end

	for slot6, slot7 in ipairs(slot0.achvDic[slot1][slot2]) do
		if slot7:GetStatus() == IslandAchievement.STATUS.NORMAL and slot0:IsCanGet(slot7) then
			slot7:SetStatus(IslandAchievement.STATUS.GET)
			slot0:DispatchEvent(slot0_0.NEW_CAN_GET, slot7)
		end
	end
end

slot0_0.AddGotIds = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		table.insert(slot0.gotList, slot6)
		slot0.groupDic[pg.island_achievement[slot6].group]:SetGotTagById(slot6)
	end
end

slot0_0.IsTip = function(slot0)
	for slot4, slot5 in pairs(slot0.groupDic) do
		for slot9, slot10 in ipairs(slot5:GetSortAchvList()) do
			if slot10:GetStatus() == IslandAchievement.STATUS.GET then
				return true
			end
		end
	end

	return false
end

return slot0_0
