local slot0_0
slot0_0 = class("TrainingCampMediator", import("..base.ContextMediator"))
slot0_0.ON_GET = "TrainingCampMediator:ON_GET"
slot0_0.ON_GO = "TrainingCampMediator:ON_GO"
slot0_0.ON_TRIGGER = "TrainingCampMediator:ON_TRIGGER"
slot0_0.ON_SELECTABLE_GET = "TrainingCampMediator:ON_SELECTABLE_GET"
slot0_0.ON_UPDATE = "TrainingCampMediator:ON_UPDATE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_UPDATE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.UPDATE_TASK_PROGRESS, {
			taskId = slot1.id
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECTABLE_GET, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, {
			taskId = slot1.id,
			index = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_GET, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id)
	end)
	slot0_1:bind(slot0_0.ON_GO, function (slot0, slot1)
		local slot2
		slot2 = slot1:getConfig("scene")

		if slot2 and #slot2 > 0 then
			if slot2[1] == "LEVEL" and slot2[2] and slot2[2].chapterid then
				slot0_1:goToLevel(slot2[2].chapterid)
			elseif SCENE[slot2[1]] then
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE[slot2[1]], slot2[2])
			end
		else
			slot0_1:sendNotification(GAME.TASK_GO, {
				taskVO = slot1
			})
		end
	end)
	slot0_1:bind(slot0_0.ON_TRIGGER, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		TaskProxy.TASK_UPDATED,
		TaskProxy.TASK_REMOVED,
		TaskProxy.TASK_DELETE,
		GAME.SUBMIT_TASK_DONE,
		ActivityProxy.ACTIVITY_OPERATION_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == TaskProxy.TASK_UPDATED or slot2 == TaskProxy.TASK_REMOVED or slot2 == TaskProxy.TASK_DELETE then
		slot0.viewComponent:switchPageByMediator()
		slot0.viewComponent:updateSwitchBtnsTag()
	elseif slot2 == GAME.SUBMIT_TASK_DONE then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3)
		slot0.viewComponent:switchPageByMediator()
		slot0.viewComponent:updateSwitchBtnsTag()
	elseif slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		slot0.viewComponent:tryShowTecFixTip(slot3)
		slot0.viewComponent:switchPageByMediator()
		slot0.viewComponent:updateSwitchBtnsTag()
	end
end

return slot0_0
