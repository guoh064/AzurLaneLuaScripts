local slot0_0
slot0_0 = class("LiquorFloorBookMediator", import("view.base.ContextMediator"))
slot0_0.ON_GET_TASK = "LiquorFloorBookMediator:ON_GET_TASK"
slot0_0.ACT_ID = ActivityConst.LiquorFloor_ACT_ID

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_GET_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_TASK_AWARD_DOWN
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot3, slot4
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.SUBMIT_TASK_AWARD_DOWN then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3.awards, function ()
			slot0_1.viewComponent:updateAwardPanel()
			slot0_1.viewComponent:updateTag()
		end)
	end
end

return slot0_0
