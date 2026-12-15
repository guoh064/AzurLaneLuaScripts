slot0 = class("HololiveMedalCollectionMediator", import("view.base.ContextMediator"))

slot0.register = function(slot0)
	slot0:BindEvent()
end

slot0.BindEvent = function(slot0_1)
	slot0_1:bind(ActivityMediator.ON_TASK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id)
	end)
	slot0_1:bind(ActivityMediator.ON_TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
end

slot0.listNotificationInterests = function(slot0)
	return {
		GAME.MEMORYBOOK_UNLOCK_DONE,
		ActivityProxy.ACTIVITY_SHOW_AWARDS,
		GAME.SUBMIT_TASK_DONE,
		ActivityProxy.ACTIVITY_OPERATION_DONE
	}
end

slot0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.MEMORYBOOK_UNLOCK_DONE then
		slot0_1.viewComponent:UpdateView()
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot4 = slot0_1.viewComponent

		slot4:PlayStory(function ()
			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, slot3_1.callback)
		end)
	elseif slot2 == GAME.SUBMIT_TASK_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3_1, function ()
			slot0_1.viewComponent:UpdateView()
		end)
	elseif slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		slot0_1.viewComponent:UpdateView()
	end
end

return slot0
