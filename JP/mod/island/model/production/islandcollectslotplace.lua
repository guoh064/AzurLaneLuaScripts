local slot0_0
slot0_0 = class("IslandCollectSlotPlace", import("model.vo.BaseVO"))
slot0_0.slotType = {
	Task = 2,
	Normal = 1
}

slot0_0.Ctor = function(slot0, slot1, slot2)
	local slot5, slot6, slot10
	slot0.placeId = slot1
	slot0.get_num = slot2.get_num
	slot0.refresh_time = slot2.refresh_time

	if slot0.refresh_time < pg.TimeMgr.GetInstance():GetServerTime() then
		slot0.get_num = 0
	end

	if slot0.get_num > 0 then
		slot0.needRefresh = true
	end

	slot0.recoverQueue = {}
	slot0.collectionSlotData = {}
	slot0.taskPointDic = {}

	for slot8, slot9 in ipairs(pg.island_set.mission_gather_point.key_value_varchar) do
		slot0.taskPointDic[slot9[1]] = true
	end

	slot5 = ipairs
	slot6 = slot2.collect_list or {}

	for slot8, slot9 in slot5(slot6) do
		slot10 = slot0.taskPointDic[slot9] and slot0_0.slotType.Task
		slot10 = slot10 or slot0_0.slotType.Normal

		if slot10 == slot0_0.slotType.Normal then
			table.insert(slot0.recoverQueue, slot9)
		end

		slot0.collectionSlotData[slot9] = IslandCollectSlotNew.New(slot0, slot9, slot10)
	end
end

slot0_0.GetCollectSlotDatasDic = function(slot0)
	return slot0.collectionSlotData
end

slot0_0.GetRecoverQueue = function(slot0)
	return slot0.recoverQueue
end

slot0_0.GetCanCollectTime = function(slot0)
	return math.min(#slot0.recoverQueue, #slot0.recoverQueue - slot0.get_num)
end

slot0_0.GetInRecoverTimeBySlotId = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.recoverQueue) do
		if slot6 == slot1 then
			return slot5
		end
	end
end

slot0_0.GetNextRecoverTimes = function(slot0)
	return slot0.refresh_time
end

slot0_0.UpdateCollectRefreshtTime = function(slot0, slot1)
	if slot1 ~= slot0.refresh_time then
		slot0.refresh_time = slot1
		slot0.needRefresh = true
	end
end

slot0_0.UpdateGetCollectNum = function(slot0, slot1)
	if slot1 == slot0_0.slotType.Normal then
		slot0.get_num = slot0.get_num + 1
	end
end

slot0_0.SetAllTakeColelct = function(slot0)
	slot0.get_num = #slot0.recoverQueue
end

slot0_0.UpdateCollectDataBySlotId = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1.id
	slot4 = slot0.collectionSlotData[slot3]

	if not slot4 then
		return
	end

	if slot2 == slot0_0.slotType.Task then
		slot4:UpdateCollectData(slot1, slot2)

		slot0.collectionSlotData[slot3] = nil
	else
		slot0:RefreshRecoverQueue(slot3)
		slot4:UpdateCollectData(slot1, slot2)
	end
end

slot0_0.RefreshRecoverQueue = function(slot0, slot1)
	local slot2
	slot2 = -1

	for slot6, slot7 in ipairs(slot0.recoverQueue) do
		if slot7 == slot1 then
			slot2 = slot6
		end
	end

	if slot2 ~= -1 then
		table.remove(slot0.recoverQueue, slot2)
	end

	table.insert(slot0.recoverQueue, slot1)
end

slot0_0.GetCollectSlotData = function(slot0, slot1)
	return slot0.collectionSlotData[slot1]
end

slot0_0.InitHandSlotData = function(slot0, slot1)
	local slot2, slot3, slot5
	slot2 = slot1.id

	if slot0.collectionSlotData[slot2] then
		warning("已经存在当前槽位的信息了")

		return
	end

	slot3 = slot0.taskPointDic[slot2] and slot0_0.slotType.Task
	slot3 = slot3 or slot0_0.slotType.Normal

	if slot3 == slot0_0.slotType.Normal then
		table.insert(slot0.recoverQueue, 1, slot2)
	end

	slot0.collectionSlotData[slot1.id] = IslandCollectSlotNew.New(slot0.configId, slot1, slot3)
	slot5 = getProxy(IslandProxy):GetIsland()

	slot5:DispatchEvent(IslandBuildingAgency.COLLECT_SlOT_UNIT_INIT, {
		slotId = slot1.id
	})
end

slot0_0.UpdatePerSecond = function(slot0)
	local slot2, slot3, slot8
	slot1 = pg.TimeMgr.GetInstance():GetServerTime()

	if slot0.needRefresh and slot0.refresh_time <= slot1 then
		slot0.needRefresh = false
		slot0.get_num = 0
		slot3 = getProxy(IslandProxy):GetIsland()
		slot2 = math.max(1, #slot0.recoverQueue - slot0.get_num + 1)

		for slot7 = #slot0.recoverQueue, slot2, -1 do
			slot8 = slot0.recoverQueue[slot7]

			if slot0.placeId == IslandProductConst.MinePlaceId then
				slot3:DispatchEvent(IslandBuildingAgency.COLLECT_SlOT_UNIT_INIT, {
					slotId = slot8
				})
			else
				slot3:DispatchEvent(IslandBuildingAgency.COLLECT_SlOT_UNIT_UPDATE, {
					slotId = slot8
				})
			end
		end
	end
end

return slot0_0
