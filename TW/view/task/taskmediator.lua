local slot0_0
slot0_0 = class("TaskMediator", import("..base.ContextMediator"))
slot0_0.ON_TASK_SUBMIT = "TaskMediator:ON_TASK_SUBMIT"
slot0_0.ON_TASK_GO = "TaskMediator:ON_TASK_GO"
slot0_0.TASK_FILTER = "TaskMediator:TASK_FILTER"
slot0_0.ON_SUBMIT_AVATAR_TASK = "TaskMediator:ON_SUBMIT_AVATAR_TASK"
slot0_0.ON_SUBMIT_WEEK_PROGREE = "TaskMediator:ON_SUBMIT_WEEK_PROGREE"
slot0_0.ON_BATCH_SUBMIT_WEEK_TASK = "TaskMediator:ON_BATCH_SUBMIT_WEEK_TASK"
slot0_0.ON_SUBMIT_WEEK_TASK = "TaskMediator:ON_SUBMIT_WEEK_TASK"
slot0_0.CLICK_GET_ALL = "TaskMediator:CLICK_GET_ALL"
slot0_0.ON_DROP = "TaskMediator:ON_DROP"
slot0_0.STORE_ACTIVITY_AWARDS = "TaskMediator:STORE_ACTIVITY_AWARDS"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_SUBMIT_WEEK_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_WEEK_TASK, {
			id = slot1.id
		})
	end)
	slot0_1:bind(slot0_0.ON_SUBMIT_AVATAR_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot1:getActId(),
			task_ids = {
				slot1.id
			}
		})
	end)
	slot0_1:bind(slot0_0.ON_SUBMIT_WEEK_PROGREE, function (slot0)
		slot0_1:sendNotification(GAME.SUBMIT_WEEK_TASK_PROGRESS)
	end)
	slot0_1:bind(slot0_0.ON_BATCH_SUBMIT_WEEK_TASK, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BATCH_SUBMIT_WEEK_TASK, {
			ids = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_DROP, function (slot0, slot1, slot2)
		local slot3
		if slot1.type == DROP_TYPE_EQUIP then
			slot0_1:addSubLayers(Context.New({
				mediator = EquipmentInfoMediator,
				viewComponent = EquipmentInfoLayer,
				data = {
					equipmentId = slot1:getConfig("id"),
					type = EquipmentInfoMediator.TYPE_DISPLAY,
					onRemoved = slot2
				}
			}))
		elseif slot1.type == DROP_TYPE_SPWEAPON then
			slot0_1:addSubLayers(Context.New({
				mediator = SpWeaponInfoMediator,
				viewComponent = SpWeaponInfoLayer,
				data = {
					spWeaponConfigId = slot1:getConfig("id"),
					type = SpWeaponInfoLayer.TYPE_DISPLAY,
					onRemoved = slot2
				}
			}))
		else
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				type = MSGBOX_TYPE_SINGLE_ITEM,
				drop = slot1,
				onNo = slot2,
				onYes = slot2
			})
		end
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1_2)
		local slot3, slot5
		slot3 = getProxy(ActivityProxy):getActivityById(ActivityConst.JYHZ_ACTIVITY_ID)

		if slot3 then
			slot5 = _.flatten(slot3:getConfig("config_data"))

			if slot1_2.id == slot5[#slot5] then
				pg.NewStoryMgr.GetInstance():Play("YIXIAN8", function ()
					slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1_2.id)
				end)

				return
			end
		end

		if slot1_2.index then
			slot0_1:sendNotification(GAME.SUBMIT_TASK, {
				taskId = slot1_2.id,
				index = slot1_2.index
			})
		else
			slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1_2.id)
		end
	end)
	slot0_1:bind(slot0_0.ON_TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.STORE_ACTIVITY_AWARDS, function (slot0, slot1)
		slot0_1.storeActivityAwardFlag = slot1
	end)
	slot0_1:SetTaskVOs()
	slot0_1.viewComponent:SetWeekTaskProgressInfo(getProxy(TaskProxy):GetWeekTaskProgressInfo())
end

slot0_0.SetTaskVOs = function(slot0)
	local slot2
	slot2 = getProxy(TaskProxy):getData()
	slot3 = getProxy(BagProxy)

	for slot7, slot8 in pairs(slot2) do
		if slot8:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_ITEM then
			slot8.progress = slot3:getItemCountById(tonumber(tonumber(slot8:getConfig("target_id"))))
		elseif slot8:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_VIRTUAL_ITEM then
			slot8.progress = getProxy(ActivityProxy):getVirtualItemNumber(tonumber(slot8:getConfig("target_id")))
		end
	end

	slot0.viewComponent:setTaskVOs(slot2)
end

slot0_0.enterLevel = function(slot0, slot1)
	local slot3, slot4
	slot3 = getProxy(ChapterProxy):getChapterById(slot1)

	if slot3 then
		slot4 = {
			mapIdx = slot3:getConfig("map")
		}

		if slot3.active then
			slot4.chapterId = slot3.id
		else
			slot4.openChapterId = slot1
		end

		slot0:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, slot4)
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		TaskProxy.TASK_ADDED,
		TaskProxy.TASK_UPDATED,
		TaskProxy.TASK_REMOVED,
		TaskProxy.TASK_DELETE,
		GAME.SUBMIT_TASK_DONE,
		slot0_0.TASK_FILTER,
		GAME.BEGIN_STAGE_DONE,
		GAME.CHAPTER_OP_DONE,
		TaskProxy.WEEK_TASK_UPDATED,
		TaskProxy.WEEK_TASKS_ADDED,
		TaskProxy.WEEK_TASKS_DELETED,
		GAME.SUBMIT_WEEK_TASK_DONE,
		GAME.SUBMIT_WEEK_TASK_PROGRESS_DONE,
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		GAME.SUBMIT_AVATAR_TASK_DONE,
		TaskProxy.WEEK_TASK_RESET,
		GAME.MERGE_TASK_ONE_STEP_AWARD_DONE,
		AvatarFrameProxy.FRAME_TASK_TIME_OUT
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == TaskProxy.TASK_ADDED then
		if slot3:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_ITEM then
			slot3.progress = getProxy(BagProxy):getItemCountById(tonumber(tonumber(slot3:getConfig("target_id"))))
		elseif slot3:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_VIRTUAL_ITEM then
			slot3.progress = getProxy(ActivityProxy):getVirtualItemNumber(tonumber(slot3:getConfig("target_id")))
		end

		slot0_1.viewComponent:addTask(slot3)
	elseif slot2 == GAME.CHAPTER_OP_DONE then
		if slot0_1.chapterId then
			slot0_1:enterLevel(slot0_1.chapterId)

			slot0_1.chapterId = nil
		end
	elseif slot2 == TaskProxy.TASK_UPDATED then
		if slot3:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_ITEM then
			slot3.progress = getProxy(BagProxy):getItemCountById(tonumber(tonumber(slot3:getConfig("target_id"))))
		elseif slot3:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_VIRTUAL_ITEM then
			slot3.progress = getProxy(ActivityProxy):getVirtualItemNumber(tonumber(slot3:getConfig("target_id")))
		end

		slot0_1.viewComponent:updateTask(slot3)
	elseif slot2 == TaskProxy.TASK_REMOVED or slot2 == TaskProxy.TASK_DELETE then
		slot0_1.viewComponent:removeTask(slot3)
	elseif slot2 == slot0_0.TASK_FILTER then
		slot0_1.viewComponent:GoToFilter(slot3)
	else
		if slot2 == GAME.SUBMIT_TASK_DONE then
			local slot4_1
			slot4_1 = slot1:getType()
			slot5 = slot3
			slot6 = getProxy(TaskProxy)
			slot0_1.viewComponent.onShowAwards = true

			if slot0_1.activityAwards and #slot0_1.activityAwards > 0 then
				for slot10, slot11 in ipairs(slot0_1.activityAwards) do
					table.insert(slot5, slot11)
				end

				slot0_1.activityAwards = {}
			end

			slot0_1:addAwardShow(slot5, function ()
				local slot0
				slot0_1.viewComponent.onShowAwards = nil

				slot0_1:accepetActivityTask()
				slot0_1.viewComponent:refreshPage()
				slot0_1.viewComponent:updateOneStepBtn()

				slot0 = {}

				for slot4, slot5_2 in ipairs(slot4_1) do
					table.insert(slot0, function (slot0)
						slot0_1:PlayStoryForTaskAct(slot5_2, slot0)
					end)
				end

				if slot0_1.refreshWeekTaskPageFlag then
					slot0_1.viewComponent:RefreshWeekTaskPage()

					slot0_1.refreshWeekTaskPageFlag = nil
				end

				table.insert(slot0, function (slot0)
					getProxy(FeastProxy):HandleTaskStories(slot4_1, slot0)
				end)

				if #slot0 > 0 then
					seriesAsync(slot0)
				end
			end)

			return
		end

		if slot2 == GAME.BEGIN_STAGE_DONE then
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
		elseif slot2 == TaskProxy.WEEK_TASKS_ADDED or slot2 == TaskProxy.WEEK_TASKS_DELETED or slot2 == TaskProxy.WEEK_TASK_UPDATED then
			slot0_1.viewComponent:RefreshWeekTaskPage()
		elseif slot2 == GAME.SUBMIT_WEEK_TASK_DONE then
			slot4 = slot0_1.viewComponent

			slot4:RefreshWeekTaskPageBefore(slot3.id)

			slot4 = function()
				slot0_1.viewComponent:RefreshWeekTaskPage()
			end

			if #slot3.awards > 0 then
				slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot4)
			else
				slot4()
			end
		elseif slot2 == GAME.SUBMIT_WEEK_TASK_PROGRESS_DONE then
			slot4 = function()
				slot0_1.viewComponent:RefreshWeekTaskProgress()
			end

			if #slot3.awards > 0 then
				slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot4)
			else
				slot4()
			end
		elseif slot2 == GAME.SUBMIT_AVATAR_TASK_DONE or slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
			slot4 = function()
				slot0_1.viewComponent:refreshPage()

				slot0_1.refreshWeekTaskPageFlag = true
			end

			if #slot3.awards > 0 then
				if slot0_1.storeActivityAwardFlag then
					if not slot0_1.activityAwards then
						slot0_1.activityAwards = {}
					end

					for slot8, slot9 in ipairs(slot3.awards) do
						table.insert(slot0_1.activityAwards, slot9)
					end
				else
					slot0_1:addAwardShow(slot3.awards, slot4)
				end
			else
				slot4()
			end
		elseif slot2 == TaskProxy.WEEK_TASK_RESET then
			slot0_1:SetTaskVOs()
			slot0_1.viewComponent:ResetWeekTaskPage()
		elseif slot2 == GAME.MERGE_TASK_ONE_STEP_AWARD_DONE then
			slot0_1.refreshWeekTaskPageFlag = true

			slot0_1:sendNotification(GAME.SUBMIT_TASK_DONE, slot3.awards, slot3.taskIds)
		elseif slot2 == AvatarFrameProxy.FRAME_TASK_TIME_OUT then
			slot0_1.viewComponent:refreshPage()
		end
	end
end

slot0_0.addAwardShow = function(slot0, slot1, slot2)
	if not slot1 or #slot1 == 0 then
		return
	end

	if not slot0.awardsShowList then
		slot0.awardsShowList = {}
	end

	table.insert(slot0.awardsShowList, {
		awards = slot1,
		callback = slot2
	})

	if slot0.isShowAwardFlag then
		return
	else
		slot0:showAwardList()
	end
end

slot0_0.showAwardList = function(slot0_1)
	local slot2
	if slot0_1.isShowAwardFlag then
		return
	end

	if slot0_1.awardsShowList and #slot0_1.awardsShowList > 0 then
		local slot1_1
		slot0_1.isShowAwardFlag = true
		slot1_1 = table.remove(slot0_1.awardsShowList, 1)
		slot2 = slot0_1.viewComponent

		slot2:emit(BaseUI.ON_ACHIEVE, slot1_1.awards, function ()
			if slot1_1.callback then
				slot1_1.callback()
			end

			slot0_1.isShowAwardFlag = false

			slot0_1:showAwardList()
		end)
	end
end

slot0_0.accepetActivityTask = function(slot0)
	slot0:sendNotification(GAME.ACCEPT_ACTIVITY_TASK)
end

slot0_0.PlayStoryForTaskAct = function(slot0, slot1, slot2)
	local slot4, slot11, slot13, slot14
	slot4 = nil

	for slot8, slot9 in ipairs(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_TASK_LIST)) do
		if slot9 and not slot9:isEnd() then
			slot11 = 0
			slot12 = 0

			for slot16, slot17 in ipairs(slot9:getConfig("config_data")) do
				if type(slot17) == "table" then
					for slot21, slot22 in ipairs(slot17) do
						if slot22 == slot1 then
							slot11 = slot16
							slot12 = slot21
						end
					end
				elseif type(slot17) == "number" and slot17 == slot1 then
					slot11 = slot16
					slot12 = slot16
				end
			end

			slot13 = slot9:getConfig("config_client").story
			slot13 = slot13 or {}

			if slot13[slot11] then
				slot14 = slot13[slot11][slot12]

				if slot14 and not pg.NewStoryMgr.GetInstance():IsPlayed(slot14) then
					slot4 = slot14
				end
			end
		end
	end

	if slot4 then
		pg.NewStoryMgr.GetInstance():Play(slot4, slot2)
	else
		slot2()
	end
end

return slot0_0
