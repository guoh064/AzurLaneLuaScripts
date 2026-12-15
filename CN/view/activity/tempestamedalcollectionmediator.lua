local slot0_0
slot0_0 = class("TempestaMedalCollectionMediator", import("..base.ContextMediator"))
slot0_0.ON_TASK_SUBMIT = "TempestaMedalCollectionMediator.ON_TASK_SUBMIT"
slot0_0.ON_TASK_GO = "TempestaMedalCollectionMediator.ON_TASK_GO"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id)
	end)
	slot0_1:bind(slot0_0.ON_TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1.viewComponent:setActivity(getProxy(ActivityProxy):getActivityById(ActivityConst.PIRATE_MEDAL_ACT_ID))
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.SUBMIT_TASK_DONE] = function (slot0_2, slot1)
			local slot3
			slot3 = slot0_2.viewComponent

			slot3:emit(BaseUI.ON_ACHIEVE, slot1:getBody(), function ()
				slot0_2.viewComponent:updateTaskLayers()
			end)
		end,
		[GAME.SUBMIT_ACTIVITY_TASK_DONE] = function (slot0_2, slot1)
			local slot3
			slot3 = slot0_2.viewComponent

			slot3:emit(BaseUI.ON_ACHIEVE, slot1:getBody().awards, function ()
				slot0_2.viewComponent:updateTaskLayers()
			end)
		end
	}
end

return slot0_0
