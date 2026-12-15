local slot0_0
slot0_0 = class("CultivatingPlantMediator", import("view.base.ContextMediator"))
slot0_0.GO_SCENE = "CultivatingPlantMediator::GO_SCENE"
slot0_0.ON_TASK_SUBMIT = "CultivatingPlantMediator::ON_TASK_SUBMIT"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.NEW_EDUCATE_SELECT)
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK_V2, slot1.id)
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.SUBMIT_ACTIVITY_TASK_V2_DONE] = function (slot0, slot1)
			slot0.viewComponent:RefreshSubmitTaskDone()
		end
	}
end

slot0_0.remove = function(slot0)
end

return slot0_0
