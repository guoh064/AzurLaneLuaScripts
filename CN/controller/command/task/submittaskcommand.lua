local slot0_0
slot0_0 = class("SubmitTaskCommand", pm.SimpleCommand)

slot0_0.GetSubmitActivityTask = function(slot0)
	return GAME.SUBMIT_ACTIVITY_TASK
end

slot0_0.GetSubmitTaskDone = function(slot0)
	return GAME.SUBMIT_TASK_DONE
end

slot0_0.GetSubmitTaskAwardDone = function(slot0)
	return GAME.SUBMIT_TASK_AWARD_DOWN
end

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot11, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot1:getType()
	slot4_1 = nil
	slot5_1 = {}
	slot6_1 = getProxy(TaskProxy)
	slot7_1 = true

	if type(slot2) == "number" or type(slot2) == "string" then
		slot4_1 = slot2
	elseif type(slot2) == "table" then
		if slot2.normal_submit then
			slot7_1 = slot2.virtual ~= nil and slot2.virtual
			slot4_1 = slot2.taskId
		else
			slot4_1 = slot2.taskId
			slot9 = slot6_1:getTaskById(slot4_1)

			assert(slot9:isSelectable())

			for slot14, slot15 in ipairs(slot9:getConfig("award_choice")[slot2.index]) do
				table.insert(slot5_1, {
					type = slot15[1],
					id = slot15[2],
					number = slot15[3]
				})
			end
		end
	end

	slot8_1 = slot6_1:getTaskById(slot4_1)

	if not slot8_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("task_is_not_existence", slot4_1))

		if slot3_1 then
			slot3_1(false)
		end

		return
	end

	if not slot8_1:isFinish() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("task_submitTask_error_notFinish"))

		if slot3_1 then
			slot3_1(false)
		end

		return
	end

	if slot8_1:isActivityTask() then
		slot11 = slot0_1:GetSubmitActivityTask()

		pg.m02:sendNotification(slot11, {
			act_id = slot8_1:getActId(),
			task_ids = {
				slot4_1
			},
			callback = function (slot0, slot1)
				if slot0 and slot3_1 then
					slot3_1(slot0)
				end
			end
		})

		return
	end

	if slot6_1:isSubmitting(slot4_1) then
		return
	else
		slot6_1:addSubmittingTask(slot4_1)
	end

	slot9 = {}

	if slot8_1:IsOverflowShipExpItem() and not slot0_1:InTaskScene() then
		table.insert(slot9, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("player_expResource_mail_fullBag"),
				onYes = slot0,
				onNo = function ()
					slot6_1:removeSubmittingTask(slot4_1)

					if slot3_1 then
						slot3_1(false)
					end
				end
			})
		end)
	end

	seriesAsync(slot9, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(20005, {
			id = slot8_1.id,
			choice_award = slot5_1
		}, 20006, function (slot0)
			local slot1, slot4
			slot6_1:removeSubmittingTask(slot4_1)

			if slot0.result == 0 then
				slot1 = PlayerConst.addTranDrop(slot0.award_list, {
					taskId = slot8_1.id
				})

				if not slot7_1 then
					for slot5 = #slot1, 1, -1 do
						if slot1[slot5].type == DROP_TYPE_VITEM then
							table.remove(slot1, slot5)
						end
					end
				end

				slot0_0.OnSubmitSuccess(slot8_1, slot3_1)

				slot4 = slot0_1:GetSubmitTaskDone()

				pg.m02:sendNotification(slot4, slot1, {
					slot8_1.id
				})

				slot4 = slot0_1:GetSubmitTaskAwardDone()

				pg.m02:sendNotification(slot4, {
					awards = slot1
				}, {
					slot8_1.id
				})
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("task_submitTask", slot0.result))

				if slot3_1 then
					slot3_1(false)
				end
			end
		end)
	end)
end

slot0_0.OnSubmitSuccess = function(slot0, slot1)
	slot0_0.CheckTaskSub(slot0)
	slot0_0.AddGuildLivness(slot0)
	slot0_0.CheckTaskType(slot0)
	slot0_0.UpdateActivity(slot0)

	if slot1 then
		slot1(true)
	end
end

slot0_0.CheckTaskSub = function(slot0)
	if slot0:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_ITEM then
		getProxy(BagProxy):removeItemById(tonumber(tonumber(slot0:getConfig("target_id"))), tonumber(slot0:getConfig("target_num")))
	elseif slot0:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_VIRTUAL_ITEM then
		getProxy(ActivityProxy):removeVitemById(tonumber(slot0:getConfig("target_id")), slot0:getConfig("target_num"))
	elseif slot0:getConfig("sub_type") == TASK_SUB_TYPE_PLAYER_RES then
		slot3 = getProxy(PlayerProxy)
		slot4 = slot3:getData()

		slot4:consume({
			[id2res(tonumber(slot0:getConfig("target_id")))] = slot0:getConfig("target_num")
		})
		slot3:updatePlayer(slot4)
	end
end

slot0_0.CheckTaskType = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("type")

	if slot1 == Task.TYPE_REFLUX then
		slot2 = getProxy(RefluxProxy)

		slot2:addPtAfterSubTasks({
			slot0
		})
	end

	if slot1 == Task.TYPE_REPEATABLE then
		-- Nothing
	elseif slot1 == 8 then
		slot0.submitTime = 1

		getProxy(TaskProxy):updateTask(slot0)
	else
		getProxy(TaskProxy):removeTask(slot0)
	end
end

slot0_0.AddGuildLivness = function(slot0)
	local slot1, slot2, slot3, slot5
	if slot0:IsGuildAddLivnessType() then
		slot1 = getProxy(GuildProxy)
		slot2 = slot1:getData()
		slot3 = 0
		slot4 = false

		if slot2 and slot0:isGuildTask() then
			slot2:setWeeklyTaskFlag(1)

			slot5 = slot2:getWeeklyTask()

			if slot5 then
				slot3 = slot5:GetLivenessAddition()
			end

			slot4 = true
		elseif slot0:IsRoutineType() then
			slot3 = pg.guildset.new_daily_task_guild_active.key_value
		elseif slot0:IsWeeklyType() then
			slot3 = pg.guildset.new_weekly_task_guild_active.key_value
		end

		if slot2 and slot3 and slot3 > 0 then
			slot2:getMemberById(getProxy(PlayerProxy):getRawData().id):AddLiveness(slot3)

			slot4 = true
		end

		if slot4 then
			slot1:updateGuild(slot2)
		end
	end
end

slot0_0.UpdateActivity = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_TASK_LIST_MONITOR)

	if slot2 and not slot2:isEnd() and table.contains(slot2:getConfig("config_data")[1] or {}, slot0.id) then
		slot1:monitorTaskList(slot2)
	end
end

slot0_0.InTaskScene = function(slot0)
	return getProxy(ContextProxy):getCurrentContext().mediator == TaskMediator
end

return slot0_0
