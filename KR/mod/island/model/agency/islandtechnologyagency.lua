local slot0_0
slot0_0 = class("IslandTechnologyAgency", import(".IslandBaseAgency"))
slot0_0.PLACE_ID = 702

slot0_0.OnInit = function(slot0, slot1)
	local slot3, slot9
	slot2 = slot1.tech.finish_list
	slot3 = {}

	for slot7, slot8 in ipairs(slot1.tech.repeat_finish_list) do
		slot3[slot8.id] = slot8.num
	end

	slot0.techData = {}
	slot0.formula2Id = {}

	for slot7, slot8 in ipairs(pg.island_technology_template.all) do
		slot9 = IslandTechnology.New(slot8)

		if slot9:IsOnceType() then
			slot9:SetFinishedCnt(table.contains(slot2, slot8) and 1 or 0)
		else
			slot9:SetFinishedCnt(slot3[slot8] or 0)
		end

		slot0.techData[slot9.id] = slot9
		slot0.formula2Id[slot9:GetFormulaId()] = slot9.id
	end
end

slot0_0.InitLockData = function(slot0)
	slot0.lockIds = {}

	for slot4, slot5 in pairs(slot0.techData) do
		if not slot5:IsUnlock() then
			table.insert(slot0.lockIds, slot5.id)
		end
	end
end

slot0_0.GetTechnology = function(slot0, slot1)
	return slot0.techData[slot1]
end

slot0_0.GetTechnologys = function(slot0)
	return slot0.techData
end

slot0_0.GetTechnologyByFormulaId = function(slot0, slot1)
	return slot0.techData[slot0.formula2Id[slot1]]
end

slot0_0.AddFinishCntByFormulatId = function(slot0, slot1)
	slot0:GetTechnologyByFormulaId(slot1):AddFinishedCnt()
end

slot0_0.GetAutoFinishList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.techData) do
		if slot6:CheckFinishImmd() then
			table.insert(slot1, slot6.id)
		end
	end

	return slot1
end

slot0_0.IsUnlockTech = function(slot0, slot1)
	return slot0.techData[slot1]:IsUnlock()
end

slot0_0.IsFinishedTech = function(slot0, slot1)
	if not slot0.techData[slot1] then
		return false
	end

	return slot0.techData[slot1]:GetFinishedCnt() > 0
end

slot0_0.GetPctByType = function(slot0, slot1)
	return math.floor(slot0:GetFinishCntByType(slot1) / #pg.island_technology_template.get_id_list_by_tech_belong[slot1] * 100)
end

slot0_0.GetFinishCntByType = function(slot0_1, slot1)
	return underscore.reduce(pg.island_technology_template.get_id_list_by_tech_belong[slot1], 0, function (slot0, slot1)
		return slot0 + (slot0_1:IsFinishedTech(slot1) and 1 or 0)
	end)
end

slot0_0.GetAllTypeFinishCnt = function(slot0_1)
	return underscore.reduce(pg.island_technology_template.all, 0, function (slot0, slot1)
		return slot0 + (slot0_1:IsFinishedTech(slot1) and 1 or 0)
	end)
end

slot0_0.GetEmptySlotId = function(slot0)
	local slot1, slot7
	slot1 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0_0.PLACE_ID)

	for slot5, slot6 in ipairs(slot0_0.GetSlotIds()) do
		slot7 = slot1:GetDelegationSlotData(slot6)

		if slot7 and slot7:CanStartDelegation() then
			return slot6
		end
	end

	return nil
end

slot0_0.RemoveLockId = function(slot0, slot1)
	table.removebyvalue(slot0.lockIds, slot1)
end

slot0_0.TryAutoUnlock = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.isInPlan then
		return
	end

	slot2 = {}

	for slot6, slot7_1 in ipairs(slot0_1.lockIds) do
		table.insert(slot2, function (slot0)
			if not slot0_1.techData[slot7_1]:IsUnlock() and slot0_1.techData[slot7_1]:CanUnlock() then
				pg.m02:sendNotification(GAME.ISLAND_UNLOCK_TECH, {
					techId = slot7_1,
					callback = slot0
				})
			else
				slot0()
			end
		end)
	end

	slot0_1.isInPlan = true

	seriesAsync(slot2, function ()
		existCall(slot1_1)

		slot0_1.isInPlan = false
	end)
end

slot0_0.IsTip = function(slot0)
	local slot1, slot8
	slot1 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0_0.PLACE_ID)

	for slot6, slot7 in ipairs(slot0_0.GetSlotIds()) do
		slot8 = slot1:GetDelegationSlotData(slot7)

		if slot8 and slot8:GetSlotRewardData() then
			return true
		end
	end

	return false
end

slot0_0.GetSlotIds = function()
	return pg.island_production_slot.get_id_list_by_place[slot0_0.PLACE_ID]
end

return slot0_0
