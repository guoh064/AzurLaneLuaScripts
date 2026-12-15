local slot0_0
slot0_0 = class("WorldInformationMediator", import("..base.ContextMediator"))
slot0_0.OnTriggerTask = "WorldInformationMediator.OnTriggerTask"
slot0_0.OnSubmitTask = "WorldInformationMediator.OnSubmitTask"
slot0_0.OnTaskGoto = "WorldInformationMediator.OnTaskGoto"
slot0_0.OnOpenDailyTaskPanel = "WorldInformationMediator.OnOpenDailyTaskPanel"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OnTaskGoto, function (slot0, slot1)
		slot0_1:sendNotification(WorldMediator.OnTriggerTaskGo, {
			taskId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OnTriggerTask, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_TRIGGER_TASK, {
			taskId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OnSubmitTask, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_SUMBMIT_TASK, {
			taskId = slot1.id
		})
	end)
	slot0_1:bind(slot0_0.OnOpenDailyTaskPanel, function (slot0)
		nowWorld():GetTaskProxy():checkDailyTask(function ()
			slot0_1:addSubLayers(Context.New({
				mediator = WorldDailyTaskMediator,
				viewComponent = WorldDailyTaskLayer
			}))
		end)
	end)
	slot0_1.viewComponent:setWorldTaskProxy(nowWorld():GetTaskProxy())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		WorldCollectionMediator.ON_MAP
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == WorldCollectionMediator.ON_MAP then
		slot0.viewComponent:closeView()
	end
end

return slot0_0
