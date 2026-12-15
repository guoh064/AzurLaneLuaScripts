local slot0_0
slot0_0 = class("MallAwardMediator", import("view.base.ContextMediator"))
slot0_0.INPUT_GOLD = "MallAwardMediator.INPUT_GOLD"
slot0_0.GET_PT_AWARD = "MallAwardMediator.GET_PT_AWARD"
slot0_0.SUBMIT_TASK = "MallAwardMediator.SUBMIT_TASK"
slot0_0.TASK_GO = "MallAwardMediator.TASK_GO"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.INPUT_GOLD, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ACTIVITY_MALL_OP, {
			activity_id = slot1,
			cmd = ActivityMallOPCommand.CMD.INPUT_GOLD,
			arg1 = slot2
		})
	end)
	slot0_1:bind(slot0_0.GET_PT_AWARD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACT_NEW_PT, slot1)
	end)
	slot0_1:bind(slot0_0.SUBMIT_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id)
	end)
	slot0_1:bind(slot0_0.TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.ACT_NEW_PT_DONE,
		GAME.ACTIVITY_MALL_OP_DONE,
		GAME.SUBMIT_TASK_AWARD_DOWN
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.ACT_NEW_PT_DONE then
		if slot0_1:IsAwardHandledByParent() then
			slot0_1.viewComponent:UpdateView()
		else
			slot4 = slot0_1.viewComponent

			slot4:emit(BaseUI.ON_ACHIEVE, slot3.awards, function ()
				slot0_1.viewComponent:UpdateView()
			end)
		end
	elseif slot2 == GAME.ACTIVITY_MALL_OP_DONE then
		if slot3.cmd == ActivityMallOPCommand.CMD.INPUT_GOLD then
			slot0_1.viewComponent:UpdateView()
		end
	elseif slot2 == GAME.SUBMIT_TASK_AWARD_DOWN then
		if slot0_1:IsAwardHandledByParent() then
			slot0_1.viewComponent:UpdateView()
		else
			slot4 = slot0_1.viewComponent

			slot4:emit(BaseUI.ON_ACHIEVE, slot3.awards, function ()
				slot0_1.viewComponent:UpdateView()
			end)
		end
	end
end

slot0_0.IsAwardHandledByParent = function(slot0)
	return slot0.contextData and slot0.contextData.awardHandledByParent
end

slot0_0.remove = function(slot0)
end

return slot0_0
