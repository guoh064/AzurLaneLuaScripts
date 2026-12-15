local slot0_0
slot0_0 = class("SecretShipyardMediator", import("..base.ContextMediator"))
slot0_0.GO_MINI_GAME = "go minigame"
slot0_0.SUBMIT_TASK = "submit task"
slot0_0.TASK_GO = "task go"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_MINI_GAME, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_MINI_GAME, slot1)
	end)
	slot0_1:bind(slot0_0.SUBMIT_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1)
	end)
	slot0_1:bind(slot0_0.TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_TASK_DONE,
		ActivityProxy.ACTIVITY_OPERATION_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.SUBMIT_TASK_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3, function ()
			slot0_1.viewComponent:updateTaskLayers()
		end)
	elseif slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		slot0_1.viewComponent:updateTaskLayers()
	end
end

return slot0_0
