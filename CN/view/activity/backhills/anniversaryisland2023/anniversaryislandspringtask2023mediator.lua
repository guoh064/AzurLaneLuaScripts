local slot0_0
slot0_0 = class("AnniversaryIslandSpringTask2023Mediator", import("view.base.ContextMediator"))
slot0_0.SUBMIT_TASK = "activity submit task "
slot0_0.TASK_GO = "activity task go "
slot0_0.SHOW_DETAIL = "activity task show detail"
slot0_0.SHOW_SUBMIT_WINDOW = "AnniversaryIslandSpringTask2023Mediator:SHOW_SUBMIT_WINDOW"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SUBMIT_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot1.actId,
			task_ids = {
				slot1.id
			}
		})
	end)
	slot0_1:bind(slot0_0.TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1.taskVO
		})
	end)
	slot0_1:bind(slot0_0.SHOW_DETAIL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = WorkBenchItemDetailMediator,
			viewComponent = WorkBenchItemDetailLayer,
			data = {
				material = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.SHOW_SUBMIT_WINDOW, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = AnniversaryIslandSpringTaskSubmitWindowMediator,
			viewComponent = AnniversaryIslandSpringTaskSubmitWindow,
			data = {
				task = slot1
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		AnniversaryIslandSpringTask2023Mediator.SUBMIT_TASK,
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		ActivityProxy.ACTIVITY_UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == AnniversaryIslandSpringTask2023Mediator.SUBMIT_TASK then
		slot0_1.viewComponent:emit(AnniversaryIslandSpringTask2023Mediator.SUBMIT_TASK, slot3_1)
	elseif slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, function ()
			local slot0, slot3_2
			existCall(slot3_1.callback)

			slot0 = getProxy(ActivityProxy)
			slot0 = slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING_2)
			slot3_2 = getProxy(ActivityTaskProxy)
			slot3_2 = slot3_2:getTaskVOsByActId(slot0:GetConfigID())

			if _.all(slot0:GetUnlockTaskIds(), function (slot0_3)
				local slot1, slot2
				slot2 = slot3_2
				slot1 = _.detect(slot2, function (slot0)
					return slot0:GetConfigID() == slot0_3
				end)

				return slot1 and slot1:isOver()
			end) then
				slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.ANNIVERSARY_ISLAND_SPRING)
			end
		end)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		slot0_1.viewComponent:BuildTaskVOs()
		slot0_1.viewComponent:UpdateView()
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
