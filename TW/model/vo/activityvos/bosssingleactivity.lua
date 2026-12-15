local slot0_0
slot0_0 = class("BossSingleActivity", import("model.vo.Activity"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.enemyData = {}

	for slot5, slot6 in ipairs(slot0:GetEnemyIds()) do
		slot0.enemyData[slot6] = BossSingleEnemyData.New({
			id = slot6,
			index = slot5
		})
	end
end

slot0_0.GetEnemyDatas = function(slot0)
	return slot0.enemyData
end

slot0_0.GetEnemyDataById = function(slot0, slot1)
	return slot0.enemyData[slot1]
end

slot0_0.GetEnemyDataByStageId = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.enemyData) do
		if slot6:GetExpeditionId() == slot1 then
			return slot6
		end
	end
end

slot0_0.GetEnemyDataByFleetIdx = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.enemyData) do
		if slot6:GetFleetIdx() == slot1 then
			return slot6
		end
	end
end

slot0_0.GetEnemyDataByType = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.enemyData) do
		if slot6:GetType() == slot1 then
			return slot6
		end
	end
end

slot0_0.GetCommonEnemyDatas = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.enemyData) do
		if slot6:GetType() == BossSingleEnemyData.TYPE.EAST or slot6:GetType() == BossSingleEnemyData.TYPE.NORMAL or slot6:GetType() == BossSingleEnemyData.TYPE.HARD then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.GetStageIDs = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.enemyData) do
		slot1[slot6:GetFleetIdx()] = slot6:GetExpeditionId()
	end

	return slot1
end

slot0_0.GetOilLimits = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.enemyData) do
		slot1[slot6:GetFleetIdx()] = slot6:GetOilLimit()
	end

	return slot1
end

slot0_0.GetEnemyIds = function(slot0)
	return slot0:getConfig("config_data")
end

slot0_0.GetDailyCounts = function(slot0)
	return slot0.data1_list
end

slot0_0.AddDailyCount = function(slot0, slot1)
	local slot2
	if not slot0:IsCountLimit(slot1) then
		return
	end

	slot2 = slot0.enemyData[slot1]:GetFleetIdx()
	slot0:GetDailyCounts()[slot2] = (slot0:GetDailyCounts()[slot2] or 0) + 1
end

slot0_0.GetPassStages = function(slot0)
	return slot0.data2_list
end

slot0_0.AddPassStage = function(slot0, slot1)
	if slot0:HasPassStage(slot1) then
		return
	end

	table.insert(slot0:GetPassStages(), slot1)
end

slot0_0.HasPassStage = function(slot0, slot1)
	return table.contains(slot0:GetPassStages(), slot1)
end

slot0_0.IsUnlockByEnemyId = function(slot0, slot1)
	local slot2
	if not slot0.enemyData[slot1] then
		return false
	end

	slot2 = slot0.enemyData[slot1]:GetPreChapterId()

	return slot2 == 0 or slot0:HasPassStage(slot0.enemyData[slot2]:GetExpeditionId())
end

slot0_0.IsCountLimit = function(slot0, slot1)
	if not slot0.enemyData[slot1] then
		return false
	end

	return slot0.enemyData[slot1]:GetCount() > 0
end

slot0_0.GetCounts = function(slot0, slot1)
	local slot2
	slot2 = slot0.enemyData[slot1]

	if not slot2 then
		return
	end

	return slot2:GetCount() - slot0:GetDailyCounts()[slot2:GetFleetIdx()], slot2:GetCount()
end

slot0_0.CheckEntranceByIdx = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetEnemyDataByFleetIdx(slot1)

	if not slot2 then
		return false, "not exist enemy data, index: " .. slot1
	end

	if not slot2:InTime() then
		return false, i18n("common_activity_end")
	end

	if not slot0:IsUnlockByEnemyId(slot2.id) then
		return false, i18n("adventure_unlock_tip")
	end

	return true
end

slot0_0.CheckCntByIdx = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetEnemyDataByFleetIdx(slot1)

	if not slot2 then
		return false, "not exist enemy data, index: " .. slot1
	end

	if slot0:IsCountLimit(slot2.id) and slot0:GetCounts(slot2.id) <= 0 then
		return false, i18n("sp_no_quota")
	end

	return true
end

slot0_0.GetBuffIdsByStageId = function(slot0, slot1)
	local slot2
	slot2 = getProxy(ActivityProxy):getActivityById(slot0:getConfig("config_id"))

	if not slot2 or slot2:isEnd() then
		return {}
	end

	if not slot0:GetEnemyDataByStageId(slot1):IsGuardianEffective() then
		return {}
	end

	return _.map(slot2.data2_list, function (slot0)
		return pg.guardian_template[slot0].buff
	end)
end

slot0_0.IsShowExpTagDaily = function(slot0, slot1)
	if not slot0:IsUnlockByEnemyId(slot1.id) then
		return false
	end

	if not slot1:InTime() then
		return false
	end

	if (slot0:GetDailyCounts()[slot1:GetFleetIdx()] or 0) >= 1 then
		return false
	end

	return true
end

return slot0_0
