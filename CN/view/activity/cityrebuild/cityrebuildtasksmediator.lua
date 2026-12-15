local slot0_0
slot0_0 = class("CityRebuildTasksMediator", import("view.base.ContextMediator"))
slot0_0.ON_SUBMIT_TASK = "CityRebuildTasksMediator.ON_SUBMIT_TASK"
slot0_0.ON_TASK_SUBMIT_ONESTEP = "CityRebuildTasksMediator.ON_TASK_SUBMIT_ONESTEP"
slot0_0.ON_TASK_GO = "CityRebuildTasksMediator.ON_TASK_GO"
slot0_0.STORE_ACTIVITY_AWARDS = "CityRebuildTasksMediator.STORE_ACTIVITY_AWARDS"

slot0_0.register = function(slot0)
	slot0:BindEvent()

	slot0.submitTaskIndex = 0
	slot0.tempAwards = {}
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.ON_SUBMIT_TASK, function (slot0, slot1, slot2)
		slot0_1.submitTaskIndex = slot0_1.submitTaskIndex + 1

		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1, slot2)
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT_ONESTEP, function (slot0, slot1, slot2, slot3)
		slot0_1.submitTaskIndex = slot0_1.submitTaskIndex + 1

		slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot1,
			task_ids = slot2,
			callback = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_TASK_GO, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.STORE_ACTIVITY_AWARDS, function (slot0, slot1, slot2)
		slot0_1.storeActivityAwardFlag = slot1
		slot0_1.taskCount = slot2
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_TASK_AWARD_DOWN,
		ActivityProxy.ACTIVITY_UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.SUBMIT_TASK_AWARD_DOWN then
		slot0_1.submitTaskIndex = slot0_1.submitTaskIndex - 1

		if #slot3.awards > 0 then
			for slot7, slot8 in ipairs(slot3.awards) do
				table.insert(slot0_1.tempAwards, slot8)
			end
		end

		onNextTick(function ()
			local slot0
			if slot0_1.submitTaskIndex == 0 and #slot0_1.tempAwards > 0 then
				slot0 = slot0_1.viewComponent

				slot0:emit(BaseUI.ON_ACHIEVE, slot0_1.tempAwards, function ()
					slot0_1.viewComponent:InitData()
				end)

				slot0_1.tempAwards = {}
			end
		end)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		onNextTick(function ()
			if slot0_1.submitTaskIndex == 0 and #slot0_1.tempAwards > 0 then
				slot0_1.viewComponent:InitData()
			end
		end)
	end
end

return slot0_0
