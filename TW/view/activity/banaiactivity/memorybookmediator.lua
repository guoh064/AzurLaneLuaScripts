local slot0_0
slot0_0 = class("MemoryBookMediator", import("...base.ContextMediator"))
slot0_0.ON_UNLOCK = "MemoryBookMediator:ON_UNLOCK"
slot0_0.EVENT_OPERATION = "MemoryBookMediator:EVENT_OPERATION"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_UNLOCK, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.MEMORYBOOK_UNLOCK, {
			id = slot1,
			actId = slot2
		})
	end)
	slot0_1:bind(slot0_0.EVENT_OPERATION, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, slot1)
	end)
	slot0_1.viewComponent:setActivity(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA))
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.MEMORYBOOK_UNLOCK_DONE,
		ActivityProxy.ACTIVITY_UPDATED,
		ActivityProxy.ACTIVITY_SHOW_AWARDS
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.MEMORYBOOK_UNLOCK_DONE then
		slot0.viewComponent:updateMemorys()
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		slot4 = slot3

		if slot4.id == slot0.viewComponent.activity.id then
			slot0.viewComponent:setActivity(slot4)
			slot0.viewComponent:updateProgress()
		end
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		if getProxy(ContextProxy):getCurrentContext().mediator == ActivityMediator then
			return
		end

		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	end
end

return slot0_0
