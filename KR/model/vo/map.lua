local slot0_0
slot0_0 = class("Map", import(".BaseVO"))
slot0_0.INVALID = 0
slot0_0.SCENARIO = 1
slot0_0.ELITE = 2
slot0_0.EVENT = 3
slot0_0.ACTIVITY_EASY = 4
slot0_0.ACTIVITY_HARD = 5
slot0_0.ACT_EXTRA = 8
slot0_0.ESCORT = 9
slot0_0.SKIRMISH = 10
slot0_0.NORMAL_MAP = {
	slot0_0.INVALID,
	slot0_0.SCENARIO,
	slot0_0.ELITE,
	slot0_0.EVENT,
	slot0_0.ACTIVITY_EASY,
	slot0_0.ACTIVITY_HARD,
	slot0_0.ACT_EXTRA
}

slot0_0.Ctor = function(slot0, slot1)
	slot0.configId = slot1.id
	slot0.id = slot0.configId
	slot0.chapterIds = slot1.chapterIds
end

slot0_0.bindConfigTable = function(slot0)
	return pg.expedition_data_by_map
end

slot0_0.isUnlock = function(slot0)
	local slot2
	if getProxy(PlayerProxy):getRawData().level < slot0:getConfig("level_limit") then
		return false, i18n("levelScene_chapter_unlock_tip", slot0:getConfig("level_limit"))
	elseif slot0:isActivity() then
		if slot0:isRemaster() then
			if slot0:isAnyChapterUnlocked() then
				return true
			else
				return false, i18n("battle_levelScene_lock")
			end
		else
			slot2 = getProxy(ActivityProxy):getActivityById(slot0:getConfig("on_activity"))

			if not slot2 or slot2:isEnd() then
				return false, i18n("common_activity_end")
			else
				slot3, slot4 = slot0:isAnyChapterUnlocked(true)

				if slot3 then
					return true
				elseif slot4 then
					return false, i18n("battle_levelScene_close")
				elseif ChapterConst.IsAtelierMap(slot0) and slot0:isHardMap() then
					return false, i18n("battle_levelScene_ryza_lock")
				else
					return false, i18n("battle_levelScene_lock")
				end
			end
		end
	elseif slot0:getMapType() == Map.SCENARIO then
		if slot0:isAnyChapterUnlocked(false) then
			return true
		else
			return false, i18n("battle_levelScene_lock")
		end
	elseif slot0:getMapType() == Map.ELITE then
		if slot0:isEliteEnabled() then
			return true
		else
			return false, i18n("battle_levelScene_hard_lock")
		end
	else
		return true
	end
end

slot0_0.setRemaster = function(slot0, slot1)
	slot0.remasterId = slot1
end

slot0_0.isRemaster = function(slot0)
	return slot0.remasterId ~= nil
end

slot0_0.getRemaster = function(slot0)
	return slot0.remasterId
end

slot0_0.getMapType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.getMapTitleNumber = function(slot0)
	return slot0:getConfig("title")
end

slot0_0.getBindMapId = function(slot0)
	return slot0:getConfig("bind_map")
end

slot0_0.getBindMap = function(slot0)
	return getProxy(ChapterProxy):getMapById(slot0:getBindMapId())
end

slot0_0.getChapters = function(slot0)
	return _.filter(slot0:GetChapterItems(), function (slot0)
		return isa(slot0, Chapter)
	end)
end

slot0_0.GetChapterItems = function(slot0)
	local slot1_1
	slot1_1 = getProxy(ChapterProxy)

	return _.map(slot0:GetChapterList(), function (slot0)
		return slot1_1:GetChapterItemById(slot0)
	end)
end

slot0_0.getEscortConfig = function(slot0)
	if slot0:isEscort() then
		return pg.escort_map_template[slot0.id]
	end
end

slot0_0.getChapterTimeLimit = function(slot0)
	local slot2, slot8, slot9
	if not slot0:isActivity() or slot0:isRemaster() then
		return 0
	end

	slot1 = pg.TimeMgr.GetInstance()
	slot2 = 0

	for slot6, slot7 in ipairs(slot0:getChapters()) do
		slot8 = pg.activity_template[slot7:GetBindActID()]

		if slot8 and slot8.time and #slot8.time == 3 then
			slot9 = slot1:parseTimeFromConfig(slot8.time[2]) - slot1:GetServerTime()

			if slot9 > 0 then
				slot2 = slot2 == 0 and slot9 or math.min(slot2, slot9)
			end
		end
	end

	return slot2
end

slot0_0.isClear = function(slot0)
	if slot0:getMapType() == slot0_0.SCENARIO then
		return slot0:isAllChaptersClear()
	elseif slot0:isActivity() then
		return slot0:isClearForActivity()
	else
		return true
	end
end

slot0_0.isClearForActivity = function(slot0)
	local slot1
	slot1 = slot0:GetChapterItems()

	for slot5, slot6 in ipairs(slot1) do
		if slot5 > 1 and slot6.id - slot1[slot5 - 1].id > 1 then
			break
		elseif not slot6:isClear() then
			return false
		end
	end

	return true
end

slot0_0.isEliteEnabled = function(slot0)
	local slot1
	slot1 = nil
	slot1 = (slot0:getMapType() ~= slot0_0.ELITE or getProxy(ChapterProxy):getMapById(slot0:getBindMapId())) and slot0

	return slot1:isAllChaptersClear() and slot1:isAllChaptersAchieve()
end

slot0_0.isAnyChapterUnlocked = function(slot0, slot1)
	slot2 = false

	for slot6, slot7 in ipairs(slot0:GetChapterItems()) do
		if slot7:isUnlock() then
			if not slot1 or slot7:inActTime() then
				return true
			else
				slot2 = true
			end
		end
	end

	return false, slot2
end

slot0_0.isAnyChapterClear = function(slot0)
	return underscore.any(slot0:GetChapterItems(), function (slot0)
		return slot0:isClear()
	end)
end

slot0_0.isAllChaptersClear = function(slot0)
	for slot4, slot5 in ipairs(slot0:GetChapterItems()) do
		if not slot5:isClear() then
			return false
		end
	end

	return true
end

slot0_0.isAllChaptersAchieve = function(slot0)
	for slot4, slot5 in ipairs(slot0:getChapters()) do
		if not slot5:isAllAchieve() then
			return false
		end
	end

	return true
end

slot0_0.getLastUnlockChapterName = function(slot0)
	slot1 = nil

	for slot5, slot6 in ipairs(slot0:getChapters()) do
		if not slot6:isUnlock() then
			break
		end

		slot1 = slot6
	end

	return slot1:getConfig("chapter_name")
end

slot0_0.GetChapterInProgress = function(slot0)
	return underscore.detect(slot0:GetChapterItems(), function (slot0)
		return slot0:isUnlock() and not slot0:isClear()
	end)
end

slot0_0.GetChapterList = function(slot0)
	return slot0.chapterIds
end

slot0_0.NOT_REAR_CHAPTERS = {
	2100328,
	2100338,
	2100327,
	2100337,
	2100588,
	2100598,
	2100587,
	2100597
}

slot0_0.GetRearChaptersOfRemaster = function(slot0)
	local slot1_1, slot3_1
	if not slot0 or slot0 == 0 then
		return
	end

	slot1_1 = getProxy(ChapterProxy)
	slot3_1 = {}

	table.Foreach(_.reduce(BossRushChapterRemasterHelper.GetChapterIds(slot0), {}, function (slot0, slot1)
		local slot5
		slot5 = slot1_1:getMapById(slot1_1:getChapterById(slot1, true):getConfig("map")):getConfig("type")
		slot0[slot5] = slot0[slot5] or {}

		table.insert(slot0[slot5], slot1)

		return slot0
	end), function (slot0, slot1)
		local slot2_2
		slot2_2 = _.reduce(slot1, {}, function (slot0, slot1)
			slot0[slot1_1:getChapterById(slot1, true):getConfig("pre_chapter")] = slot1

			return slot0
		end)

		table.insert(slot3_1, _.max(_.filter(slot1, function (slot0)
			return not slot2_2[slot0] and not table.contains(slot0_0.NOT_REAR_CHAPTERS, slot0)
		end)))
	end)

	return slot3_1
end

slot0_0.isActivity = function(slot0)
	local slot1
	slot1 = slot0:getMapType()

	if slot1 == Map.EVENT then
		return true, false
	elseif slot1 == Map.ACTIVITY_EASY or slot1 == Map.ACTIVITY_HARD or slot1 == Map.ACT_EXTRA then
		return true, true
	else
		return false
	end
end

slot0_0.isHardMap = function(slot0)
	local slot1
	slot1 = slot0:getMapType()

	return slot1 == Map.ELITE or slot1 == Map.ACTIVITY_HARD
end

slot0_0.isActExtra = function(slot0)
	return slot0:getMapType() == Map.ACT_EXTRA
end

slot0_0.isEscort = function(slot0)
	return slot0:getMapType() == Map.ESCORT
end

slot0_0.isSkirmish = function(slot0)
	return slot0:getMapType() == Map.SKIRMISH
end

slot0_0.isNormalMap = function(slot0)
	return table.contains(Map.NORMAL_MAP, slot0:getMapType())
end

slot0_0.NeedRecordMap = function(slot0)
	local slot1
	slot1 = slot0:getMapType()

	return slot1 == slot0_0.INVALID or slot1 == slot0_0.SCENARIO or slot1 == slot0_0.ELITE
end

return slot0_0
