local slot0_0
slot0_0 = class("ReversePacmanTaskMediator", import("view.base.ContextMediator"))
slot0_0.ON_TASK_GO = "ReversePacmanTaskMediator::ON_TASK_GO"
slot0_0.ON_TASK_SUBMIT = "ReversePacmanTaskMediator::ON_TASK_SUBMIT"
slot0_0.ON_ACTIVITY_TASK_SUBMIT_ONESTEP = "ReversePacmanTaskMediator::ON_ACTIVITY_TASK_SUBMIT_ONESTEP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id)
	end)
	slot0_1:bind(slot0_0.ON_ACTIVITY_TASK_SUBMIT_ONESTEP, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot1,
			task_ids = slot2
		})
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.SUBMIT_TASK_DONE] = function (slot0, slot1)
			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1:getBody().awards)
			slot0.viewComponent:RefreshUI()
			slot0:sendNotification(GAME.REVERSE_PACMAN_REFRESH_TIP)
		end,
		[GAME.SUBMIT_ACTIVITY_TASK_DONE] = function (slot0, slot1)
			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1:getBody().awards)
			slot0.viewComponent:RefreshUI()
			slot0:sendNotification(GAME.REVERSE_PACMAN_REFRESH_TIP)
		end,
		[GAME.TOTAL_TASK_UPDATED] = function (slot0, slot1)
			slot0.viewComponent:RefreshUI()
			slot0:sendNotification(GAME.REVERSE_PACMAN_REFRESH_TIP)
		end
	}
end

slot0_0.remove = function(slot0)
end

return slot0_0
