local slot0_0
slot0_0 = class("WorldDailyTaskMediator", import("..base.ContextMediator"))
slot0_0.OnTaskGoto = "WorldDailyTaskMediator.OnTaskGoto"
slot0_0.OnAccepetTask = "WorldDailyTaskMediator.OnAccepetTask"
slot0_0.OnSubmitTask = "WorldDailyTaskMediator.OnSubmitTask"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OnTaskGoto, function (slot0, slot1)
		slot0_1.viewComponent:closeView()
		slot0_1:sendNotification(WorldMediator.OnTriggerTaskGo, {
			taskId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OnAccepetTask, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_TRIGGER_DAILY_TASK, {
			taskIds = slot1
		})
	end)
	slot0_1:bind(slot0_0.OnSubmitTask, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_SUMBMIT_TASK, {
			taskId = slot1.id
		})
	end)
	slot0_1.viewComponent:SetTaskProxy(nowWorld():GetTaskProxy())
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
