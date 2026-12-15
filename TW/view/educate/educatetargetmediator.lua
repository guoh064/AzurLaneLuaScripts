local slot0_0
slot0_0 = class("EducateTargetMediator", import(".base.EducateContextMediator"))
slot0_0.ON_TASK_SUBMIT = "EducateTargetMediator:ON_TASK_SUBMIT"
slot0_0.ON_GET_TARGET_AWARD = "EducateTargetMediator:ON_GET_TARGET_AWARD"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_SUBMIT_TASK, {
			id = slot1.id,
			system = slot1:GetSystemType()
		})
	end)
	slot0_1:bind(slot0_0.ON_GET_TARGET_AWARD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_GET_TARGET_AWARD)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.EDUCATE_SUBMIT_TASK_DONE,
		GAME.EDUCATE_GET_TARGET_AWARD_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.EDUCATE_SUBMIT_TASK_DONE or slot2 == GAME.EDUCATE_GET_TARGET_AWARD_DONE then
		slot0.viewComponent:emit(EducateBaseUI.EDUCATE_ON_AWARD, {
			items = slot3.awards
		})
		slot0.viewComponent:updateView()
	end
end

return slot0_0
