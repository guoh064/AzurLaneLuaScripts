local slot0_0
slot0_0 = class("AnniversaryMediator", import("..base.ContextMediator"))
slot0_0.ON_SUBMIT_TASK = "AnniversaryMediator:ON_SUBMIT_TASK"
slot0_0.TO_TASK = "AnniversaryMediator:TO_TASK"

slot0_0.register = function(slot0_1)
	local slot2
	slot0_1:bind(slot0_0.TO_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SUBMIT_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1)
	end)

	slot2 = getProxy(ActivityProxy):getActivityById(pg.activity_const.ANNIVERSARY_TASK_LIST_ID.act_id)

	slot0_1.viewComponent:setActivity(slot2)
	slot0_1:acceptTask(slot2)
	slot0_1.viewComponent:setTaskList(slot0_1:getTaskByIds())
end

slot0_0.acceptTask = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot2_1
	slot2_1 = getProxy(TaskProxy)
	slot3 = slot1:getConfig("config_data")
	slot4 = pg.TimeMgr.GetInstance()
	slot5 = math.clamp(slot4:DiffDay(slot1.data1, slot4:GetServerTime()) + 1, 1, #slot3)
	slot6 = slot1.data3

	if slot6 == 0 or slot6 < slot5 and _.all(_.flatten({
		slot3[slot6]
	}), function (slot0)
		return slot2_1:getFinishTaskById(slot0) ~= nil
	end) then
		slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = slot1.id
		})
	end
end

slot0_0.getTaskByIds = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = getProxy(TaskProxy)

	for slot7, slot8 in pairs(slot2:getData()) do
		slot1[slot8.id] = slot8
	end

	for slot8, slot9 in pairs(slot2.finishData) do
		slot1[slot9.id] = slot9
	end

	return slot1
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		TaskProxy.TASK_ADDED,
		TaskProxy.TASK_UPDATED,
		TaskProxy.TASK_REMOVED,
		TaskProxy.TASK_DELETE,
		GAME.SUBMIT_TASK_DONE,
		ActivityProxy.ACTIVITY_UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot5
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == TaskProxy.TASK_ADDED or slot2 == TaskProxy.TASK_UPDATED or slot2 == TaskProxy.TASK_REMOVED or slot2 == TaskProxy.TASK_DELETE then
		slot0.viewComponent:setTaskList(slot0:getTaskByIds())
	elseif slot2 == GAME.SUBMIT_TASK_DONE then
		slot5 = getProxy(ActivityProxy):getActivityById(ActivityConst.ANNIVERSARY_TASK_LIST_ID)

		if slot0.viewComponent.dateIndex and slot0.viewComponent.dateIndex == slot5.data3 then
			slot0.viewComponent:updateTaskGroupDesc(slot5.data3)
		end

		slot0.viewComponent:updateBottomTaskGroup(slot5.data3)
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3)
		slot0:acceptTask(slot5)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED and slot3.id == ActivityConst.ANNIVERSARY_TASK_LIST_ID then
		slot0.viewComponent:setActivity(slot3)
		slot0.viewComponent:updateTaskGroups()
		slot0.viewComponent:moveToTaskGroup(slot0.viewComponent.date, nil, true)
	end
end

return slot0_0
