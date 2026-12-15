local slot0_0
slot0_0 = class("ClueBookMediator", import("view.base.ContextMediator"))
slot0_0.ON_TASK_SUBMIT_ONESTEP = "ClueBookMediator.ON_TASK_SUBMIT_ONESTEP"
slot0_0.OPEN_SINGLE_CLUE_GROUP = "ClueBookMediator.OPEN_SINGLE_CLUE_GROUP"
slot0_0.OPEN_CLUE_JUMP = "ClueBookMediator.OPEN_CLUE_JUMP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT_ONESTEP, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot1,
			task_ids = slot2,
			callback = slot3
		})
	end)
	slot0_1:bind(slot0_0.OPEN_SINGLE_CLUE_GROUP, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = ClueGroupSingleView,
			mediator = ClueGroupSingleMediator,
			data = {
				clueGroupId = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_CLUE_JUMP, function (slot0, slot1)
		slot0_1:sendNotification(ClueMapMediator.OPEN_CLUE_JUMP, {
			jumpID = slot1
		})
	end)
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

		slot0.viewComponent:UpdateView()
	end
end

return slot0_0
