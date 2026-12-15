local slot0_0
slot0_0 = class("NewMeixiV4Mediator", import("view.base.ContextMediator"))
slot0_0.ON_TASK_GO = "ON_TASK_GO"
slot0_0.ON_TASK_SUBMIT = "ON_TASK_SUBMIT"
slot0_0.GO_STORY = "GO_STORY"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id)
	end)
	slot0_1:bind(slot0_0.GO_STORY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.WORLD_COLLECTION, {
			memoryGroup = slot1
		})
	end)
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		PlayerProxy.UPDATED,
		GAME.SUBMIT_TASK_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3.id == ActivityConst.NEWMEIXIV4_SKIRMISH_ID then
			slot0_1.viewComponent:onUpdateTask()
		end
	elseif slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:onUpdateRes(slot3)
	elseif slot2 == GAME.SUBMIT_TASK_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3, function ()
			slot0_1.viewComponent:onUpdateTask()
		end)
	end
end

return slot0_0
