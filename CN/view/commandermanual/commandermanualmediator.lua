local slot0_0
slot0_0 = class("CommanderManualMediator", import("..base.ContextMediator"))
slot0_0.ON_TASK_GO = "CommanderManualMediator.ON_TASK_GO"
slot0_0.ON_TASK_SUBMIT = "CommanderManualMediator.ON_TASK_SUBMIT"
slot0_0.GET_PT_AWARD = "CommanderManualMediator.GET_PT_AWARD"
slot0_0.ON_TRIGGER = "CommanderManualMediator.ON_TRIGGER"
slot0_0.ON_UPDATE = "CommanderManualMediator.ON_UPDATE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, {
			normal_submit = true,
			virtual = false,
			taskId = slot1.id
		}, slot2)
	end)
	slot0_1:bind(slot0_0.GET_PT_AWARD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.COMMANDER_MANUAL_OP, {
			operation = CommanderManualProxy.GET_PT_AWARD,
			pageId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_TRIGGER, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, slot1)
	end)
	slot0_1:bind(slot0_0.ON_UPDATE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.UPDATE_TASK_PROGRESS, {
			taskId = slot1.id
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_TASK_DONE,
		GAME.COMMANDER_MANUAL_OP_DONE,
		ActivityProxy.ACTIVITY_OPERATION_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot5, slot6
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
	slot4 = slot1:getType()

	if slot2 == GAME.SUBMIT_TASK_DONE then
		if #slot3 > 0 then
			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3)
		end

		if slot0.viewComponent.contextData.currentPageId then
			slot5 = slot4[1]
			slot6 = getProxy(CommanderManualProxy):GetPageById(slot0.viewComponent.contextData.currentPageId)

			if table.contains(slot6.taskIdList, slot5) and not slot6:IsTaskComplete(slot5) then
				slot6:AddFinishedTaskId(slot5)
				slot6:AddPt()
			end
		end

		slot0.viewComponent:RefreshAll()
	elseif slot2 == GAME.COMMANDER_MANUAL_OP_DONE then
		if slot3.operation == CommanderManualProxy.GET_TASK then
			-- Nothing
		elseif slot3.operation == CommanderManualProxy.GET_PT_AWARD then
			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
		end

		slot0.viewComponent:RefreshAll()
	elseif slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE and slot3 == slot0.viewComponent.techActivity.id then
		slot0.viewComponent:UpdateTechActivity()

		if isActive(slot0.viewComponent.techPage) then
			slot0.viewComponent:ShowTechPage()
		end
	end
end

return slot0_0
