local slot0_0
slot0_0 = class("IslandTaskAgency", import(".IslandBaseAgency"))
slot0_0.TASK_ADDED = "IslandTaskAgency.TASK_ADDED"
slot0_0.TASK_UPDATED = "IslandTaskAgency.TASK_UPDATED"
slot0_0.TASK_REMOVED = "IslandTaskAgency.TASK_REMOVED"
slot0_0.FUTURE_TASK_REMOVED = "IslandTaskAgency.FUTURE_TASK_REMOVED"
slot0_0.TASK_FINISH = "IslandTaskAgency.TASK_FINISH"

slot0_0.OnInit = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.task_info
	slot2 = slot2 or {}
	slot0.finishedDailyCntInWeek = slot2.week_daily_task_num or 0
	slot0.traceId = slot2.focus_id or 0
	slot0.finishedIds = slot2.task_id_list_finish or {}
	slot0.tasks = {}
	slot3 = ipairs
	slot4 = slot2.task_list or {}

	for slot6, slot7 in slot3(slot4) do
		slot8 = IslandTask.New(slot7)
		slot0.tasks[slot8.id] = slot8
	end

	slot0:InitFutureTasks(slot2.task_list_random or {})
	slot0:SetMainTraceId(slot0:GetPriorityMainTraceTaskId())

	slot0.acceptCheckTimestampTags = {}

	if slot0.traceId ~= 0 then
		slot3 = slot0.tasks[slot0.traceId]

		if slot3 and slot3:GetType() == IslandTaskType.MAIN or not slot0:IsShowInTaskUI(slot3) then
			slot0.traceId = 0
		end
	end
end

slot0_0.InitFutureTasks = function(slot0_1, slot1)
	local slot7
	slot0_1.mutexIds = Clone(slot0_1.finishedIds)

	for slot5, slot6 in pairs(slot0_1.tasks) do
		table.insert(slot0_1.mutexIds, slot6.id)
	end

	slot0_1.futureTasks = {}
	slot0_1.randomTaskTimes = {}

	for slot5, slot6 in ipairs(slot1) do
		slot0_1.randomTaskTimes[slot6.task_id] = slot6.timestamp

		if not slot0_1:CheckMutex(slot6.task_id) then
			slot7 = IslandFutureTask.New(slot6)
			slot0_1.futureTasks[slot7.id] = slot7
		end
	end

	for slot5, slot6 in ipairs(IslandTaskType.GetPermanentTypes()) do
		underscore.each(underscore.select(pg.island_task.get_id_list_by_type[slot6] or {}, function (slot0)
			return pg.island_task[slot0].unlock_time ~= "stop" and not slot0_0.IsServerAcceptType(slot0) and not slot0_1:CheckMutex(slot0)
		end), function (slot0)
			local slot1
			slot1 = IslandFutureTask.New({
				task_id = slot0
			})
			slot0_1.futureTasks[slot1.id] = slot1
		end)
	end

	slot0_1:BuildObjectTaskHudData()
end

slot0_0.BuildObjectTaskHudData = function(slot0)
	IslandObjectTaskHudHelper.BuildData(table.mergeArray(underscore.keys(slot0.tasks), underscore.keys(slot0.futureTasks)))
end

slot0_0.CheckMutex = function(slot0_1, slot1)
	local slot2
	if slot0_1:IsPassId(slot1) then
		return true
	end

	slot2 = pg.island_task[slot1].unlock_condition

	if slot2 == "" or #slot2 == 0 then
		return false
	end

	return underscore.any(slot2, function (slot0)
		return slot0[1] == IslandTaskConditionType.MUTEX_TASK and table.contains(slot0_1.mutexIds, slot0[2])
	end)
end

slot0_0.GetFinishedIds = function(slot0)
	return slot0.finishedIds
end

slot0_0.IsFinishTask = function(slot0, slot1)
	return table.contains(slot0.finishedIds, slot1)
end

slot0_0.GetFinishCntByType = function(slot0, slot1_1, slot2_1)
	return underscore.reduce(slot0.finishedIds, 0, function (slot0, slot1)
		local slot2
		slot2 = pg.island_task[slot1]

		return slot0 + ((not slot2_1 or slot2.count_offset == 1) and slot2.type == slot1_1 and 1 or 0)
	end)
end

slot0_0.GetFinishedDailyCntInWeek = function(slot0)
	return slot0.finishedDailyCntInWeek
end

slot0_0.IsPassId = function(slot0, slot1)
	return table.contains(slot0.mutexIds, slot1)
end

slot0_0.GetTasks = function(slot0)
	return slot0.tasks
end

slot0_0.GetShowTasks = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.tasks) do
		if slot0:IsShowInTaskUI(slot6) then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.IsShowInTaskUI = function(slot0_1, slot1)
	local slot2, slot3, slot4
	if not slot1 then
		return false
	end

	slot2 = slot1:getConfig("type")

	if slot2 == IslandTaskType.SEASON then
		return false
	end

	slot3 = slot1:getConfig("link_task")
	slot4 = underscore.all(slot3, function (slot0)
		return slot0_1:IsFinishTask(slot0)
	end)

	if slot2 == IslandTaskType.HIDE then
		if #slot3 > 0 and slot4 then
			return true
		end
	elseif slot4 then
		return true
	end

	return false
end

slot0_0.GetTask = function(slot0, slot1)
	return slot0.tasks[slot1]
end

slot0_0.GetFutureTask = function(slot0, slot1)
	return slot0.futureTasks[slot1]
end

slot0_0.SetTraceId = function(slot0, slot1)
	slot0.traceId = slot1
end

slot0_0.GetTraceId = function(slot0)
	return slot0.traceId
end

slot0_0.GetTraceTask = function(slot0)
	if slot0.traceId == 0 then
		return nil
	end

	return slot0.tasks[slot0.traceId]
end

slot0_0.SetMainTraceId = function(slot0, slot1)
	slot0.mainTraceId = slot1
end

slot0_0.GetMainTraceId = function(slot0)
	return slot0.mainTraceId
end

slot0_0.GetMainTraceTask = function(slot0)
	if slot0.mainTraceId == 0 then
		return nil
	end

	return slot0.tasks[slot0.mainTraceId]
end

slot0_0.GetPriorityTraceTaskId = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.tasks) do
		if not table.contains(IslandTaskType.EXCLUED_TRACK_TYPES, slot6:GetType()) and slot0:IsShowInTaskUI(slot6) then
			table.insert(slot1, slot6)
		end
	end

	table.sort(slot1, CompareFuncs({
		function (slot0)
			return -slot0:GetAcceptTime()
		end,
		function (slot0)
			return IslandTaskType.GetTrackPriority(slot0:GetType())
		end,
		function (slot0)
			return slot0.id
		end
	}))

	return slot1[1] and slot1[1].id or 0
end

slot0_0.GetPriorityMainTraceTaskId = function(slot0)
	for slot4, slot5 in pairs(slot0.tasks) do
		if slot5:GetType() == IslandTaskType.MAIN then
			return slot5.id
		end
	end

	return 0
end

slot0_0.AddTask = function(slot0, slot1)
	slot0.tasks[slot1.id] = slot1

	if slot0.randomTaskTimes[slot1.id] then
		slot0.tasks[slot1.id]:SetEndTime(slot0.randomTaskTimes[slot1.id])
	end

	slot0.futureTasks[slot1.id] = nil

	table.insert(slot0.mutexIds, slot1.id)

	for slot5, slot6 in pairs(slot0.futureTasks) do
		if slot0:CheckMutex(slot6.id) then
			slot0:RemoveFutureTask(slot6.id)
		end
	end

	slot0:DispatchEvent(slot0_0.TASK_ADDED, slot1)
end

slot0_0.UpdateTask = function(slot0, slot1)
	slot0.tasks[slot1.id] = slot1

	if slot0.randomTaskTimes[slot1.id] then
		slot0.tasks[slot1.id]:SetEndTime(slot0.randomTaskTimes[slot1.id])
	end

	slot0:DispatchEvent(slot0_0.TASK_UPDATED, slot1)

	if slot1:IsFinish() and slot1:IsSubmitImmediately() then
		pg.m02:sendNotification(GAME.ISLAND_SUBMIT_TASK, {
			taskId = slot1.id
		})
	end
end

slot0_0.GetDiffTargetIdsByTypeAndParam = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8 in pairs(slot0.tasks) do
		slot3 = table.mergeArray(slot3, slot8:GetTargetIdByTypeAndParam(slot1, slot2), true)
	end

	return slot3
end

slot0_0.GetTasksByTypeAndParam = function(slot0, slot1, slot2)
	slot3 = {}

	for slot7, slot8 in pairs(slot0.tasks) do
		if slot8:ExistTargetType(slot1, slot2) then
			table.insert(slot3, slot8)
		end
	end

	return task
end

slot0_0.ExistDailyTask = function(slot0)
	for slot4, slot5 in pairs(slot0.tasks) do
		if slot5:GetShowType() == IslandTaskType.DAILY then
			return true
		end
	end

	return false
end

slot0_0.AddFinishId = function(slot0, slot1)
	local slot2
	table.insert(slot0.finishedIds, slot1)

	slot2 = pg.island_task[slot1]

	if slot2.type == IslandTaskType.DAILY and slot2.count_offset == 1 then
		slot0.finishedDailyCntInWeek = slot0.finishedDailyCntInWeek + 1
	end

	slot0:DispatchEvent(slot0_0.TASK_FINISH, slot1)
end

slot0_0.RemoveTask = function(slot0, slot1)
	slot0.tasks[slot1] = nil

	slot0:DispatchEvent(slot0_0.TASK_REMOVED, slot0.tasks[slot1])
end

slot0_0.RemoveFutureTask = function(slot0, slot1)
	slot0.futureTasks[slot1] = nil

	slot0:DispatchEvent(slot0_0.FUTURE_TASK_REMOVED, slot0.futureTasks[slot1])
end

slot0_0.UpdatePerDay = function(slot0)
	if pg.TimeMgr.GetInstance():GetServerWeek() == 1 then
		slot0.finishedDailyCntInWeek = 0
	end

	pg.m02:sendNotification(GAME.ISLAND_GET_RANDOM_REFRESH_TASK)
end

slot0_0.UpdateRandomRefreshTask = function(slot0, slot1)
	slot2 = ipairs
	slot3 = slot1.remove_task_list or {}

	for slot5, slot6 in slot2(slot3) do
		slot0.tasks[slot6] = nil
	end

	slot2 = ipairs
	slot3 = slot1.remove_task_finish or {}

	for slot5, slot6 in slot2(slot3) do
		table.removebyvalue(slot0.finishedIds, slot6)
	end

	slot0:InitFutureTasks(slot1.task_list_random or {})

	slot2 = ipairs
	slot3 = slot1.task_list or {}

	for slot5, slot6 in slot2(slot3) do
		slot0:AddTask(IslandTask.New(slot6))
	end

	if slot1.task_list and #slot1.task_list > 0 then
		slot0:TryAutoTrackTask()
	end
end

slot0_0.UpdatePerSecond = function(slot0)
	local slot2
	for slot4, slot5 in pairs(slot0.tasks) do
		if not slot5:InTime() then
			slot0:RemoveTask(slot5.id)
		end
	end

	slot1 = {}

	for slot5, slot6 in pairs(slot0.futureTasks) do
		if not slot6:InTime() then
			slot0:RemoveFutureTask(slot6.id)
		end
	end

	slot2 = pg.TimeMgr.GetInstance():GetServerTime()

	if slot0.acceptCheckTimestampTags[slot2] then
		slot0.acceptCheckTimestampTags[slot2] = nil

		slot0:TryAcceptAutoTasks()
	end
end

slot0_0.TryAcceptAutoTasks = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot0.acceptCheckTimestampTags = {}

	for slot6, slot7 in pairs(slot0.futureTasks) do
		if slot7:IsAcceptImmediately() and slot7:IsUnlock() then
			table.insert(slot2, slot7.id)
		elseif slot7:IsUnlockWaitTime() then
			slot0.acceptCheckTimestampTags[slot7:GetUnlockTime()] = true
		end
	end

	if #slot2 > 0 then
		pg.m02:sendNotification(GAME.ISLAND_ACCEPT_TASK, {
			taskIds = slot2,
			callback = slot1
		})
	else
		existCall(slot1)
	end
end

slot0_0.TrySubmitAutoTasks = function(slot0, slot1_1)
	local slot2
	slot2 = {}

	for slot6, slot7_1 in pairs(slot0.tasks) do
		if slot7_1:IsFinish() and slot7_1:IsSubmitImmediately() then
			table.insert(slot2, function (slot0)
				pg.m02:sendNotification(GAME.ISLAND_SUBMIT_TASK, {
					taskId = slot7_1.id,
					callback = slot0
				})
			end)
		end
	end

	seriesAsync(slot2, function ()
		existCall(slot1_1)
	end)
end

slot0_0.TryAutoTrackTask = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetPriorityTraceTaskId()

	if slot1 then
		pg.m02:sendNotification(GAME.ISLAND_SET_TRACE_TASK, {
			traceId = slot1,
			type = IslandTaskTrackCard.TYPES.OTHER
		})
	end

	slot2 = slot0:GetPriorityMainTraceTaskId()

	if slot2 then
		pg.m02:sendNotification(GAME.ISLAND_SET_TRACE_TASK, {
			traceId = slot2,
			type = IslandTaskTrackCard.TYPES.MAIN
		})
	end
end

slot0_0.GetCanAcceptTasks = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.futureTasks) do
		if slot6:IsUnlock() then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.GetCanSubmitTasks = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.tasks) do
		if slot6:IsFinish() then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.GetCanAcceptTasksByMapId = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot0.futureTasks) do
		if slot7:getConfig("map_trigger_tips") == slot1 and slot7:IsUnlock() then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0_0.GetCanSubmitTasksByMapId = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot0.tasks) do
		if slot7:getConfig("map_complete_tips") == slot1 and slot7:IsFinish() then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0_0.IsServerAcceptType = function(slot0)
	return pg.island_task[slot0].trigger_type == 3
end

return slot0_0
