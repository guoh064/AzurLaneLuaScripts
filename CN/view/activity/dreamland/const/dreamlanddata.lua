local slot0_0, slot1_0, slot2_0
slot0_0 = class("DreamlandData")
slot0_0.OP_GET_MAP_AWARD = 1
slot0_0.OP_GET_EXPLORE_AWARD = 2
slot0_0.OP_RECORD_EXPLORE = 3
slot0_0.EXPLORE_TYPE_ONCE = 1
slot0_0.EXPLORE_TYPE_HOLD = 2
slot0_0.EXPLORE_SUBTYPE_4RAN_NORMAL = 1
slot0_0.EXPLORE_SUBTYPE_3SEC = 2
slot0_0.EXPLORE_SUBTYPE_3RAN_ACTION = 3
slot0_0.EXPLORE_SUBTYPE_2RAN_ACTION = 4
slot0_0.EXPLORE_SUBTYPE_EFFECT = 5
slot0_0.EXPLORE_SUBTYPE_UNION = 6

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.stories = _.map(pg.activity_dreamland_event.all, function (slot0)
		return pg.activity_dreamland_event[slot0]
	end)
	slot0.mapIds = pg.activity_dreamland_map.all
	slot0.exploreGroups = pg.activity_dreamland_explore.get_id_list_by_group
	slot0.exploreIds = pg.activity_dreamland_explore.all
	slot0.exploreRecords = {}
	slot0.mapAwards = {}
	slot0.exploreAwards = {}
	slot0.activityId = nil
	slot0.springShipIds = {}
	slot0.springSlotLockList = {}
	slot0.springMaxCnt = 0
	slot0.springAddition = 0

	slot0:UpdateActivityData(slot1)
	slot0:UpdateSpringActivityData(slot2)
end

slot0_0.UpdateSpringActivityData = function(slot0, slot1)
	slot0.springShipIds = _.map(slot1:GetShipIds(), function (slot0)
		if getProxy(BayProxy):RawGetShipById(slot0) then
			return slot0
		else
			return 0
		end
	end)
	slot0.springMaxCnt = slot1:GetSlotCount()
	slot0.springAddition = slot1:GetEnergyRecoverAddition()

	slot0:UpdateSpringSlotLockList()
end

slot0_0.UpdateSpringSlotLockList = function(slot0)
	local slot2
	slot2 = 0

	for slot6, slot7 in ipairs(slot0:FindUnlockMaps()) do
		slot2 = slot2 + slot7.character_num
	end

	for slot6 = 1, slot0.springMaxCnt do
		slot0.springSlotLockList[slot6] = slot2 < slot6
	end
end

slot0_0.GetUnlockSpringCnt = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.springSlotLockList) do
		if not slot6 then
			slot1 = slot1 + 1
		end
	end

	return slot1
end

slot0_0.GetHotSpringAddition = function(slot0)
	return slot0.springAddition * 10
end

slot0_0.GetHotSpringData = function(slot0)
	return slot0.springShipIds
end

slot0_0.GetHotSpringMaxCnt = function(slot0)
	return slot0.springMaxCnt
end

slot0_0.IsLockSpringSlot = function(slot0, slot1)
	return slot0.springSlotLockList[slot1]
end

slot0_0.GetAllSpringShip = function(slot0)
	local slot1, slot9, slot10
	slot1 = {}
	slot2 = getProxy(BayProxy)

	for slot7, slot8 in ipairs(slot0:GetHotSpringData()) do
		if slot8 > 0 then
			slot9 = slot2:RawGetShipById(slot8)

			if slot9 then
				slot10 = slot0:GetMapIdBySpringSlot(slot7)

				if not slot1[slot10] then
					slot1[slot10] = {}
				end

				table.insert(slot1[slot10], slot9)
			end
		end
	end

	return slot1
end

slot0_0.GetMapIdBySpringSlot = function(slot0, slot1)
	local slot3
	slot3 = 0
	slot4 = 0

	for slot8, slot9 in ipairs(slot0:FindUnlockMaps()) do
		slot4 = slot4 + slot9.character_num

		if slot1 >= slot3 + 1 and slot1 <= slot4 then
			return slot9.id
		end

		slot3 = slot3 + slot9.character_num
	end

	return -1
end

slot0_0.MapId2MapGraph = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = "DreamlandMapGraph" .. slot1
	slot3 = _G[slot2_1] or pcall(function ()
		_G[slot2_1] = import("view.activity.Dreamland.graph." .. slot2_1)
	end)

	return _G[slot2_1]
end

slot0_0.UpdateActivityData = function(slot0, slot1)
	slot0.activityId = slot1.id

	for slot5, slot6 in ipairs(slot1.data1_list) do
		slot0.mapAwards[slot6] = true
	end

	for slot5, slot6 in ipairs(slot1.data2_list) do
		slot0.exploreAwards[slot6] = true
	end

	for slot5, slot6 in ipairs(slot1.data3_list) do
		slot0.exploreRecords[slot6] = true
	end
end

slot0_0.GetActivityId = function(slot0)
	return slot0.activityId
end

slot0_0.ShouldShowChatTip = function(slot0, slot1)
	return not slot0:IsRecordExplore(slot1)
end

slot0_0.IsRecordExplore = function(slot0_1, slot1)
	local slot4
	slot4 = slot0_1.exploreGroups[slot0_1:FindExploreObj(slot1).group]
	slot4 = slot4 or {}

	return #slot4 > 0 and _.any(slot4, function (slot0)
		return slot0_1.exploreRecords[slot0] == true
	end)
end

slot1_0 = function(slot0)
	return pg.NewStoryMgr.GetInstance():IsPlayed(pg.activity_dreamland_event[slot0].story)
end

slot0_0.FindPlayableStory = function(slot0)
	return _.detect(slot0.stories, function (slot0)
		return not slot1_0(slot0.id)
	end)
end

slot0_0.GetAllMapId = function(slot0)
	return slot0.mapIds
end

slot0_0.IsUnlockMap = function(slot0, slot1_1)
	return _.any(slot0:FindUnlockMaps(), function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0_0.IsUnlockAll = function(slot0_1)
	return _.all(slot0_1:GetAllMapId(), function (slot0)
		return slot0_1:IsUnlockMap(slot0)
	end)
end

slot0_0.IsReceiveMapAward = function(slot0, slot1)
	return slot0.mapAwards[slot1] == true
end

slot0_0.FindMap = function(slot0, slot1)
	return pg.activity_dreamland_map[slot1]
end

slot0_0.FindUnlockMaps = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in pairs(slot0.mapIds) do
		slot7 = pg.activity_dreamland_map[slot6]

		if slot1_0(slot7.unlock_condition) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.IsFirstEvent = function(slot0)
	return _.all(slot0.stories, function (slot0)
		return not slot1_0(slot0.id)
	end)
end

slot0_0.IsLastEvent = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.stories) do
		if not slot1_0(slot6.id) then
			slot1 = slot1 + 1
		end
	end

	return slot1 == 1
end

slot0_0.IsFinishAllEvent = function(slot0)
	return _.all(slot0.stories, function (slot0)
		return slot1_0(slot0.id)
	end)
end

slot0_0.UnlockMap2UnlockExploreObj = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot1.explore) do
		slot8 = slot0.exploreGroups[slot7] or {}

		for slot12, slot13 in ipairs(slot8) do
			table.insert(slot2, pg.activity_dreamland_explore[slot13])
		end
	end

	return slot2
end

slot0_0.FindCanInteractionExploreObj = function(slot0)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot0:FindUnlockMaps()) do
		slot11 = slot7

		for slot11, slot12 in ipairs(slot0:UnlockMap2UnlockExploreObj(slot11)) do
			table.insert(slot2, slot12)
		end
	end

	return slot2
end

slot0_0.GetExploreSubType = function(slot0, slot1)
	local slot7
	for slot5, slot6 in ipairs(slot0.exploreIds) do
		slot7 = slot0:FindExploreObj(slot6)

		if slot7.pic == slot1 then
			return slot7.sub_type[1]
		end
	end

	if slot1 == "mengleyuan_qiqiu" then
		return slot0_0.EXPLORE_SUBTYPE_4RAN_NORMAL
	end

	return 0
end

slot0_0.IsFinishMapExplore = function(slot0_1, slot1)
	return _.all(slot0_1:FindMap(slot1).explore, function (slot0)
		local slot1
		slot1 = slot0_1.exploreGroups[slot0]
		slot1 = slot1 or {}

		return #slot1 > 0 and _.any(slot1, function (slot0)
			return slot0_1.exploreRecords[slot0] == true
		end)
	end)
end

slot0_0.IsReceiveExploreAward = function(slot0, slot1)
	return slot0.exploreAwards[slot1] == true
end

slot0_0.FindExploreObj = function(slot0, slot1)
	return pg.activity_dreamland_explore[slot1]
end

slot0_0.FindMapIdByExploreId = function(slot0, slot1_1)
	for slot6, slot7 in ipairs(slot0:FindUnlockMaps()) do
		if _.any(slot0:UnlockMap2UnlockExploreObj(slot7), function (slot0)
			return slot0.id == slot1_1
		end) then
			return slot7.id
		end
	end

	return nil
end

slot0_0.GetMainExploreInMap = function(slot0, slot1)
	local slot3, slot10
	slot3 = {}

	for slot7, slot8 in ipairs(slot1.explore) do
		slot10 = slot0.exploreGroups[slot8][1]

		if slot10 ~= nil then
			table.insert(slot3, slot10)
		end
	end

	return slot3
end

slot0_0.ExistAnyMapAward = function(slot0_1)
	return _.any(slot0_1:GetAllMapId(), function (slot0)
		return slot0_1:IsUnlockMap(slot0) and not slot0_1:IsReceiveMapAward(slot0)
	end)
end

slot2_0 = "DREAMLAND_KEY"

slot0_0.FirstTimeExplore = function(slot0)
	local slot4, slot5, slot6
	slot4 = #slot0:FindUnlockMaps() > 0
	slot6 = slot0.exploreAwards
	slot5 = table.getCount(slot6) == 0

	return PlayerPrefs.GetInt(slot2_0 .. getProxy(PlayerProxy):getRawData().id, 0) == 0 and slot4 and slot5
end

slot0_0.ExistAnyExploreAward = function(slot0_1)
	return _.any(slot0_1:GetAllMapId(), function (slot0)
		return slot0_1:IsFinishMapExplore(slot0) and not slot0_1:IsReceiveExploreAward(slot0)
	end) or slot0_1:FirstTimeExplore()
end

slot0_0.MarkExploreState = function(slot0)
	if slot0:FirstTimeExplore() then
		PlayerPrefs.SetInt(slot2_0 .. getProxy(PlayerProxy):getRawData().id, 1)
		PlayerPrefs.Save()

		return true
	end

	return false
end

slot0_0.ExistAnyMapOrExploreAward = function(slot0)
	return slot0:ExistAnyMapAward() or slot0:ExistAnyExploreAward() or slot0:IsFirstEvent()
end

return slot0_0
