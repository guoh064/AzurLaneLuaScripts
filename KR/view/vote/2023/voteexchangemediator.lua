local slot0_0
slot0_0 = class("VoteExchangeMediator", import("view.base.ContextMediator"))
slot0_0.GO_TASK = "VoteExchangeMediator:GO_TASK"
slot0_0.SKIP_TASK = "VoteExchangeMediator:SKIP_TASK"
slot0_0.SUBMIT_TASK = "VoteExchangeMediator:SUBMIT_TASK"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_TASK, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.TASK, {
			page = TaskScene.PAGE_TYPE_ROUTINE
		})
	end)
	slot0_1:bind(slot0_0.SKIP_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.SUBMIT_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_TASK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.SUBMIT_TASK_DONE then
		slot0.viewComponent:Flush()
	end
end

return slot0_0
