slot0 = class("TaskCommonPage", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "TaskListPage"
end

slot0.OnLoaded = function(slot0)
	slot0._scrllPanel = slot0._tf:Find("right_panel/content")
	slot0._scrollView = slot0._scrllPanel:GetComponent("LScrollRect")
end

slot0.OnInit = function(slot0_1)
	slot0_1.taskCards = {}

	slot0_1._scrollView.onInitItem = function(slot0)
		slot0_1:onInitTask(slot0)
	end

	slot0_1._scrollView.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateTask(slot0, slot1)
	end
end

slot0.onInitTask = function(slot0, slot1)
	slot0.taskCards[slot1] = TaskCard.New(slot1, slot0.contextData.viewComponent)
end

slot0.onUpdateTask = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.taskCards[slot2]

	if not slot3 then
		slot0:onInitTask(slot2)

		slot3 = slot0.taskCards[slot2]
	end

	slot3:update(slot0.taskVOs[slot1 + 1])
end

slot0.Update = function(slot0, slot1, slot2, slot3)
	local slot5, slot6
	slot0:Show()

	slot0.taskVOs = {}

	for slot8, slot9 in pairs(slot0.contextData.taskVOsById) do
		if slot9:ShowOnTaskScene() and slot2[slot9:GetRealType()] then
			table.insert(slot0.taskVOs, slot9)
		end
	end

	if (slot1 == TaskScene.PAGE_TYPE_ALL or slot1 == TaskScene.PAGE_TYPE_ROUTINE) and TaskScene.IsPassScenario() and TaskScene.IsNewStyleTime() then
		slot6 = getProxy(TaskProxy)

		for slot10, slot11 in ipairs(pg.gameset.daily_task_new.description) do
			if not (slot6:getTaskById(slot11) or slot6:getFinishTaskById(slot11)) then
				table.insert(slot0.taskVOs, Task.New({
					progress = 0,
					id = slot11
				}))
			end
		end
	end

	if slot1 == TaskScene.PAGE_TYPE_ALL or slot1 == TaskScene.PAGE_TYPE_ACT then
		for slot10, slot11 in ipairs(getProxy(AvatarFrameProxy):getAllAvatarFrame()) do
			for slot16, slot17 in ipairs(slot11.tasks) do
				table.insert(slot0.taskVOs, slot17)
			end
		end
	end

	slot0:Sort()

	slot0._scrollView.enabled = true

	slot0._scrollView:SetTotalCount(#slot0.taskVOs, -1)

	slot5 = slot0:GetSliderValue()

	if slot5 > 0 then
		slot0._scrollView:ScrollTo(slot5)
	end

	if slot3 then
		slot3(slot0.taskVOs)
	end
end

slot0.GetSliderValue = function(slot0)
	local slot2
	slot1 = -1

	if slot0.contextData.targetId then
		slot2 = nil

		for slot6, slot7 in ipairs(slot0.taskVOs) do
			if slot7.id == slot0.contextData.targetId then
				slot2 = slot6 - 1

				break
			end
		end

		if slot2 then
			slot1 = slot0._scrollView:HeadIndexToValue(slot2)
		end
	end

	return slot1
end

slot0.Sort = function(slot0)
	local slot1_1, slot2_1, slot3_1, slot4_1
	slot1_1 = function(slot0, slot1, slot2_2)
		local slot3
		slot3 = function(slot0)
			for slot4, slot5 in ipairs(slot2_2) do
				if slot0 == slot5 then
					return slot4
				end
			end
		end

		return slot3(slot0) < slot3(slot1)
	end

	slot2_1 = function(slot0)
		return slot0:IsUrTask() and 1 or 0
	end

	slot3_1 = function(slot0)
		return slot0.configId or 0
	end

	slot4_1 = function(slot0, slot1)
		local slot2, slot3
		if slot0:GetRealType() == slot1:GetRealType() then
			if slot0:isAvatarTask() and slot1:isAvatarTask() then
				slot2 = slot3_1(slot0)
				slot3 = slot3_1(slot1)

				if slot2 == slot3 then
					return slot0.id < slot1.id
				else
					return slot3 < slot2
				end
			else
				return slot0.id < slot1.id
			end
		elseif slot0:getTaskStatus() == 0 then
			return slot1_1(slot0:GetRealType(), slot1:GetRealType(), {
				26,
				36,
				6,
				3,
				4,
				13,
				5,
				2,
				1,
				16
			})
		elseif slot0:getTaskStatus() == 1 then
			return slot1_1(slot0:GetRealType(), slot1:GetRealType(), {
				26,
				36,
				6,
				1,
				4,
				13,
				2,
				5,
				3,
				16
			})
		end
	end

	table.sort(slot0.taskVOs, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		if slot0:getTaskStatus() == slot1:getTaskStatus() then
			slot2 = slot0.id == 10302 and 1 or 0
			slot3 = slot1.id == 10302 and 1 or 0

			if slot2 == slot3 then
				slot4 = slot2_1(slot0)
				slot5 = slot2_1(slot1)

				if slot4 == slot5 then
					return slot4_1(slot0, slot1)
				else
					return slot5 < slot4
				end
			else
				return slot3 < slot2
			end
		else
			return slot1_1(slot0:getTaskStatus(), slot1:getTaskStatus(), {
				1,
				0,
				2,
				-1
			})
		end
	end)
end

slot0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.taskCards) do
		slot5:dispose()
	end
end

slot0.GetWaitToCheckList = function(slot0)
	local slot2
	slot1 = slot0.taskVOs or {}
	slot2 = {}

	for slot6, slot7 in pairs(slot1) do
		if slot7:getTaskStatus() == 1 and slot7:ShowOnTaskScene() then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0.ExecuteOneStepSubmit = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1
	slot1_1 = slot0_1:GetWaitToCheckList()
	slot2_1 = nil
	slot3_1 = false
	slot4_1 = nil
	slot4_1 = coroutine.wrap(function ()
		local slot0, slot1, slot2, slot6
		slot2_1, slot3_1 = slot0_1:filterOverflowTaskVOList(slot1_1)
		slot2_1 = slot0_1:filterSubmitTaskVOList(slot2_1, slot4_1)
		slot2_1 = slot0_1:filterChoiceTaskVOList(slot2_1, slot4_1)
		slot0 = {}
		slot1 = {}

		for slot5 = #slot2_1, 1, -1 do
			slot6 = slot2_1[slot5]

			if slot6:isAvatarTask() then
				if not slot0[slot6:getActId()] then
					slot0[slot6:getActId()] = {}
				end

				table.insert(slot0[slot6:getActId()], slot6.id)
				table.remove(slot2_1, slot5)
			elseif slot6:isActivityTask() then
				if not slot1[slot6:getActId()] then
					slot1[slot6:getActId()] = {}
				end

				table.insert(slot1[slot6:getActId()], slot6.id)
				table.remove(slot2_1, slot5)
			end
		end

		slot2 = function(slot0)
			for slot4, slot5 in pairs(slot0) do
				if #slot5 > 0 then
					pg.m02:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
						act_id = slot4,
						task_ids = slot5,
						callback = function (slot0, slot1, slot2)
							slot4_1()
						end
					})
					coroutine.yield()
				end
			end
		end

		if #slot2_1 > 0 then
			slot0_1:emit(TaskMediator.STORE_ACTIVITY_AWARDS, true)
		end

		slot2(slot0)
		slot2(slot1)
		slot0_1:emit(TaskMediator.STORE_ACTIVITY_AWARDS, false)

		if #slot2_1 > 0 then
			pg.m02:sendNotification(GAME.MERGE_TASK_ONE_STEP_AWARD, {
				resultList = slot2_1
			})
		end
	end)

	slot4_1()

	if slot3_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("award_overflow_tip"))

		slot3_1 = false
	end
end

slot0.filterOverflowTaskVOList = function(slot0, slot1)
	local slot2, slot17
	slot2 = {}
	slot3 = getProxy(PlayerProxy):getData()
	slot5 = slot3.gold
	slot6 = slot3.oil
	slot7 = not LOCK_UR_SHIP and getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]) or 0
	slot8 = pg.gameset.max_gold.key_value
	slot9 = pg.gameset.max_oil.key_value
	slot10 = not LOCK_UR_SHIP and pg.gameset.urpt_chapter_max.description[2] or 0
	slot11 = false

	for slot15, slot16 in pairs(slot1) do
		slot17 = slot16:judgeOverflow(slot5, slot6, slot7)

		if not slot17 then
			table.insert(slot2, slot16)
		end

		if slot17 then
			slot11 = true
		end
	end

	return slot2, slot11
end

slot0.filterSubmitTaskVOList = function(slot0, slot1, slot2_1)
	local slot10, slot3_1
	slot3_1 = {}

	for slot8, slot9_1 in ipairs(slot1) do
		if slot9_1:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_ITEM or slot9_1:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_VIRTUAL_ITEM or slot9_1:getConfig("sub_type") == TASK_SUB_TYPE_PLAYER_RES then
			slot10 = DROP_TYPE_ITEM

			if slot9_1:getConfig("sub_type") == TASK_SUB_TYPE_PLAYER_RES then
				slot10 = DROP_TYPE_RESOURCE
			end

			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				type = MSGBOX_TYPE_ITEM_BOX,
				content = i18n("sub_item_warning"),
				items = {
					{
						type = slot10,
						id = tonumber(slot9_1:getConfig("target_id")),
						count = slot9_1:getConfig("target_num")
					}
				},
				onYes = function ()
					table.insert(slot3_1, slot9_1)
					slot2_1()
				end,
				onNo = function ()
					slot2_1()
				end
			})
			coroutine.yield()
		else
			table.insert(slot3_1, slot9_1)
		end
	end

	return slot3_1
end

slot0.filterChoiceTaskVOList = function(slot0, slot1, slot2_1)
	local slot11, slot3_1
	slot3_1 = {}

	for slot8, slot9_1 in ipairs(slot1) do
		if slot9_1:isSelectable() then
			local slot10_1, slot12_1
			slot10_1 = slot9_1:getConfig("award_choice")
			slot11 = {}

			for slot15, slot16 in ipairs(slot10_1) do
				slot11[#slot11 + 1] = {
					type = slot16[1],
					id = slot16[2],
					count = slot16[3],
					index = slot15
				}
			end

			slot12_1 = nil

			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				type = MSGBOX_TYPE_ITEM_BOX,
				content = i18n("select_award_warning"),
				items = slot11,
				itemFunc = function (slot0)
					slot12_1 = slot0.index
				end,
				onYes = function ()
					local slot0
					if not slot12_1 then
						pg.TipsMgr.GetInstance():ShowTips(i18n("no_item_selected_tip"))
					else
						slot0 = {}

						for slot5, slot6 in ipairs(slot10_1[slot12_1]) do
							table.insert(slot0, {
								type = slot6[1],
								id = slot6[2],
								number = slot6[3]
							})
						end

						slot9_1.choiceItemList = slot0

						table.insert(slot3_1, slot9_1)
						slot2_1()
					end
				end,
				onNo = function ()
					slot2_1()
				end
			})
			coroutine.yield()
		else
			table.insert(slot3_1, slot9_1)
		end
	end

	return slot3_1
end

return slot0
