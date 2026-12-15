local slot0_0
slot0_0 = class("ChapterProxy", import(".NetProxy"))
slot0_0.CHAPTER_UPDATED = "ChapterProxy:CHAPTER_UPDATED"
slot0_0.CHAPTER_TIMESUP = "ChapterProxy:CHAPTER_TIMESUP"
slot0_0.CHAPTER_CELL_UPDATED = "ChapterProxy:CHAPTER_CELL_UPDATED"
slot0_0.CHAPTER_AUTO_FIGHT_FLAG_UPDATED = "CHAPTERPROXY:CHAPTER_AUTO_FIGHT_FLAG_UPDATED"
slot0_0.CHAPTER_SKIP_PRECOMBAT_UPDATED = "CHAPTERPROXY:CHAPTER_SKIP_PRECOMBAT_UPDATED"
slot0_0.CHAPTER_REMASTER_INFO_UPDATED = "CHAPTERPROXY:CHAPTER_REMASTER_INFO_UPDATED"
slot0_0.LAST_MAP_FOR_ACTIVITY = "last_map_for_activity"
slot0_0.LAST_MAP = "last_map"

slot0_0.register = function(slot0_1)
	slot0_1:on(13001, function (slot0)
		local slot6
		slot0_1.mapEliteFleetCache = {}

		for slot4, slot5 in ipairs(slot0.fleet_list) do
			slot0_1.mapEliteFleetCache[slot5.id] = Chapter.BuildEliteFleetInfo(slot5)
		end

		for slot4, slot5 in ipairs(slot0.chapter_list) do
			if not pg.chapter_template[slot5.id] then
				errorMsg("chapter_template not exist: " .. slot5.id)
			else
				slot6 = Chapter.New(slot5)

				slot6:setEliteFleetList(Clone(slot0_1.mapEliteFleetCache[slot6:getConfig("formation")]))
				slot0_1:updateChapter(slot6)
			end
		end

		if slot0.react_chapter then
			slot0_1.remasterTickets = slot0.react_chapter.count
			slot0_1.remasterDailyCount = slot0.react_chapter.daily_count
			slot0_1.remasterTip = slot0_1.remasterDailyCount <= 0
		end
	end)
	slot0_1:on(13000, function (slot0)
		local slot1, slot2
		slot0_1.repairTimes = slot0.daily_repair_count

		if slot0.current_chapter then
			slot1 = slot0.current_chapter.id

			if slot1 > 0 then
				slot2 = slot0_1:getChapterById(slot1, true)

				slot2:update(slot0.current_chapter)
				slot0_1:updateChapter(slot2)
			end
		end

		Map.lastMap = slot0_1:getLastMap(slot0_0.LAST_MAP)
		Map.lastMapForActivity = slot0_1:getLastMap(slot0_0.LAST_MAP_FOR_ACTIVITY)

		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inChapter")
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inElite")
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inSupport")
	end)

	slot0_1.timers = {}
	slot0_1.escortChallengeTimes = 0
	slot0_1.chaptersExtend = {}
	slot0_1.chapterStoryGroups = {}
	slot0_1.continuousData = {}

	slot0_1:buildMaps()
	slot0_1:buildRemasterInfo()
end

slot0_0.timeCall = function(slot0_1)
	return {
		[ProxyRegister.DayCall] = function (slot0)
			slot0_1:resetRepairTimes()
			slot0_1:resetEscortChallengeTimes()

			for slot5, slot6 in pairs(slot0_1:getData()) do
				if slot6.todayDefeatCount > 0 then
					slot6.todayDefeatCount = 0

					slot0_1:updateChapter(slot6)
				end
			end

			slot0_1:resetDailyCount()
		end
	}
end

slot0_0.OnBattleFinished = function(slot0_1, slot1, slot2)
	local slot5, slot3_1
	slot3_1 = slot0_1:getActiveChapter()

	if slot3_1 then
		local slot4_1
		slot4_1 = 0

		slot5 = function()
			local slot0, slot2
			slot0 = getProxy(ContextProxy)

			if not slot0 then
				return
			end

			if slot0:getCurrentContext().mediator == LevelMediator2 then
				slot4_1 = bit.bor(slot4_1, ChapterConst.DirtyAttachment, ChapterConst.DirtyStrategy)

				slot0_1:SetChapterAutoFlag(slot3_1.id, false)

				return
			end

			slot2 = slot0:getContextByMediator(LevelMediator2)

			if not slot2 then
				return
			end

			slot2.data.StopAutoFightFlag = true
		end

		if _.any(slot1.ai_list, function (slot0)
			return slot0.item_type == ChapterConst.AttachOni
		end) then
			slot3_1:onOniEnter()
			slot5()
		end

		if _.any(slot1.map_update, function (slot0)
			return slot0.item_type == ChapterConst.AttachBomb_Enemy
		end) then
			slot3_1:onBombEnemyEnter()
			slot5()
		end

		if #slot1.map_update > 0 then
			_.each(slot1.map_update, function (slot0)
				local slot1, slot2, slot3, slot4
				if slot0.item_type == ChapterConst.AttachStory and slot0.item_data == ChapterConst.StoryTrigger then
					slot1 = ChapterCell.Line2Name(slot0.pos.row, slot0.pos.column)
					slot2 = slot3_1:GetChapterCellAttachemnts()
					slot3 = slot2[slot1]

					if slot3 then
						if slot3.flag == ChapterConst.CellFlagTriggerActive and slot0.item_flag == ChapterConst.CellFlagTriggerDisabled then
							slot4 = pg.map_event_template[slot3.attachmentId].gametip

							if slot4 ~= "" then
								pg.TipsMgr.GetInstance():ShowTips(i18n(slot4))
							end
						end

						slot3.attachment = slot0.item_type
						slot3.attachmentId = slot0.item_id
						slot3.flag = slot0.item_flag
						slot3.data = slot0.item_data
					else
						slot2[slot1] = ChapterCell.New(slot0)
					end
				elseif slot0.item_type ~= ChapterConst.AttachNone and slot0.item_type ~= ChapterConst.AttachBorn and slot0.item_type ~= ChapterConst.AttachBorn_Sub and slot0.item_type ~= ChapterConst.AttachOni_Target and slot0.item_type ~= ChapterConst.AttachOni then
					slot3_1:mergeChapterCell(ChapterCell.New(slot0))
				end
			end)

			slot4_1 = bit.bor(slot4_1, ChapterConst.DirtyAttachment, ChapterConst.DirtyAutoAction)
		end

		if #slot1.ai_list > 0 then
			_.each(slot1.ai_list, function (slot0)
				slot3_1:mergeChampion(ChapterChampionPackage.New(slot0))
			end)

			slot4_1 = bit.bor(slot4_1, ChapterConst.DirtyChampion, ChapterConst.DirtyAutoAction)
		end

		if #slot1.add_flag_list > 0 or #slot1.del_flag_list > 0 then
			slot4_1 = bit.bor(slot4_1, ChapterConst.DirtyFleet, ChapterConst.DirtyStrategy, ChapterConst.DirtyCellFlag, ChapterConst.DirtyFloatItems, ChapterConst.DirtyAttachment, ChapterConst.DirtyWeather)

			slot0_1:updateExtraFlag(slot3_1, slot1.add_flag_list, slot1.del_flag_list)
		end

		if #slot1.buff_list > 0 then
			slot3_1:UpdateBuffList(slot1.buff_list)
		end

		if #slot1.cell_flag_list > 0 then
			_.each(slot1.cell_flag_list, function (slot0)
				local slot1
				slot1 = slot3_1:getChapterCell(slot0.pos.row, slot0.pos.column)

				if slot1 then
					slot1:updateFlagList(slot0)
				else
					slot1 = ChapterCell.New(slot0)
				end

				slot3_1:updateChapterCell(slot1)
			end)

			slot4_1 = bit.bor(slot4_1, ChapterConst.DirtyCellFlag, ChapterConst.DirtyWeather)
		end

		slot0_1:updateChapter(slot3_1, slot4_1)

		if slot2 then
			slot0_1:sendNotification(GAME.CHAPTER_OP_DONE, {
				type = ChapterConst.OpSkipBattle
			})
		end
	end
end

slot0_0.setEliteCache = function(slot0, slot1)
	slot0.mapEliteFleetCache = {}

	for slot5, slot6 in ipairs(slot1) do
		slot0.mapEliteFleetCache[slot6.id] = Chapter.BuildEliteFleetInfo(slot6)
	end

	pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inElite")
	pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inSupport")

	for slot5, slot6 in pairs(slot0.data) do
		slot6:setEliteFleetList(Clone(slot0.mapEliteFleetCache[slot6:getConfig("formation")]))
		slot0:updateChapter(slot6)
	end
end

slot0_0.buildMaps = function(slot0)
	slot0:initChapters()
	slot0:buildBaseMaps()
	slot0:buildRemasterMaps()
end

slot0_0.initChapters = function(slot0)
	slot0_0.MapToChapters = table.shallowCopy(pg.chapter_template.get_id_list_by_map)

	for slot4, slot5 in pairs(pg.story_group.get_id_list_by_map) do
		slot0_0.MapToChapters[slot4] = slot0_0.MapToChapters[slot4] or {}

		table.insertto(slot0_0.MapToChapters[slot4], slot5)
	end

	slot0_0.FormationToChapters = pg.chapter_template.get_id_list_by_formation
end

slot0_0.buildBaseMaps = function(slot0)
	local slot1, slot7, slot8, slot9
	slot0_0.ActToMaps = {}
	slot0_0.TypeToMaps = {}
	slot1 = {}

	for slot5, slot6 in ipairs(pg.expedition_data_by_map.all) do
		slot7 = Map.New({
			id = slot6,
			chapterIds = slot0_0.MapToChapters[slot6]
		})
		slot1[slot6] = slot7
		slot8 = slot7:getConfig("on_activity")

		if slot8 ~= 0 then
			slot0_0.ActToMaps[slot8] = slot0_0.ActToMaps[slot8] or {}

			table.insert(slot0_0.ActToMaps[slot8], slot7.id)
		end

		slot9 = slot7:getMapType()
		slot0_0.TypeToMaps[slot9] = slot0_0.TypeToMaps[slot9] or {}

		table.insert(slot0_0.TypeToMaps[slot9], slot7.id)
	end

	slot0.baseMaps = slot1
end

slot0_0.buildRemasterMaps = function(slot0_1)
	local slot1_1
	slot0_0.RemasterToMaps = {}
	slot1_1 = {}

	_.each(BossRushChapterRemasterHelper.GetAllNonActivityIds(), function (slot0_2)
		_.each(pg.re_map_template[slot0_2].config_data, function (slot0)
			local slot1
			slot1 = slot0_1.baseMaps[pg.chapter_template[slot0].map]

			assert(not slot1_1[slot1.id] or slot1_1[slot1.id] == slot0_2, "remaster chapter error:" .. slot0)

			if not slot1_1[slot1.id] then
				slot1_1[slot1.id] = slot0_2

				slot1:setRemaster(slot0_2)

				slot0_0.RemasterToMaps[slot0_2] = slot0_0.RemasterToMaps[slot0_2] or {}

				table.insert(slot0_0.RemasterToMaps[slot0_2], slot1.id)
			end
		end)
	end)
end

slot0_0.IsChapterInRemaster = function(slot0, slot1_1)
	return _.detect(BossRushChapterRemasterHelper.GetAllNonActivityIds(), function (slot0)
		return _.any(pg.re_map_template[slot0].config_data, function (slot0)
			return slot0 == slot1_1
		end)
	end)
end

slot0_0.getMaxEscortChallengeTimes = function(slot0)
	return getProxy(ActivityProxy):getActivityParameter("escort_daily_count") or 0
end

slot0_0.getEscortChapterIds = function(slot0)
	return getProxy(ActivityProxy):getActivityParameter("escort_exp_id") or {}
end

slot0_0.resetEscortChallengeTimes = function(slot0)
	slot0.escortChallengeTimes = 0
end

slot0_0.addChapterListener = function(slot0_1, slot1_1)
	local slot2, slot3_1
	if not slot1_1.dueTime or not slot0_1.timers then
		return
	end

	if slot0_1.timers[slot1_1.id] then
		slot0_1.timers[slot1_1.id]:Stop()

		slot0_1.timers[slot1_1.id] = nil
	end

	slot3_1 = pg.TimeMgr.GetInstance()
	slot2 = slot1_1.dueTime - slot3_1:GetServerTime()

	slot3_1 = function()
		slot0_1.data[slot1_1.id].dueTime = nil

		slot0_1.data[slot1_1.id]:display("times'up")
		slot0_1:sendNotification(slot0_0.CHAPTER_UPDATED, {
			dirty = 0,
			chapter = slot0_1.data[slot1_1.id]:clone()
		})
		slot0_1:sendNotification(slot0_0.CHAPTER_TIMESUP)
	end

	if slot2 > 0 then
		slot0_1.timers[slot1_1.id] = Timer.New(function ()
			slot3_1()
			slot0_1.timers[slot1_1.id]:Stop()

			slot0_1.timers[slot1_1.id] = nil
		end, slot2, 1)

		slot0_1.timers[slot1_1.id]:Start()
	else
		slot3_1()
	end
end

slot0_0.removeChapterListener = function(slot0, slot1)
	if slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0_0.remove = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = nil
end

slot0_0.GetRawChapterById = function(slot0, slot1)
	return slot0.data[slot1]
end

slot0_0.getChapterById = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.data[slot1]

	if not slot3 then
		assert(pg.chapter_template[slot1], "Not Exist Chapter ID: " .. (slot1 or "NIL"))

		slot3 = Chapter.New({
			id = slot1
		})
		slot4 = slot3:getConfig("formation")

		if slot3:getConfig("type") == Chapter.CustomFleet or slot3:GetSupportFleetMaxCount() > 0 then
			slot3:setEliteFleetList(Clone(slot0.mapEliteFleetCache[slot4]))
		end

		slot0.data[slot1] = slot3
	end

	return slot2 and slot3 or slot3:clone()
end

slot0_0.GetChapterItemById = function(slot0, slot1)
	local slot2
	if Chapter:bindConfigTable()[slot1] then
		return slot0:getChapterById(slot1, true)
	elseif ChapterStoryGroup:bindConfigTable()[slot1] then
		if not slot0.chapterStoryGroups[slot1] then
			slot2 = ChapterStoryGroup.New({
				configId = slot1
			})
			slot0.chapterStoryGroups[slot1] = slot2
		end

		return slot2
	end
end

slot0_0.updateChapter = function(slot0, slot1, slot2)
	local slot3, slot4
	assert(isa(slot1, Chapter), "should be an instance of Chapter")

	slot3 = slot0.data[slot1.id]
	slot4 = slot1
	slot0.data[slot1.id] = slot4

	if slot3 then
		slot0:removeChapterListener(slot3.id)
	end

	slot0:addChapterListener(slot4)

	if getProxy(PlayerProxy):getInited() then
		slot0.facade:sendNotification(slot0_0.CHAPTER_UPDATED, {
			chapter = slot4:clone(),
			dirty = defaultValue(slot2, 0)
		})
	end

	if slot4.active and slot4.fleet then
		slot4.fleet:clearShipHpChange()
	end

	if tobool(checkExist(slot3, {
		"active"
	})) ~= tobool(slot4.active) then
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inChapter")
	end
end

slot0_0.getMapById = function(slot0, slot1)
	return slot0.baseMaps[slot1]
end

slot0_0.getNormalMaps = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.baseMaps) do
		table.insert(slot1, slot6)
	end

	return slot1
end

slot0_0.getMapsByType = function(slot0_1, slot1)
	if slot0_0.TypeToMaps[slot1] then
		return _.map(slot0_0.TypeToMaps[slot1], function (slot0)
			return slot0_1:getMapById(slot0)
		end)
	else
		return {}
	end
end

slot0_0.getMapsByActId = function(slot0_1, slot1)
	if slot0_0.ActToMaps[slot1] then
		return underscore.map(slot0_0.ActToMaps[slot1], function (slot0)
			return slot0_1:getMapById(slot0)
		end)
	else
		return {}
	end
end

slot0_0.getRemasterMaps = function(slot0_1, slot1)
	if slot0_0.RemasterToMaps[slot1] then
		return underscore.map(slot0_0.RemasterToMaps[slot1], function (slot0)
			return slot0_1:getMapById(slot0)
		end)
	else
		return {}
	end
end

slot0_0.getMapsByActivities = function(slot0, slot1)
	local slot2, slot3, slot5
	slot2 = getProxy(ActivityProxy)
	slot3 = nil

	if slot1 then
		slot3 = slot2:getActivityById(slot1)
	else
		slot4 = slot2:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_ZPROJECT)

		table.sort(slot4, CompareFuncs({
			function (slot0)
				return defaultValue(slot0:GetConfigClientSetting("order"), 1)
			end
		}))

		slot3 = slot4[1]
	end

	if not slot3 then
		return {}
	end

	slot5 = pg.expedition_data_by_map[pg.chapter_template[slot3:getConfig("config_data")[1]].map].on_activity

	if getProxy(ActivityProxy):IsActivityNotEnd(slot5) then
		return slot0:getMapsByActId(slot5)
	else
		return {}
	end
end

slot0_0.getLastUnlockMap = function(slot0)
	slot1 = nil

	for slot5, slot6 in ipairs(slot0:getNormalMaps()) do
		if not slot6:isUnlock() then
			break
		end

		slot1 = slot6
	end

	return slot1
end

slot0_0.updateExtraFlag = function(slot0, slot1, slot2, slot3, slot4)
	local slot7
	slot5 = underscore.to_array(slot1:getExtraFlags())
	slot6 = slot1:updateExtraFlags(slot2, slot3)

	if not slot4 and not slot6 then
		return
	end

	slot7 = {}

	for slot11, slot12 in ipairs(slot1:getExtraFlags()) do
		if not table.contains(slot5, slot12) then
			table.insert(slot7, slot12)
		end
	end

	slot0:SetExtendChapterData(slot1.id, "extraFlagUpdate", slot7)

	return true
end

slot0_0.extraFlagUpdated = function(slot0, slot1)
	slot0:RemoveExtendChapterData(slot1, "extraFlagUpdate")
end

slot0_0.getUpdatedExtraFlags = function(slot0, slot1)
	return slot0:GetExtendChapterData(slot1, "extraFlagUpdate")
end

slot0_0.SetExtendChapterData = function(slot0, slot1, slot2, slot3)
	assert(slot1, "Missing Chapter ID")

	slot0.chaptersExtend[slot1] = slot0.chaptersExtend[slot1] or {}
	slot0.chaptersExtend[slot1][slot2] = slot3
end

slot0_0.AddExtendChapterDataArray = function(slot0, slot1, slot2, slot3, slot4)
	assert(slot1, "Missing Chapter ID")

	slot0.chaptersExtend[slot1] = slot0.chaptersExtend[slot1] or {}

	if type(slot0.chaptersExtend[slot1][slot2]) ~= "table" then
		assert(slot0.chaptersExtend[slot1][slot2] == nil, "Changing NonEmpty ExtendData " .. slot2 .. " to Table ID: " .. slot1)

		slot0.chaptersExtend[slot1][slot2] = {}
	end

	slot0.chaptersExtend[slot1][slot2][slot4 or #slot0.chaptersExtend[slot1][slot2] + 1] = slot3
end

slot0_0.AddExtendChapterDataTable = function(slot0, slot1, slot2, slot3, slot4)
	assert(slot1, "Missing Chapter ID")

	slot0.chaptersExtend[slot1] = slot0.chaptersExtend[slot1] or {}

	if type(slot0.chaptersExtend[slot1][slot2]) ~= "table" then
		assert(slot0.chaptersExtend[slot1][slot2] == nil, "Changing NonEmpty ExtendData " .. slot2 .. " to Table ID: " .. slot1)

		slot0.chaptersExtend[slot1][slot2] = {}
	end

	assert(slot3, "Missing Index on Set HashData")

	slot0.chaptersExtend[slot1][slot2][slot3] = slot4
end

slot0_0.GetExtendChapterData = function(slot0, slot1, slot2)
	assert(slot1, "Missing Chapter ID")
	assert(slot2, "Requesting Empty key")

	if not slot2 or not slot0.chaptersExtend[slot1] then
		return
	end

	return slot0.chaptersExtend[slot1][slot2]
end

slot0_0.RemoveExtendChapterData = function(slot0, slot1, slot2)
	assert(slot1, "Missing Chapter ID")

	if not slot2 or not slot0.chaptersExtend[slot1] then
		return
	end

	slot0.chaptersExtend[slot1][slot2] = nil

	if next(slot0.chaptersExtend[slot1]) then
		return
	end

	slot0:RemoveExtendChapter(slot1)
end

slot0_0.GetExtendChapter = function(slot0, slot1)
	assert(slot1, "Missing Chapter ID")

	return slot0.chaptersExtend[slot1]
end

slot0_0.RemoveExtendChapter = function(slot0, slot1)
	assert(slot1, "Missing Chapter ID")

	if not slot0.chaptersExtend[slot1] then
		return
	end

	slot0.chaptersExtend[slot1] = nil
end

slot0_0.duplicateEliteFleet = function(slot0, slot1)
	local slot2, slot8
	if slot1:getConfig("type") ~= Chapter.CustomFleet and slot1:GetSupportFleetMaxCount() == 0 then
		return
	end

	slot2 = slot1:getConfig("formation")
	slot0.mapEliteFleetCache[slot2] = Clone(slot1.eliteFleetList)

	pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inElite")
	pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inSupport")

	for slot6, slot7 in ipairs(slot0_0.FormationToChapters[slot2]) do
		slot8 = slot0:getChapterById(slot7, true)

		if slot8.configId ~= slot1.configId then
			slot8:setEliteFleetList(Clone(slot1.eliteFleetList))
			slot0:updateChapter(slot8)
		end
	end
end

slot0_0.RemoveUnitFromSupportFleet = function(slot0, slot1)
	slot0:sendNotification(GAME.REMOVE_ELITE_TARGET_SHIP, {
		shipId = slot1.id
	})
end

slot0_0.getActiveChapter = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.data) do
		if slot6.active then
			return slot1 and slot6 or slot6:clone()
		end
	end
end

slot0_0.GetLastNormalMap = function(slot0)
	local slot1
	slot1 = Map.lastMap
	slot1 = slot1 and slot0:getMapById(Map.lastMap)

	if slot1 and slot1:isUnlock() and slot1:getMapType() == Map.SCENARIO then
		return Map.lastMap
	end

	return slot0:getLastUnlockMap().id
end

slot0_0.getLastMapForActivity = function(slot0, slot1)
	local slot2, slot3
	slot2, slot3 = nil
	slot3 = slot0:getActiveChapter()

	if slot3 then
		slot2 = slot0:getMapById(slot3:getConfig("map"))

		if slot2:isActivity() and not slot2:isRemaster() then
			return slot2.id, slot3.id
		end
	end

	slot2 = Map.lastMapForActivity and slot0:getMapById(Map.lastMapForActivity)

	if slot2 and not slot2:isRemaster() and slot2:isUnlock() and (not slot1 or slot2:getConfig("on_activity") == slot1) then
		return Map.lastMapForActivity
	end

	if Map.lastMapForActivity then
		slot0:recordLastMap(slot0_0.LAST_MAP_FOR_ACTIVITY, 0)
	end

	return slot0:getActivityLastUnlockMap(slot1)
end

slot0_0.getActivityLastUnlockMap = function(slot0, slot1)
	local slot2, slot7, slot8
	slot2 = slot0:getMapsByActivities(slot1)

	if not _.all(slot2, function (slot0)
		return slot0:getConfig("type") == Map.EVENT
	end) then
		for slot6, slot7_1 in ipairs({
			Map.ACTIVITY_EASY,
			Map.ACTIVITY_HARD
		}) do
			slot8 = underscore.filter(slot2, function (slot0)
				return slot0:getMapType() == slot7_1
			end)

			if #slot8 > 0 and underscore.any(slot8, function (slot0)
				return not slot0:isClearForActivity()
			end) then
				slot2 = slot8

				break
			end
		end
	end

	for slot6 = #slot2, 1, -1 do
		slot7 = slot2[slot6]

		if slot7:isUnlock() then
			return slot7.id
		end
	end

	if #slot2 > 0 then
		return slot2[1].id
	end
end

slot0_0.updateActiveChapterShips = function(slot0)
	local slot1
	slot1 = slot0:getActiveChapter(true)

	if slot1 then
		_.each(slot1.fleets, function (slot0)
			slot0:flushShips()
		end)
		slot0:updateChapter(slot1, ChapterConst.DirtyFleet)
	end
end

slot0_0.resetRepairTimes = function(slot0)
	slot0.repairTimes = 0
end

slot0_0.getUseableEliteMap = function(slot0)
	local slot1
	slot1 = {}
	slot5 = Map.ELITE

	for slot5, slot6 in ipairs(slot0:getMapsByType(slot5)) do
		if slot6:isEliteEnabled() then
			slot1[#slot1 + 1] = slot6
		end
	end

	return slot1
end

slot0_0.getUseableMaxEliteMap = function(slot0)
	local slot1, slot2
	slot1 = slot0:getUseableEliteMap()

	if #slot1 == 0 then
		return false
	else
		slot2 = nil

		for slot6, slot7 in ipairs(slot1) do
			if not slot2 or slot2.id < slot7.id then
				slot2 = slot7
			end
		end

		return slot2
	end
end

slot0_0.getHigestClearChapterAndMap = function(slot0)
	local slot1
	slot1 = slot0.baseMaps[1]

	for slot5, slot6 in ipairs(slot0:getNormalMaps()) do
		if not slot6:isAnyChapterClear() then
			break
		end

		slot1 = slot6
	end

	slot2 = slot0:getChapterById(slot1.chapterIds[1])

	for slot6, slot7 in ipairs(slot1:getChapters()) do
		if not slot7:isClear() then
			break
		end

		slot2 = slot7
	end

	return slot2, slot1
end

slot0_0.SortRecommendLimitation = function(slot0)
	table.sort(slot0, CompareFuncs({
		function (slot0)
			if type(slot0) == "number" then
				if slot0 == 0 then
					return 1
				else
					return -slot0
				end
			elseif type(slot0) == "string" then
				return 0
			else
				assert(false)
			end
		end
	}))
end

slot0_0.eliteFleetRecommend = function(slot0_1, slot1_1, slot2_1)
	local slot6, slot3_1, slot4_1, slot5_1
	slot3_1 = {}

	for slot7, slot8 in ipairs(slot1_1:getEliteFleetList()) do
		for slot12, slot13 in ipairs(slot8) do
			slot3_1[#slot3_1 + 1] = slot13
		end
	end

	slot4_1 = function(slot0, slot1, slot2, slot3_2)
		slot3_2 = slot3_2 or "inElite"

		return slot0_1:FleetRecommend(slot0, slot3_1, slot2, slot1, function (slot0)
			return ShipStatus.ShipStatusCheck(slot3_2, slot0, nil, {
				[slot3_2] = slot1_1:getConfig("formation")
			})
		end)
	end

	slot5_1, slot6 = slot1_1:getEliteTeamByIndex(slot2_1)

	table.insertto(slot5_1[TeamType.FormShips], switch(slot6, {
		[FleetType.Normal] = function ()
			local slot0, slot1, slot2, slot3, slot10, slot11, slot4_2, slot8_2
			slot0 = slot1_1:getConfig("limitation")[slot2_1]
			slot1 = slot0 and Clone(slot0[1])
			slot1 = slot1 or {
				0,
				0,
				0
			}
			slot2 = slot0 and Clone(slot0[2])
			slot2 = slot2 or {
				0,
				0,
				0
			}

			slot0_0.SortRecommendLimitation(slot1)
			slot0_0.SortRecommendLimitation(slot2)

			slot3 = {}
			slot4_2 = getProxy(BayProxy):getRawData()
			slot8_2 = {
				slot2,
				ShipType.VanguardShipType
			}

			for slot8_2, slot9 in pairs({
				[TeamType.Main] = {
					slot1,
					ShipType.MainShipType
				},
				[TeamType.Vanguard] = slot8_2
			}) do
				slot10, slot11 = unpack(slot9)

				table.insertto(slot3, slot4_1(underscore.filter(slot5_1[TeamType.FormShips], function (slot0)
					return slot4_2[slot0] and slot4_2[slot0]:getTeamType() == slot8_2
				end), slot10, slot11))
			end

			return slot3
		end,
		[FleetType.Submarine] = function ()
			return slot4_1(slot5_1[TeamType.FormShips], {
				0,
				0,
				0
			}, ShipType.SubShipType)
		end,
		[FleetType.Support] = function ()
			local slot0
			slot0 = slot1_1:getConfigMiscArg("submarine_support") and {
				"qian",
				"qian",
				"qian"
			}

			return slot4_1(slot5_1[TeamType.FormShips], slot0 or {
				"hang",
				"hang",
				"hang"
			}, ShipType.AllShipType, "inSupport")
		end
	}))
end

slot0_0.FleetRecommend = function(slot0, slot1, slot2_1, slot3_1, slot4, slot5_1)
	local slot7, slot9, slot13, slot6_1, slot8_1
	slot2_1 = table.shallowCopy(slot2_1)
	slot6_1 = getProxy(BayProxy)
	slot7 = getProxy(BayProxy):getRawData()

	for slot11, slot12 in ipairs(slot1) do
		slot13 = slot7[slot12]:getShipType()

		for slot17, slot18 in ipairs(slot4) do
			if ShipType.ContainInLimitBundle(slot18, slot13) then
				table.remove(slot4, slot17)

				break
			end
		end
	end

	slot8_1 = {}

	slot9 = function(slot0_2)
		local slot2, slot3
		slot2 = slot6_1
		slot2 = slot2:GetRecommendShip(underscore.filter(slot3_1, function (slot0)
			return ShipType.ContainInLimitBundle(slot0_2, slot0)
		end), slot2_1, slot5_1)

		if slot2 then
			slot3 = slot2.id
			slot2_1[#slot2_1 + 1] = slot3

			table.insert(slot8_1, slot3)
		end
	end

	for slot13, slot14 in ipairs(slot4) do
		slot9(slot14)
	end

	return slot8_1
end

slot0_0.isClear = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetChapterItemById(slot1)

	if not slot2 then
		return false
	end

	return slot2:isClear()
end

slot0_0.recordLastMap = function(slot0, slot1, slot2)
	local slot3
	slot3 = false

	if slot1 == slot0_0.LAST_MAP_FOR_ACTIVITY and slot2 ~= Map.lastMapForActivity then
		Map.lastMapForActivity = slot2
		slot3 = true
	elseif slot1 == slot0_0.LAST_MAP and slot2 ~= Map.lastMap then
		Map.lastMap = slot2
		slot3 = true
	end

	if slot3 then
		PlayerPrefs.SetInt(slot1 .. getProxy(PlayerProxy):getRawData().id, slot2)
		PlayerPrefs.Save()
	end
end

slot0_0.getLastMap = function(slot0, slot1)
	local slot3
	slot3 = PlayerPrefs.GetInt(slot1 .. getProxy(PlayerProxy):getRawData().id)

	if slot3 ~= 0 then
		return slot3
	end
end

slot0_0.IsActivitySPChapterActive = function(slot0, slot1)
	return _.any(_.reduce(slot0:getMapsByActivities(slot1), {}, function (slot0, slot1)
		table.insertto(slot0, _.select(slot1:getChapters(), function (slot0)
			return slot0:IsSpChapter()
		end))

		return slot0
	end), function (slot0)
		return slot0:isUnlock() and slot0:isPlayerLVUnlock() and slot0:enoughTimes2Start()
	end)
end

slot0_0.getSubAidFlag = function(slot0, slot1)
	local slot2, slot3, slot5, slot7, slot12
	slot2 = ys.Battle.BattleConst.SubAidFlag
	slot3 = slot0.fleet
	slot4 = false
	slot5 = _.detect(slot0.fleets, function (slot0)
		return slot0:getFleetType() == FleetType.Submarine and slot0:isValid()
	end)

	if slot5 then
		if slot5:inHuntingRange(slot3.line.row, slot3.line.column) then
			slot4 = true
		else
			slot7 = _.detect(slot5:getStrategies(), function (slot0)
				return slot0.id == ChapterConst.StrategyCallSubOutofRange
			end)

			if slot7 and slot7.count > 0 then
				slot4 = true
			end
		end
	end

	if slot4 then
		slot7 = getProxy(PlayerProxy):getRawData()
		slot8, slot9 = slot0:getFleetCost(slot3, slot1)
		slot10, slot11 = slot0:getFleetAmmo(slot5)
		slot12 = 0
		slot16 = slot0
		slot17 = slot5

		for slot16, slot17 in ipairs({
			slot0.getFleetCost(slot16, slot17, slot1)
		}) do
			slot12 = slot12 + slot17.oil
		end

		if slot11 <= 0 then
			return slot2.AMMO_EMPTY
		elseif slot7.oil <= slot12 + slot9.oil then
			return slot2.OIL_EMPTY
		else
			return true, slot5
		end
	else
		return slot2.AID_EMPTY
	end
end

slot0_0.GetChapterAuraBuffs = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.fleets) do
		if slot6:getFleetType() ~= FleetType.Support then
			for slot11, slot12 in ipairs(slot6:getMapAura()) do
				table.insert(slot1, slot12)
			end
		end
	end

	return slot1
end

slot0_0.GetChapterAidBuffs = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.fleets) do
		if slot6 ~= slot0.fleet and slot6:getFleetType() ~= FleetType.Support then
			for slot11, slot12 in pairs(slot6:getMapAid()) do
				slot1[slot11] = slot12
			end
		end
	end

	return slot1
end

slot0_0.RecordComboHistory = function(slot0, slot1, slot2)
	if slot2 ~= nil then
		slot0:SetExtendChapterData(slot1, "comboHistoryBuffer", slot2)
	else
		slot0:RemoveExtendChapterData(slot1, "comboHistoryBuffer")
	end
end

slot0_0.GetComboHistory = function(slot0, slot1)
	return slot0:GetExtendChapterData(slot1, "comboHistoryBuffer")
end

slot0_0.RecordJustClearChapters = function(slot0, slot1, slot2)
	if slot2 ~= nil then
		slot0:SetExtendChapterData(slot1, "justClearChapters", slot2)
	else
		slot0:RemoveExtendChapterData(slot1, "justClearChapters")
	end
end

slot0_0.GetJustClearChapters = function(slot0, slot1)
	return slot0:GetExtendChapterData(slot1, "justClearChapters")
end

slot0_0.RecordLastDefeatedEnemy = function(slot0, slot1, slot2)
	if slot2 ~= nil then
		slot0:SetExtendChapterData(slot1, "defeatedEnemiesBuffer", slot2)
	else
		slot0:RemoveExtendChapterData(slot1, "defeatedEnemiesBuffer")
	end
end

slot0_0.GetLastDefeatedEnemy = function(slot0, slot1)
	return slot0:GetExtendChapterData(slot1, "defeatedEnemiesBuffer")
end

slot0_0.ifShowRemasterTip = function(slot0)
	return slot0.remasterTip
end

slot0_0.setRemasterTip = function(slot0, slot1)
	slot0.remasterTip = slot1
end

slot0_0.updateRemasterTicketsNum = function(slot0, slot1)
	slot0.remasterTickets = slot1
end

slot0_0.getRemasterTicketCost = function(slot0)
	return 5
end

slot0_0.resetDailyCount = function(slot0)
	slot0.remasterDailyCount = 0
end

slot0_0.updateDailyCount = function(slot0)
	slot0.remasterDailyCount = slot0.remasterDailyCount + pg.gameset.reactivity_ticket_daily.key_value
end

slot0_0.GetSkipPrecombat = function(slot0)
	if slot0.skipPrecombat == nil then
		slot0.skipPrecombat = PlayerPrefs.GetInt("chapter_skip_precombat", 0)
	end

	return slot0.skipPrecombat > 0
end

slot0_0.UpdateSkipPrecombat = function(slot0, slot1)
	slot1 = tobool(slot1) and 1 or 0

	if slot1 ~= slot0:GetSkipPrecombat() then
		PlayerPrefs.SetInt("chapter_skip_precombat", slot1)

		slot0.skipPrecombat = slot1

		slot0:sendNotification(slot0_0.CHAPTER_SKIP_PRECOMBAT_UPDATED, slot1)
	end
end

slot0_0.GetChapterAutoFlag = function(slot0, slot1)
	return slot0:GetExtendChapterData(slot1, "AutoFightFlag")
end

slot0_0.SetChapterAutoFlag = function(slot0, slot1, slot2, slot3)
	slot2 = tobool(slot2)

	if slot2 == (slot0:GetChapterAutoFlag(slot1) == 1) then
		return
	end

	slot0:SetExtendChapterData(slot1, "AutoFightFlag", slot2 and 1 or 0)

	if slot2 then
		slot0:UpdateSkipPrecombat(true)

		if AutoBotCommand.autoBotSatisfied() then
			PlayerPrefs.SetInt("autoBotIsAcitve" .. AutoBotCommand.GetAutoBotMark(), 1)
		end

		getProxy(MetaCharacterProxy):setMetaTacticsInfoOnStart()
		pg.BrightnessMgr.GetInstance():SetScreenNeverSleep(true)

		if not LOCK_BATTERY_SAVEMODE and PlayerPrefs.GetInt(AUTOFIGHT_BATTERY_SAVEMODE, 0) == 1 and pg.BrightnessMgr.GetInstance():IsPermissionGranted() then
			pg.BrightnessMgr.GetInstance():EnterManualMode()

			if PlayerPrefs.GetInt(AUTOFIGHT_DOWN_FRAME, 0) == 1 then
				getProxy(SettingsProxy):RecordFrameRate()

				Application.targetFrameRate = 30
			end
		end
	else
		slot0:StopContinuousOperation(SYSTEM_SCENARIO, slot3)
		pg.BrightnessMgr.GetInstance():SetScreenNeverSleep(false)

		if not LOCK_BATTERY_SAVEMODE then
			pg.BrightnessMgr.GetInstance():ExitManualMode()
			getProxy(SettingsProxy):RestoreFrameRate()
		end
	end

	slot0.facade:sendNotification(slot0_0.CHAPTER_AUTO_FIGHT_FLAG_UPDATED, slot2 and 1 or 0)
	slot0.facade:sendNotification(PlayerResUI.CHANGE_TOUCH_ABLE, not slot2)
end

slot0_0.StopAutoFight = function(slot0, slot1)
	local slot2
	slot2 = slot0:getActiveChapter(true)

	if not slot2 then
		return
	end

	slot0:SetChapterAutoFlag(slot2.id, false, slot1)
end

slot0_0.FinishAutoFight = function(slot0, slot1)
	local slot3
	if slot0:GetChapterAutoFlag(slot1) == 1 then
		pg.BrightnessMgr.GetInstance():SetScreenNeverSleep(false)

		if not LOCK_BATTERY_SAVEMODE then
			pg.BrightnessMgr.GetInstance():ExitManualMode()
			getProxy(SettingsProxy):RestoreFrameRate()
		end

		slot0.facade:sendNotification(PlayerResUI.CHANGE_TOUCH_ABLE, true)
	end

	slot3 = slot0:GetExtendChapter(slot1)

	slot0:RemoveExtendChapter(slot1)

	return slot3
end

slot0_0.buildRemasterInfo = function(slot0)
	local slot6, slot7
	slot0.remasterInfo = {}

	for slot4, slot5 in ipairs(pg.re_map_template.all) do
		slot6 = pg.re_map_template[slot5]
		slot7 = slot6.activity_id
		slot7 = slot7 or 0

		for slot11, slot12 in ipairs(slot6.drop_gain) do
			if #slot12 > 0 then
				slot13, slot14, slot15, slot16 = unpack(slot12)
				slot0.remasterInfo[slot7] = defaultValue(slot0.remasterInfo[slot7], {})
				slot0.remasterInfo[slot7][slot13] = defaultValue(slot0.remasterInfo[slot7][slot13], {})
				slot0.remasterInfo[slot7][slot13][slot11] = {
					count = 0,
					receive = false,
					max = slot16
				}
			end
		end
	end
end

slot0_0.checkRemasterInfomation = function(slot0)
	if not slot0.checkRemaster then
		slot0.checkRemaster = true

		slot0:sendNotification(GAME.CHAPTER_REMASTER_INFO_REQUEST)
	end
end

slot0_0.getRemasterInfo = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot0.remasterInfo
	slot4 = slot4 and slot0.remasterInfo[slot1 or 0]

	if not slot4 then
		return nil
	end

	slot5 = slot4[slot2]

	if not slot5 then
		return nil
	end

	if slot3 then
		return slot5[slot3]
	end

	return slot5
end

slot0_0.addRemasterPassCount = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6
	slot4 = slot3 or 1
	slot5 = slot0:getRemasterInfo(slot2, slot1)

	if not slot5 then
		return
	end

	slot6 = nil

	for slot10, slot11 in pairs(slot5) do
		if slot11.count < slot11.max then
			slot11.count = slot11.count + slot4
			slot6 = true
		end
	end

	if slot6 then
		slot0:sendNotification(slot0_0.CHAPTER_REMASTER_INFO_UPDATED)
	end
end

slot0_0.markRemasterPassReceive = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0:getRemasterInfo(slot3, slot1, slot2)

	if not slot4 then
		return
	end

	if not slot4.receive then
		slot4.receive = true

		slot0:sendNotification(slot0_0.CHAPTER_REMASTER_INFO_UPDATED)
	end
end

slot0_0.anyRemasterAwardCanReceive = function(slot0)
	for slot4, slot5 in pairs(slot0.remasterInfo) do
		for slot9, slot10 in pairs(slot5) do
			for slot14, slot15 in pairs(slot10) do
				if not slot15.receive and slot15.max <= slot15.count then
					return true
				end
			end
		end
	end

	return false
end

slot0_0.AddActBossRewards = function(slot0, slot1)
	slot0.actBossItems = slot0.actBossItems or {}

	table.insertto(slot0.actBossItems, slot1)
end

slot0_0.PopActBossRewards = function(slot0)
	slot0.actBossItems = nil

	return slot0.actBossItems or {}
end

slot0_0.AddBossSingleRewards = function(slot0, slot1)
	slot0.bossSingleItems = slot0.bossSingleItems or {}

	table.insertto(slot0.bossSingleItems, slot1)
end

slot0_0.PopBossSingleRewards = function(slot0)
	slot0.bossSingleItems = nil

	return slot0.bossSingleItems or {}
end

slot0_0.WriteBackOnExitBattleResult = function(slot0)
	local slot1
	slot1 = slot0:getActiveChapter()

	if slot1 then
		if slot1:existOni() then
			slot1:clearSubmarineFleet()
			slot0:updateChapter(slot1)
		elseif slot1:isPlayingWithBombEnemy() then
			slot1.fleets = {
				slot1.fleet
			}
			slot1.findex = 1

			slot0:updateChapter(slot1)
		end
	end
end

slot0_0.GetContinuousData = function(slot0, slot1)
	return slot0.continuousData[slot1]
end

slot0_0.InitContinuousTime = function(slot0, slot1, slot2)
	slot0.continuousData[slot1] = ContinuousOperationRuntimeData.New({
		system = slot1,
		totalBattleTime = slot2,
		battleTime = slot2
	})
end

slot0_0.StopContinuousOperation = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:GetContinuousData(slot1)

	if not slot3 or not slot3:IsActive() then
		return
	end

	if slot2 == ChapterConst.AUTOFIGHT_STOP_REASON.MANUAL and slot1 == SYSTEM_SCENARIO then
		pg.TipsMgr.GetInstance():ShowTips(i18n("multiple_sorties_stop"))
	end

	slot3:Stop(slot2)
end

slot0_0.PopContinuousData = function(slot0, slot1)
	slot0.continuousData[slot1] = nil

	return slot0.continuousData[slot1]
end

slot0_0.SetLastFleetIndex = function(slot0, slot1, slot2)
	if slot2 and slot0.lastFleetIndex then
		return
	end

	slot0.lastFleetIndex = slot1
end

slot0_0.GetLastFleetIndex = function(slot0)
	return slot0.lastFleetIndex
end

slot0_0.RemoveEliteFleetCommander = function(slot0, slot1)
	local slot2, slot3, slot9
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		slot2[slot7] = true
	end

	slot3 = {}

	for slot7, slot8 in pairs(slot0.mapEliteFleetCache) do
		for slot12, slot13 in pairs(slot8) do
			for slot17, slot18 in ipairs(slot13) do
				for slot22, slot23 in ipairs(slot18[TeamType.FormCommander]) do
					if slot2[slot23] then
						slot18[TeamType.FormCommander][slot22] = 0
						slot3[slot7] = true
					end
				end
			end
		end
	end

	for slot7, slot8 in pairs(slot0.data) do
		slot9 = slot8:getConfig("formation")

		if slot3[slot9] then
			slot8:setEliteFleetList(Clone(slot0.mapEliteFleetCache[slot9]))
			slot0:updateChapter(slot8)
		end
	end
end

slot0_0.GetAutoChapterId = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ChapterAutoProxy):GetCommissionList()

	if #slot1 == 0 then
		return nil
	end

	slot2 = slot1[1]

	if slot2.type ~= ChapterAutoProxy.TYPE.SLG then
		return nil
	end

	return slot2.id
end

return slot0_0
