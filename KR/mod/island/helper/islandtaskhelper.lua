local slot0_0
slot0_0 = class("IslandTaskHelper")

slot0_0.GetRuntimeData = function(slot0_1, slot1)
	local slot2_1, slot3_1, slot4_1
	slot2_1 = slot1[1]
	slot3_1 = getProxy(IslandProxy)
	slot3_1 = slot3_1:GetIsland()
	slot4_1 = slot3_1:GetCharacterAgency()

	return switch(slot0_1, {
		[IslandTaskTargetType.RECYCLE] = function ()
			return slot3_1:GetInventoryAgency():GetOwnCount(slot2_1)
		end,
		[IslandTaskTargetType.TECHNOLOGY] = function ()
			return slot3_1:GetTechnologyAgency():IsFinishedTech(slot2_1) and 1 or 0
		end,
		[IslandTaskTargetType.ISLAND_LV] = function ()
			return slot3_1:GetLevel()
		end,
		[IslandTaskTargetType.FRAGMENT] = function ()
			return slot3_1:GetWildCollectAgency():ExistFragment(slot2_1) and 1 or 0
		end,
		[IslandTaskTargetType.UNLOCK_SHIP] = function ()
			return slot4_1:GetShipById(slot2_1) and 1 or 0
		end,
		[IslandTaskTargetType.FURNITURE] = function ()
			local slot0
			slot0 = slot3_1:GetAgoraAgency()

			return slot2_1 == 0 and #slot0:GetFurnitures() or #slot0:GetFurnituresByType(slot2_1)
		end,
		[IslandTaskTargetType.COMMANDER_DRESS] = function ()
			local slot0
			slot0 = slot3_1:GetDressUpAgency()

			return slot2_1 == 0 and #slot0:GetAllHasDress() or #slot0:GetHasDressByType(slot2_1)
		end,
		[IslandTaskTargetType.SHIP_DRESS] = function ()
			return slot2_1 == 0 and slot4_1:GetDiffDressCnt() or slot4_1:GetDiffDressCntByType(slot2_1)
		end,
		[IslandTaskTargetType.SHIP_SKIN] = function ()
			return slot2_1 == 0 and slot4_1:GetAllSkinCnt() or #slot4_1:GetOwnSkinListByShipId(slot2_1)
		end,
		[IslandTaskTargetType.SKIN_ALL_COLOR] = function ()
			local slot0
			slot0 = slot4_1:GetSkinData(slot2_1)

			return slot0 and slot0:IsOwnAllColor() and 1 or 0
		end,
		[IslandTaskTargetType.SKIN_COLOR] = function ()
			local slot1
			slot1 = slot4_1:GetSkinData(pg.island_skin_colordiff_template[slot2_1].skin_group)

			return slot1 and slot1:CheckColorOwned(slot2_1) and 1 or 0
		end,
		[IslandTaskTargetType.ACHIEVEMENT] = function ()
			return slot3_1:GetAchievementAgency():IsGot(slot2_1) and 1 or 0
		end,
		[IslandTaskTargetType.TASK] = function ()
			return pg.island_task[slot2_1].count_offset == 1 and slot3_1:GetTaskAgency():IsFinishTask(slot2_1) and 1 or 0
		end,
		[IslandTaskTargetType.TASK_TYPE_PLUS] = function ()
			return slot3_1:GetTaskAgency():GetFinishCntByType(slot2_1, true)
		end,
		[IslandTaskTargetType.RESTAURANT_RANK] = function ()
			return slot3_1:GetManageAgency():GetCntByRestLevel(slot2_1)
		end,
		[IslandTaskTargetType.STORY] = function ()
			local slot0
			slot0 = pg.NewStoryMgr.GetInstance()

			return slot0:IsPlayed(slot0:StoryId2StoryName(slot2_1)) and 1 or 0
		end,
		[IslandTaskTargetType.ACTION] = function ()
			return slot3_1:GetActionAgency():ExistAction(slot2_1) and 1 or 0
		end,
		[IslandTaskTargetType.COMMANDER_DRESS_ID] = function ()
			return slot3_1:GetDressUpAgency():CheckOwnDress(slot2_1) and 1 or 0
		end,
		[IslandTaskTargetType.SHIP_DRESS_ID] = function ()
			return slot4_1:GetDressIdRealCount(slot2_1)
		end,
		[IslandTaskTargetType.ACTIVITY_ORDER] = function ()
			return slot3_1:GetOrderAgency():GetFinishedCntByActId(slot2_1)
		end,
		[IslandTaskTargetType.ORDER_DAILY] = function ()
			return slot3_1:GetOrderAgency():GetFinishCnt()
		end,
		[IslandTaskTargetType.ACTION_HELLO_DAILY] = function ()
			return #slot3_1:GetNpcFeedbackAgency():GetNpcList()
		end,
		[IslandTaskTargetType.TASK_DAILY_IN_WEEK] = function ()
			return slot3_1:GetTaskAgency():GetFinishedDailyCntInWeek()
		end,
		[IslandTaskTargetType.GAME_MAX_SCORE] = function ()
			local slot1
			slot1 = getProxy(ActivityProxy):getActivityByType(pg.mode_room[slot2_1].activity_type)

			return slot1 and slot1.data2 or 0
		end,
		[IslandTaskTargetType.GAME_CUR_SCORE] = function ()
			local slot1
			slot1 = getProxy(ActivityProxy):getActivityByType(pg.mode_room[slot2_1].activity_type)

			return slot1 and slot1.data1 or 0
		end
	}, function ()
		assert(false, "not exist runtime type: " .. slot0_1)
	end)
end

slot0_0.UpdateRuntimeTaskByTargetType = function(slot0)
	local slot1
	slot1 = getProxy(IslandProxy):GetIsland():GetTaskAgency()

	for slot5, slot6 in pairs(slot1:GetTasks()) do
		if slot6:ExistTargetType(slot0) then
			slot1:UpdateTask(slot6)
		end
	end
end

slot0_0.UpdateClientTaskProgress = function(slot0, slot1)
	for slot7, slot8 in ipairs(getProxy(IslandProxy):GetIsland():GetTaskAgency():GetDiffTargetIdsByTypeAndParam(slot0, slot1)) do
		pg.m02:sendNotification(GAME.ISLAND_UPDATE_TASK, {
			progress = 1,
			taskId = 0,
			targetId = slot8
		})
	end
end

slot0_0.OnApproach = function(slot0_1)
	seriesAsync({
		function (slot0)
			local slot1
			slot1 = {}

			for slot5, slot6 in pairs(getProxy(IslandProxy):GetIsland():GetTaskAgency():GetCanAcceptTasks()) do
				if slot6:CheckAcceptOnApproach(slot0_1) then
					table.insert(slot1, slot6.id)
				end
			end

			if #slot1 > 0 then
				pg.m02:sendNotification(GAME.ISLAND_ACCEPT_TASK, {
					taskIds = slot1,
					callback = slot0
				})
			else
				slot0()
			end
		end,
		function (slot0)
			local slot1, slot2
			slot1 = {}

			for slot5, slot6 in pairs(getProxy(IslandProxy):GetIsland():GetTaskAgency():GetCanSubmitTasks()) do
				if slot6:CheckSubmitOnApproach(slot0_1) then
					local slot7_2
					slot7_2 = table.insert

					slot7_2(slot1, slot6.id)
				end
			end

			slot2 = {}

			for slot6, slot7_2 in ipairs(slot1) do
				table.insert(slot2, function (slot0)
					pg.m02:sendNotification(GAME.ISLAND_SUBMIT_TASK, {
						taskId = slot7_2,
						callback = slot0
					})
				end)
			end

			seriesAsync(slot2, slot0)
		end
	}, function ()
		slot0_0.UpdateClientTaskProgress(IslandTaskTargetType.APPROACH, slot0_1)
	end)
end

slot0_0.OnActionEnd = function(slot0)
	slot0_0.UpdateClientTaskProgress(IslandTaskTargetType.ACTION_END, slot0)
	slot0_0.UpdateClientTaskProgress(IslandTaskTargetType.ACTION_END, 0)
end

slot0_0.OnSubmitTask = function(slot0)
	IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.TASK)
	IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.TASK_TYPE_PLUS)

	if underscore.any(slot0, function (slot0)
		local slot1
		slot1 = pg.island_task[slot0]

		return slot1.type == IslandTaskType.DAILY and slot1.count_offset == 1
	end) then
		IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.TASK_DAILY_IN_WEEK)
	end
end

slot0_0._GetTaskAcceptStoryId = function(slot0)
	return pg.NewStoryMgr.GetInstance():StoryName2StoryId(pg.island_task[slot0].rec_perform)
end

slot0_0._GetTaskTargetLinkStoryIds = function(slot0)
	local slot3, slot4, slot5
	if pg.island_task_target[slot0].type ~= IslandTaskTargetType.INTERACTION then
		return nil
	end

	slot3 = pg.island_interaction[pg.island_task_target[slot0].target_param[1]]

	if slot3.type == IslandInteractionUntil.TYPE_STORY then
		slot4 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot3.param)
		slot5 = slot4 and {
			slot4
		}

		return slot5 or nil
	elseif slot3.type == IslandInteractionUntil.TYPE_PERFORMANCE then
		return IslandPerformancePerformer.GetStoryNameList(slot3.param)
	end

	return nil
end

slot0_0._GetTaskSubmitStoryIds = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = pg.island_task[slot0].com_perform
	slot2 = slot1[1]

	if not slot2 then
		return nil
	end

	slot3 = slot1[2]

	if slot2 == 1 then
		slot4 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot3)
		slot5 = slot4 and {
			slot4
		}

		return slot5 or nil
	elseif slot2 == 2 then
		return IslandPerformancePerformer.GetStoryNameList(slot3)
	end

	return nil
end

slot0_0._GetTaskLinkStoryIds = function(slot0)
	local slot1, slot2, slot8
	slot1 = {}
	slot2 = slot0_0._GetTaskAcceptStoryId(slot0.id)

	if slot2 then
		table.insert(slot1, slot2)
	end

	for slot6, slot7 in ipairs(slot0:GetTargetList()) do
		if slot7:IsFinish() then
			slot8 = slot0_0._GetTaskTargetLinkStoryIds(slot7.id)

			if slot8 then
				table.insertto(slot1, slot8)
			end
		end
	end

	return slot1
end

slot0_0._GetFinishTaskLinkStoryIds = function(slot0)
	local slot1, slot2, slot3, slot8
	slot1 = {}
	slot2 = slot0_0._GetTaskAcceptStoryId(slot0)

	if slot2 then
		table.insert(slot1, slot2)
	end

	for slot6, slot7 in ipairs(pg.island_task[slot0].target_id) do
		slot8 = slot0_0._GetTaskTargetLinkStoryIds(slot7)

		if slot8 then
			table.insertto(slot1, slot8)
		end
	end

	slot3 = slot0_0._GetTaskSubmitStoryIds(slot0)

	if slot3 then
		table.insertto(slot1, slot3)
	end

	return slot1
end

slot0_0.FixTaskLinksStory = function(slot0)
	local slot1, slot2, slot7
	slot1 = getProxy(IslandProxy):GetIsland():GetTaskAgency()
	slot2 = {}

	for slot6, slot7 in pairs(slot1:GetTasks()) do
		table.insertto(slot2, slot0_0._GetTaskLinkStoryIds(slot7))
	end

	for slot6, slot7 in ipairs(slot1:GetFinishedIds()) do
		table.insertto(slot2, slot0_0._GetFinishTaskLinkStoryIds(slot7))
	end

	for slot6 = 3110000, 3119999 do
		slot7 = pg.NewStoryMgr.GetInstance():StoryId2StoryName(slot6)

		if slot7 and pg.NewStoryMgr.GetInstance():GetPlayedFlag(slot6) then
			for slot12, slot13 in ipairs(IslandPerformancePerformer.GetStoryNameList(slot7)) do
				table.insert(slot2, slot13)
			end
		end
	end

	if #slot2 > 0 then
		pg.m02:sendNotification(GAME.STORY_UPDATE_LIST, {
			storyIds = slot2,
			callback = slot0
		})
	else
		slot0()
	end
end

return slot0_0
