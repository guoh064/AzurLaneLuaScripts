local slot0_0, slot1_0
slot0_0 = class("BossRushChapterRemasterHelper")
slot1_0 = {
	SP = 2,
	SIA = 4,
	SEA = 3,
	EX = 1
}

slot0_0.GetExOrSp4Filter = function(slot0)
	if slot0 == slot1_0.EX or slot0 == slot1_0.SP then
		return slot0
	elseif slot0 == slot1_0.SEA or slot0 == slot1_0.SIA then
		return slot1_0.SP
	end

	return slot1_0.EX
end

slot0_0.IsRemasterByActivity = function(slot0)
	local slot2
	slot2 = pg.re_map_template[slot0].activity_type

	return slot2 == slot1_0.SEA or slot2 == slot1_0.SIA
end

slot0_0.GetRemasterByActivityId = function(slot0)
	local slot6
	if not slot0 then
		return nil
	end

	for slot4, slot5 in ipairs(pg.re_map_template.all) do
		slot6 = pg.re_map_template[slot5]

		if slot6.activity_id == slot0 then
			return slot6
		end
	end
end

slot0_0.GetActivityRemasterByFinalSeriesId = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0_0.GetRemasterByActivityId(slot0)

	if not slot2 or not slot0_0.IsRemasterByActivity(slot2.id) then
		return nil
	end

	slot3 = slot2.config_data
	slot3 = slot3 or {}

	if slot3[#slot3] == slot1 then
		return slot2
	end
end

slot0_0.GetMemoryGroupStoryIds = function(slot0)
	local slot1, slot5, slot6, slot7, slot11, slot2_1, slot3_1, slot4_1
	slot1 = slot0 and pg.memory_group[slot0]

	if not slot1 then
		return {}
	end

	slot2_1 = pg.NewStoryMgr.GetInstance()
	slot3_1 = {}
	slot4_1 = {}

	slot5 = function(slot0)
		local slot1, slot2
		if not slot0 or slot0 == "" then
			return
		end

		slot1, slot2 = slot2_1:StoryName2StoryId(slot0)

		if slot1 and slot1 > 0 and not slot4_1[slot1] and not slot2_1:GetPlayedFlag(slot1) then
			slot4_1[slot1] = true

			table.insert(slot3_1, slot1)
		end

		if slot2 and slot2 > 0 and not slot4_1[slot2] and not slot2_1:GetPlayedFlag(slot2) then
			slot4_1[slot2] = true

			table.insert(slot3_1, slot2)
		end
	end

	slot6 = ipairs
	slot7 = slot1.memories or {}

	for slot9, slot10 in slot6(slot7) do
		slot11 = pg.memory_template[slot10]

		if slot11 then
			slot5(slot11.story)

			if type(slot11.unlock_pre) == "table" then
				for slot15, slot16 in ipairs(slot11.unlock_pre) do
					slot5(slot16)
				end
			else
				slot5(slot11.unlock_pre)
			end
		end
	end

	return slot3_1
end

slot0_0.UnlockMemoryGroupStories = function(slot0, slot1)
	local slot2
	slot1 = slot1 or {}
	slot2 = slot0_0.GetMemoryGroupStoryIds(slot0)

	if #slot2 <= 0 then
		if slot1.callback then
			slot1.callback()
		end

		return slot2
	end

	if slot1.sync then
		pg.m02:sendNotification(GAME.STORY_UPDATE_LIST, {
			storyIds = slot2,
			callback = slot1.callback
		})
	else
		pg.NewStoryMgr.GetInstance():SetPlayedFlagList(slot2)

		if slot1.callback then
			slot1.callback()
		end
	end

	return slot2
end

slot0_0.ShowUnlockMemoryMsgBox = function(slot0, slot1, slot2, slot3)
	local slot4
	if not slot0 or not slot1 or #slot1 <= 0 then
		if slot3 then
			slot3()
		end

		return
	end

	slot4 = pg.MsgboxMgr.GetInstance()

	slot4:ShowMsgBox({
		yesText = "text_go",
		content = i18n("levelScene_remaster_story_tip", pg.memory_group[slot0].title),
		onYes = slot2,
		onNo = slot3
	})
end

slot0_0.MarkMemoryGroupNotification = function(slot0)
	if not slot0 then
		return
	end

	PlayerPrefs.SetInt("MEMORY_GROUP_NOTIFICATION" .. getProxy(PlayerProxy):getRawData().id .. " " .. slot0, 1)
	PlayerPrefs.Save()
end

slot0_0.IsAllStoriesPlayed = function(slot0)
	local slot1, slot2, slot3, slot10, slot11
	slot1 = slot0 and pg.memory_group[slot0]

	if not slot1 then
		return false
	end

	slot2 = slot1.memories

	if not slot2 then
		return true
	end

	slot3 = pg.NewStoryMgr.GetInstance()
	slot4 = slot3:GetPlayedList()
	slot5 = pg.memory_template

	for slot9 = 1, #slot2 do
		slot10 = slot5[slot2[slot9]]
		slot11 = slot10 and slot10.story

		if slot11 and slot11 ~= "" then
			slot12, slot13 = slot3:StoryName2StoryId(slot11)

			if slot12 and slot12 > 0 and not slot4[slot12] then
				return false
			end
		end
	end

	return true
end

slot0_0.UnlockMemoryGroupStoriesAndShowMsgBox = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = slot0_0.IsAllStoriesPlayed(slot0_1)
	slot3_1 = slot0_0.UnlockMemoryGroupStories(slot0_1)

	if #slot3_1 <= 0 then
		return false
	end

	if slot2 then
		return false
	end

	slot0_0.ShowUnlockMemoryMsgBox(slot0_1, slot3_1, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLD_COLLECTION, {
			page = WorldMediaCollectionScene.PAGE_MEMORTY,
			memoryGroup = slot0_1
		})
	end, function ()
		slot0_0.MarkMemoryGroupNotification(slot0_1)

		if slot1_1 then
			slot1_1(slot3_1)
		end
	end)

	return true
end

slot0_0.GetPermanentActivityTicketCost = function(slot0, slot1)
	local slot2, slot3, slot4
	if not slot0 or not slot1 or not pg.activity_task_permanent[slot0] then
		return 0
	end

	slot2 = slot0_0.GetRemasterByActivityId(slot0)

	if not slot2 then
		return 0
	end

	slot3 = ipairs
	slot4 = slot2.config_data or {}

	for slot6, slot7 in slot3(slot4) do
		if slot7 == slot1 then
			return slot2.tickets[slot6] or 0
		end
	end

	return 0
end

slot0_0.GetChapterIds = function(slot0)
	local slot1
	if slot0_0.IsRemasterByActivity(slot0) then
		return {}
	else
		slot1 = pg.re_map_template[slot0]

		return slot1 and slot1.config_data or {}
	end
end

slot0_0.GetAllNonActivityIds = function()
	local slot0_1
	slot0_1 = {}

	_.each(pg.re_map_template.all, function (slot0)
		if not slot0_0.IsRemasterByActivity(slot0) then
			table.insert(slot0_1, slot0)
		end
	end)

	return slot0_1
end

slot0_0.GetProgress = function(slot0)
	local slot1, slot2, slot3
	if not slot0 then
		return 0
	end

	slot2 = slot0

	if slot0_0.IsRemasterByActivity(slot2) then
		slot1 = pg.re_map_template[slot0]
		slot2 = slot1 and getProxy(ActivityProxy):getActivityById(slot1.activity_id)

		if not slot2 then
			return getProxy(ActivityPermanentProxy):GetActivityProgress(slot1.activity_id)
		end

		slot3 = 0

		for slot7, slot8 in ipairs(slot1.config_data) do
			if slot2:HasPassSeries(slot8) then
				slot3 = math.max(slot3, slot1.chapter_progress[slot7])
			end
		end

		return slot3
	else
		slot1 = getProxy(ChapterProxy)
		slot2 = pg.re_map_template[slot0]
		slot3 = 0

		for slot7, slot8 in ipairs(slot2.config_data) do
			if slot1:getChapterById(slot8):isClear() then
				slot3 = math.max(slot3, slot2.chapter_progress[slot7])
			end
		end

		return slot3
	end
end

slot0_0.ChapterAwardInfo = function(slot0, slot1)
	local slot4, slot10
	if not slot0 then
		return nil
	end

	slot2 = nil
	slot3 = getProxy(ChapterProxy)
	slot4 = pg.re_map_template[slot0]
	slot1 = slot1 or slot4.activity_id or 0

	if slot0 and #slot4.drop_gain > 0 then
		for slot8, slot9 in ipairs(slot4.drop_gain) do
			slot10 = #slot9 > 0 and slot3:getRemasterInfo(slot1, slot9[1], slot8)

			if slot10 and slot10.receive == false then
				slot2 = {
					slot8,
					slot9,
					slot1
				}

				break
			end
		end
	end

	return slot2
end

slot0_0.ExistCanGetAward = function(slot0, slot1)
	local slot3, slot13
	if not slot0 then
		return false
	end

	slot2 = getProxy(ChapterProxy)
	slot3 = pg.re_map_template[slot0]
	slot1 = slot1 or slot3.activity_id or 0

	for slot7, slot8 in ipairs(slot3.drop_gain) do
		if #slot8 > 0 then
			slot9, slot10, slot11, slot12 = unpack(slot8)
			slot13 = slot2:getRemasterInfo(slot1, slot9, slot7)

			if slot13 and not slot13.receive and slot12 <= slot13.count then
				return true
			end
		end
	end

	return false
end

slot0_0.GetAwardName = function(slot0, slot1)
	local slot2
	if slot0 and slot0 > 0 then
		if pg.activity_series_enemy then
			slot2 = pg.activity_series_enemy[slot1]

			if not slot2 then
				slot2 = pg.extraenemy_series_template
				slot2 = slot2 and pg.extraenemy_series_template[slot1]
			end
		end

		return slot2 and (slot2.name or slot2.chapter_name2 or slot2.chapter_name) or ""
	end

	return pg.chapter_template[slot1].chapter_name
end

return slot0_0
