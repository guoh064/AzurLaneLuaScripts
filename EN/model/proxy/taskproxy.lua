local slot0_0
slot0_0 = class("TaskProxy", import(".NetProxy"))
slot0_0.TASK_ADDED = "task added"
slot0_0.TASK_UPDATED = "task updated"
slot0_0.TASK_REMOVED = "task removed"
slot0_0.TASK_DELETE = "task deleted"
slot0_0.TASK_PROGRESS_UPDATE = "task TASK_PROGRESS_UPDATE"
slot0_0.WEEK_TASK_UPDATED = "week task updated"
slot0_0.WEEK_TASKS_ADDED = "week tasks added"
slot0_0.WEEK_TASKS_DELETED = "week task deleted"
slot0_0.WEEK_TASK_RESET = "week task refresh"
mingshiTriggerId = 1
mingshiActivityId = 21
changdaoActivityId = 10006
changdaoTaskStartId = 5031

slot0_0.register = function(slot0_1)
	slot0_1.data = {}
	slot0_1.finishData = {}
	slot0_1.tmpInfo = {}

	slot0_1:on(20001, function (slot0)
		slot0_1:initTaskInfo(slot0.info)
		getProxy(TechnologyProxy):updateBlueprintStates()
	end)
	slot0_1:on(20002, function (slot0)
		slot0_1:updateProgress(slot0.info)
	end)
	slot0_1:on(20003, function (slot0)
		for slot4, slot5 in ipairs(slot0.info) do
			slot0_1:addTask(Task.New(slot5))
		end
	end)
	slot0_1:on(20004, function (slot0)
		for slot4, slot5 in ipairs(slot0.id_list) do
			slot0_1:deleteTaskById(slot5)
		end
	end)
	slot0_1:on(20015, function (slot0)
		pg.proxyRegister.dayProto = true
	end)

	slot0_1.taskTriggers = {}
	slot0_1.weekTaskProgressInfo = WeekTaskProgress.New()

	slot0_1:on(20101, function (slot0)
		slot0_1.weekTaskProgressInfo:Init(slot0.info)
		slot0_1:sendNotification(slot0_0.WEEK_TASK_RESET)
	end)
	slot0_1:on(20102, function (slot0)
		local slot6
		for slot4, slot5 in ipairs(slot0.task) do
			print("update sub task ", slot5)

			slot6 = WeekPtTask.New(slot5)

			slot0_1.weekTaskProgressInfo:UpdateSubTask(slot6)
			slot0_1:sendNotification(slot0_0.WEEK_TASK_UPDATED, {
				id = slot6.id
			})
		end
	end)
	slot0_1:on(20103, function (slot0)
		for slot4, slot5 in ipairs(slot0.id) do
			slot0_1.weekTaskProgressInfo:AddSubTask(WeekPtTask.New({
				progress = 0,
				id = slot5
			}))
		end

		slot0_1:sendNotification(slot0_0.WEEK_TASKS_ADDED)
	end)
	slot0_1:on(20104, function (slot0)
		for slot4, slot5 in ipairs(slot0.id) do
			print("remove sub task ", slot5)
			slot0_1.weekTaskProgressInfo:RemoveSubTask(slot5)
		end

		slot0_1:sendNotification(slot0_0.WEEK_TASKS_DELETED)
	end)
	slot0_1:on(20105, function (slot0)
		slot0_1.weekTaskProgressInfo:UpdateProgress(slot0.pt)
	end)

	slot0_1.submittingTask = {}
end

slot0_0.timeCall = function(slot0_1)
	return {
		[ProxyRegister.DayCall] = function (slot0)
			slot0_1:sendNotification(GAME.ACCEPT_ACTIVITY_TASK)
			slot0_1:sendNotification(GAME.ZERO_HOUR_OP_DONE)
		end
	}
end

slot0_0.initTaskInfo = function(slot0, slot1, slot2, slot3)
	local slot9
	for slot7, slot8 in ipairs(slot1) do
		slot9 = Task.New(slot8)

		if slot9:getConfigTable() ~= nil then
			slot9:display("loaded")

			if slot9:getTaskStatus() ~= 2 then
				slot0.data[slot9.id] = slot9
			else
				slot0.finishData[slot9.id] = slot9
			end

			slot9:setActId(slot2)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("task_notfound_error") .. tostring(slot8.id))
			Debugger.LogWarning("Missing Task Config, id :" .. tostring(slot8.id))
		end
	end

	if slot3 and #slot3 > 0 then
		for slot7, slot8 in ipairs(slot3) do
			slot9 = Task.New({
				id = slot8
			})

			if slot9:getConfigTable() ~= nil then
				slot9:display("loaded")

				slot0.finishData[slot9.id] = slot9

				slot9:setActId(slot2)
				slot9:setTaskFinish()
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("task_notfound_error") .. tostring(slot8.id))
				Debugger.LogWarning("Missing Task Config, id :" .. tostring(slot8.id))
			end
		end
	end
end

slot0_0.updateProgress = function(slot0, slot1)
	local slot7
	for slot5, slot6 in ipairs(slot1) do
		slot7 = slot0.data[slot6.id]

		if slot7 ~= nil then
			slot7.progress = slot6.progress

			slot0:updateTask(slot7)

			if not slot7:isFinish() then
				slot0:sendNotification(slot0_0.TASK_PROGRESS_UPDATE, slot7:clone())
			end
		end
	end
end

slot0_0.initActData = function(slot0, slot1, slot2, slot3)
	slot0:initTaskInfo(slot2, slot1, slot3)
end

slot0_0.updateActProgress = function(slot0, slot1, slot2)
	slot0:updateProgress(slot2)
end

slot0_0.addActData = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot2) do
		slot8 = Task.New(slot7)

		slot8:setActId(slot1)
		slot0:addTask(slot8)
	end
end

slot0_0.removeActData = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot2) do
		slot0:deleteTaskById(slot7.id)
	end
end

slot0_0.clearTimeOut = function(slot0)
	local slot2, slot7, slot9
	if not slot0.datas or #slot0.datas == 0 then
		return
	end

	slot1 = false
	slot2 = {}

	for slot6 = #slot0.datas, 1, -1 do
		slot7 = slot0.datas[slot6]

		if slot7:isActivityTask() then
			slot9 = getProxy(ActivityProxy):getActivityById(slot7:getActId())

			if not slot9 or slot9:isEnd() then
				table.insert(slot2, slot7)

				slot1 = true
			end
		end
	end

	for slot6 = 1, #slot2 do
		slot0:deleteTask(slot2[slot6])
	end
end

slot0_0.GetWeekTaskProgressInfo = function(slot0)
	return slot0.weekTaskProgressInfo
end

slot0_0.getTasksForBluePrint = function(slot0)
	local slot1
	slot1 = {}
	slot2 = pairs
	slot3 = slot0.data or {}

	for slot5, slot6 in slot2(slot3) do
		slot1[slot6.id] = slot6
	end

	for slot5, slot6 in pairs(slot0.finishData) do
		slot1[slot6.id] = slot6
	end

	return slot1
end

slot0_0.addTmpTask = function(slot0, slot1)
	slot0.tmpInfo[slot1.id] = slot1
end

slot0_0.checkTmpTask = function(slot0, slot1)
	if slot0.tmpInfo[slot1] then
		slot0:addTask(slot0.tmpInfo[slot1])

		slot0.tmpInfo[slot1] = nil
	end
end

slot0_0.addTask = function(slot0, slot1)
	assert(isa(slot1, Task), "should be an instance of Task")

	if slot0.data[slot1.id] then
		slot0:addTmpTask(slot1)

		return
	end

	if slot1:getConfigTable() == nil then
		pg.TipsMgr.GetInstance():ShowTips(i18n("task_notfound_error") .. tostring(slot1.id))
		Debugger.LogWarning("Missing Task Config, id :" .. tostring(slot1.id))

		return
	end

	slot0.data[slot1.id] = slot1:clone()

	slot0.data[slot1.id]:display("added")
	slot0.data[slot1.id]:onAdded()
	slot0.facade:sendNotification(slot0_0.TASK_ADDED, slot1:clone())
	slot0:checkAutoSubmitTask(slot0.data[slot1.id])
end

slot0_0.updateTask = function(slot0, slot1)
	local slot2
	assert(isa(slot1, Task), "should be an instance of Task")

	slot2 = slot0.data[slot1.id]

	assert(slot2 ~= nil, "task should exist")

	slot0.data[slot1.id] = slot1:clone()
	slot0.data[slot1.id].acceptTime = slot2.acceptTime

	slot0.data[slot1.id]:display("updated")
	slot0.facade:sendNotification(slot0_0.TASK_UPDATED, slot1:clone())
	slot0:checkAutoSubmitTask(slot0.data[slot1.id])
end

slot0_0.getTasks = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		table.insert(slot1, slot6)
	end

	return Clone(slot1)
end

slot0_0.getFinishTasks = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.finishData) do
		table.insert(slot1, slot6)
	end

	return Clone(slot1)
end

slot0_0.getTaskById = function(slot0, slot1)
	if slot0.data[slot1] then
		return slot0.data[slot1]:clone()
	end
end

slot0_0.getFinishTaskById = function(slot0, slot1)
	if slot0.finishData[slot1] then
		return slot0.finishData[slot1]:clone()
	end
end

slot0_0.removeFinishTaskById = function(slot0, slot1)
	if slot0.finishData[slot1] then
		slot0.finishData[slot1] = nil
	end
end

slot0_0.getTaskVO = function(slot0, slot1)
	return slot0:getTaskById(slot1) or slot0:getFinishTaskById(slot1)
end

slot0_0.getCanReceiveCount = function(slot0)
	local slot1, slot2
	slot1 = 0

	for slot5, slot6 in pairs(slot0.data) do
		if slot6:ShowOnTaskScene() and slot6:isFinish() and slot6:isReceive() == false then
			slot1 = slot1 + 1

			for slot11, slot12 in ipairs(slot6:getConfig("award_display")) do
				slot13, slot14, slot15 = unpack(slot12)

				if not LOCK_UR_SHIP and slot13 == DROP_TYPE_VITEM and Item.getConfigData(slot14).virtual_type == 20 and (not LOCK_UR_SHIP and getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]) or 0) + slot15 - (not LOCK_UR_SHIP and pg.gameset.urpt_chapter_max.description[2] or 0) > 0 then
					slot1 = slot1 - 1
				end
			end
		end
	end

	slot2 = slot0:GetWeekTaskProgressInfo()

	if slot2:CanUpgrade() then
		slot1 = slot1 + 1
	end

	return slot1 + slot2:GetCanSubmitSubTaskCnt()
end

slot0_0.getNotFinishCount = function(slot0, slot1)
	local slot3
	slot2 = slot1 or 3
	slot3 = 0

	for slot7, slot8 in pairs(slot0.data) do
		if slot8:GetRealType() == slot2 and slot8:isFinish() == false then
			slot3 = slot3 + 1
		end
	end

	return slot3
end

slot0_0.removeTask = function(slot0, slot1)
	assert(isa(slot1, Task), "should be an instance of Task")
	slot0:removeTaskById(slot1.id)
end

slot0_0.removeTaskById = function(slot0, slot1)
	local slot2
	slot2 = slot0.data[slot1]

	if slot2 == nil then
		return
	end

	if slot2:isCircle() then
		return
	end

	slot0.finishData[slot1] = slot0.data[slot1]:clone()
	slot0.finishData[slot1].submitTime = pg.TimeMgr.GetInstance():GetServerTime()
	slot0.data[slot1] = nil

	slot0:sendNotification(slot0_0.TASK_REMOVED, slot2)
	slot0:checkTmpTask(slot1)
end

slot0_0.deleteTask = function(slot0, slot1)
	assert(isa(slot1, Task), "should be an instance of Task")
	slot0:deleteTaskById(slot1.id)
end

slot0_0.deleteTaskById = function(slot0, slot1)
	local slot2
	if slot0.submittingTask[slot1] then
		print("正在提交的任务不予删除，id:" .. slot1)

		return
	end

	slot2 = slot0.data[slot1]
	slot2 = slot2 or slot0.finishData[slot1]
	slot0.data[slot1] = nil
	slot0.finishData[slot1] = nil

	if tobool(slot2) then
		slot0:sendNotification(slot0_0.TASK_DELETE, slot2)
	end
end

slot0_0.getmingshiTaskID = function(slot0, slot1)
	local slot2, slot4
	slot2 = pg.task_data_trigger[mingshiTriggerId]

	if slot2.count <= slot1 then
		slot4 = slot2.task_id

		if slot4 and not slot0:getTaskVO(slot4) then
			return slot4
		end
	end

	return 0
end

slot0_0.dealMingshiTouchFlag = function(slot0, slot1)
	local slot2, slot5
	slot2 = getProxy(ActivityProxy):getActivityById(mingshiActivityId)

	if not slot2 or slot2:isEnd() then
		return
	end

	slot3 = slot2:getConfig("config_id")
	slot5 = pg.MsgboxMgr.GetInstance()

	slot5:ShowMsgBox({
		hideNo = true,
		content = i18n("mingshi_task_tip_" .. slot1)
	})

	slot5 = slot0:getTaskById(slot2:getConfig("config_data")[1])

	if slot5 and slot5:getTaskStatus() < 1 then
		if not slot0.mingshiTouchList then
			slot0.mingshiTouchList = {}
		end

		for slot9, slot10 in pairs(slot0.mingshiTouchList) do
			if slot10 == slot1 then
				return
			end
		end

		for slot9, slot10 in pairs(slot2.data1_list) do
			if slot10 == slot1 then
				return
			end
		end

		table.insert(slot0.mingshiTouchList, slot1)
		slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 2,
			activity_id = mingshiActivityId,
			arg1 = slot1
		})
	end
end

slot0_0.mingshiTouchFlagEnabled = function(slot0)
	local slot1, slot4
	slot1 = getProxy(ActivityProxy):getActivityById(mingshiActivityId)

	if not slot1 or slot1:isEnd() then
		return
	end

	slot2 = tonumber(slot1:getConfig("config_id"))
	slot4 = slot0:getTaskById(tonumber(slot1:getConfig("config_data")[1]))

	if slot4 and slot4:getTaskStatus() < 1 then
		return true
	end

	if slot0:getTaskVO(slot2) then
		return false
	end

	return true
end

slot0_0.getAcademyTask = function(slot0, slot1_1)
	local slot2, slot4
	slot2 = getProxy(ActivityProxy)
	slot4 = _.detect(slot2:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_TASK_LIST), function (slot0)
		local slot1, slot2
		slot2 = slot0
		slot1 = slot0.getTaskShip(slot2)

		return slot1 and slot1.groupId == slot1_1
	end)

	if slot4 and not slot4:isEnd() then
		return getActivityTask(slot4, true)
	end
end

slot0_0.isFinishPrevTasks = function(slot0_1, slot1)
	local slot3
	slot3 = Task.New({
		id = slot1
	}):getConfig("open_need")

	if slot3 and type(slot3) == "table" and #slot3 > 0 then
		return _.all(slot3, function (slot0)
			local slot1, slot2
			slot1 = slot0_1
			slot2 = slot1
			slot1 = slot1.getTaskById(slot2, slot0)

			if not slot1 then
				slot2 = slot0_1:getFinishTaskById(slot0)
				slot1 = slot2
			end

			return slot1 and slot1:isReceive()
		end)
	end

	return true
end

slot0_0.isReceiveTasks = function(slot0_1, slot1)
	return _.all(slot1, function (slot0)
		local slot1, slot2
		slot1 = slot0_1
		slot2 = slot1
		slot1 = slot1.getFinishTaskById(slot2, slot0)

		return slot1 and slot1:isReceive()
	end)
end

slot0_0.pushAutoSubmitTask = function(slot0)
	for slot4, slot5 in pairs(slot0.data) do
		slot0:checkAutoSubmitTask(slot5)
	end
end

slot0_0.checkAutoSubmitTask = function(slot0, slot1_1)
	if slot1_1:getConfig("auto_commit") == 1 and slot1_1:isFinish() and not slot1_1:getAutoSubmit() then
		slot1_1:setAutoSubmit(true)
		slot0:sendNotification(GAME.SUBMIT_TASK, slot1_1.id, function (slot0)
			if slot0 and slot1_1:IsCommanderManualType() then
				getProxy(CommanderManualProxy):TaskAutoSubmitCall(slot1_1.id)
			end
		end)
	end
end

slot0_0.addSubmittingTask = function(slot0, slot1)
	slot0.submittingTask[slot1] = true
end

slot0_0.removeSubmittingTask = function(slot0, slot1)
	slot0.submittingTask[slot1] = nil
end

slot0_0.isSubmitting = function(slot0, slot1)
	return slot0.submittingTask[slot1]
end

slot0_0.triggerClientTasks = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		if slot6:isClientTrigger() then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.GetBackYardInterActionTaskList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		if slot6:IsBackYardInterActionType() then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.GetFlagShipInterActionTaskList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		if slot6:IsFlagShipInterActionType() then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

return slot0_0
