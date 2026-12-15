local slot0_0
slot0_0 = class("MedalCollectionTemplateMediator", import("view.base.ContextMediator"))
slot0_0.MEMORYBOOK_UNLOCK = "MEMORYBOOK_UNLOCK"
slot0_0.MEMORYBOOK_GO = "MEMORYBOOK_GO"

slot0_0.register = function(slot0)
	slot0:BindEvent()
	slot0.viewComponent:UpdateActivity(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA))
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.MEMORYBOOK_UNLOCK, function (slot0, ...)
		slot0_1:sendNotification(GAME.MEMORYBOOK_UNLOCK, ...)
	end)
	slot0_1:bind(slot0_0.MEMORYBOOK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_ADDED,
		ActivityProxy.ACTIVITY_UPDATED,
		ActivityProxy.ACTIVITY_OPERATION_DONE,
		GAME.MEMORYBOOK_UNLOCK_DONE,
		ActivityProxy.ACTIVITY_SHOW_AWARDS
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_ADDED or slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_PUZZLA then
			slot0.viewComponent:UpdateActivity(slot3)
		end
	elseif slot2 == GAME.MEMORYBOOK_UNLOCK_DONE then
		slot0.viewComponent:UpdateActivity(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA))
		slot0.viewComponent:UpdateAfterSubmit(slot3)
	elseif slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		slot4 = getProxy(ActivityProxy):getActivityById(slot3)

		if slot4:getConfig("type") == ActivityConst.ACTIVITY_TYPE_PUZZLA then
			slot0.viewComponent:UpdateActivity(slot4)
			slot0.viewComponent:UpdateAfterFinalMedal()
		end
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		if getProxy(ContextProxy):getContextByMediator(ActivityMediator) then
			return
		end

		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	end
end

return slot0_0
