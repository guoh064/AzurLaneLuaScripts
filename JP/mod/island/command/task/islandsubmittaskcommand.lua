slot0 = class("IslandSubmitTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.taskId
	slot4_1 = slot2.callback
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21038, {
		task_id = slot3_1
	}, 21039, function (slot0)
		local slot1, slot2, slot3, slot5, slot6, slot7
		if slot0.result == 0 then
			local slot4_2
			slot1 = getProxy(IslandProxy):GetIsland()
			slot2 = slot1:GetTaskAgency()
			slot3 = slot2:GetTask(slot3_1)
			slot4_2 = slot3.id == slot2:GetTraceId() or slot3.id == slot2:GetMainTraceId()
			slot5 = slot3:GetExp()

			if slot3:GetType() == IslandTaskType.MAIN then
				IslandAchievementHelper.UpdateRecord(IslandAchievementType.FINISH_MAIN_TASK, slot3_1, 1)
			end

			slot6 = slot1:GetInventoryAgency()

			for slot10, slot11 in ipairs(slot3:GetRecycleItemInfos()) do
				slot6:RemoveItem(slot11.id, slot11.count)
			end

			if slot3:getConfig("is_tech_task") == 1 then
				slot1:GetTechnologyAgency():TryAutoUnlock()
			end

			slot2:RemoveTask(slot3_1)
			slot2:AddFinishId(slot3_1)
			IslandTaskHelper.OnSubmitTask({
				slot3_1
			})

			slot7 = IslandDropHelper.AddItems(slot0, slot5)

			slot2:TryAcceptAutoTasks(function ()
				if slot4_2 then
					getProxy(IslandProxy):GetIsland():GetTaskAgency():TryAutoTrackTask()
				end
			end)
			slot0_1:sendNotification(GAME.ISLAND_SUBMIT_TASK_DONE, {
				taskId = slot3_1,
				dropData = slot7,
				callback = slot4_1
			})
			slot0_1:UpdateGuide(slot3_1)

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
	end)
end

slot0.UpdateGuide = function(slot0, slot1)
	switch(slot1, {
		[IslandGuideChecker.MOVE_TASK_ID] = function ()
			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = "ISLAND_GUIDE_2"
			})
		end,
		[IslandGuideChecker.ORDER_TASK_ID] = function ()
			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = "ISLAND_GUIDE_7"
			})
		end,
		[IslandGuideChecker.INVITE_TASK_ID] = function ()
			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = "ISLAND_GUIDE_9"
			})
		end
	}, function ()
	end)
end

return slot0
