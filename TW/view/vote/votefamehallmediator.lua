local slot0_0
slot0_0 = class("VoteFameHallMediator", import("..base.ContextMediator"))
slot0_0.ON_SUBMIT_TASK = "VoteFameHallMediator:ON_SUBMIT_TASK"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_SUBMIT_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1)
	end)
	slot0_1.viewComponent:SetPastVoteData(getProxy(VoteProxy):GetPastVoteData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_TASK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.SUBMIT_TASK_DONE then
		slot0.viewComponent:UpdateTips(slot0.viewComponent.year)
		slot0.viewComponent:UpdateBtnsTip()
	end
end

return slot0_0
