local slot0_0
slot0_0 = class("IslandTaskMediator", import("..base.ContextMediator"))
slot0_0.SUBMIT_TASK_ALL = "activity submit task all"
slot0_0.SUBMIT_TASK = "activity submit task "
slot0_0.TASK_GO = "activity task go "
slot0_0.SHOW_DETAIL = "activity task show detail"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SUBMIT_TASK_ALL, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot1.activityId,
			task_ids = slot1.ids
		})
	end)
	slot0_1:bind(slot0_0.SUBMIT_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot1.activityId,
			task_ids = {
				slot1.id
			}
		})
	end)
	slot0_1:bind(slot0_0.TASK_GO, function (slot0, slot1)
		slot0_1.viewComponent:closeView()
		slot0_1:sendNotification(GAME.ISLAND_TASK_GO, {
			taskVO = slot1.taskVO
		})
	end)
	slot0_1:bind(slot0_0.SHOW_DETAIL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = AtelierMaterialDetailMediator,
			viewComponent = AtelierMaterialDetailLayer,
			data = {
				material = slot1
			}
		}))
	end)
end

slot0_0.onUIAvalible = function(slot0)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_ACTIVITY_TASK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot3
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		if #slot3.awards > 0 then
			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
		end

		if slot3.callback then
			-- Nothing
		end

		slot0.viewComponent:updateTask(true)
	end
end

return slot0_0
