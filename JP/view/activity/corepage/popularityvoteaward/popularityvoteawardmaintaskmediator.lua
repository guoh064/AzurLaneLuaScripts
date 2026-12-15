local slot0_0
slot0_0 = class("PopularityVoteAwardMainTaskMediator", import("view.base.ContextMediator"))
slot0_0.ON_TASK_SUBMIT_ONESTEP = "PopularityVoteAwardMainTaskMediator.ON_TASK_SUBMIT_ONESTEP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT_ONESTEP, function (slot0, slot1, slot2, slot3_2)
		slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot1,
			task_ids = slot2,
			awardCallback = function ()
				if slot3_2 then
					slot3_2(true)
				end
			end
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		TaskProxy.TASK_ADDED,
		TaskProxy.TASK_UPDATED,
		TaskProxy.TASK_REMOVED,
		TaskProxy.TASK_DELETE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		slot4 = slot0.viewComponent.ptAct

		if slot4 and slot4.id == slot3.id then
			slot0.viewComponent.ptAct = slot3

			slot0.viewComponent.ptData:Update(slot3)
			slot0.viewComponent:UpdatePtList()
		end
	elseif slot2 == TaskProxy.TASK_ADDED or slot2 == TaskProxy.TASK_UPDATED or slot2 == TaskProxy.TASK_REMOVED or slot2 == TaskProxy.TASK_DELETE then
		slot4 = slot0.viewComponent.taskAct

		if slot4 and table.contains(slot4:getConfig("config_data"), slot3.id) then
			slot0.viewComponent:UpdateTaskList()
		end
	end
end

return slot0_0
