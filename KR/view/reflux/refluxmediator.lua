local slot0_0
slot0_0 = class("RefluxMediator", import("..base.ContextMediator"))
slot0_0.OnTaskSubmit = "RefluxMediator.OnTaskSubmit"
slot0_0.OnTaskGo = "RefluxMediator.OnTaskGo"
slot0_0.OPEN_CHARGE_ITEM_PANEL = "RefluxMediator:OPEN_CHARGE_ITEM_PANEL"
slot0_0.OPEN_CHARGE_ITEM_BOX = "RefluxMediator:OPEN_CHARGE_ITEM_BOX"
slot0_0.OPEN_CHARGE_BIRTHDAY = "RefluxMediator:OPEN_CHARGE_BIRTHDAY"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OnTaskSubmit, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1)
	end)
	slot0_1:bind(slot0_0.OnTaskGo, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_CHARGE_ITEM_PANEL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ChargeItemPanelMediator,
			viewComponent = ChargeItemPanelLayer,
			data = {
				panelConfig = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_CHARGE_ITEM_BOX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ChargeItemBoxMediator,
			viewComponent = ChargeItemBoxLayer,
			data = {
				panelConfig = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_CHARGE_BIRTHDAY, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ChargeBirthdayMediator,
			viewComponent = ChargeBirthdayLayer,
			data = {}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.REFLUX_SIGN_DONE,
		GAME.SUBMIT_TASK_DONE,
		GAME.REFLUX_GET_PT_AWARD_DONE,
		TaskProxy.TASK_UPDATED,
		TaskProxy.TASK_REMOVED,
		TaskProxy.TASK_DELETE,
		GAME.SHOPPING_DONE,
		GAME.CHARGE_CONFIRM_FAILED,
		GAME.CHARGED_LIST_UPDATED,
		GAME.ZERO_HOUR_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.REFLUX_SIGN_DONE then
		if slot0_1:isCanUpdateView(slot0_1.viewComponent.signView) then
			slot4 = slot0_1.viewComponent.signView

			slot4:updateUI()

			slot4 = slot0_1.viewComponent

			slot4:emit(BaseUI.ON_ACHIEVE, slot3.awards, function ()
				slot0_1.viewComponent:TriggerToggle(RefluxScene.Summary)
			end)
		end

		slot0_1.viewComponent:updateRedPotList()
	elseif slot2 == GAME.SUBMIT_TASK_DONE then
		if slot0_1:isCanUpdateView(slot0_1.viewComponent.taskView) and #slot3 > 0 then
			table.insert(slot3, slot0_1.viewComponent.taskView:calcLastSubmitTaskPT())
			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3)
		end

		if slot0_1:isCanUpdateView(slot0_1.viewComponent.ptView) then
			slot0_1.viewComponent.ptView:updateUI()
		end

		slot0_1.viewComponent:updateRedPotList()
	elseif slot2 == TaskProxy.TASK_UPDATED or slot2 == TaskProxy.TASK_REMOVED or slot2 == TaskProxy.TASK_DELETE then
		if slot0_1:isCanUpdateView(slot0_1.viewComponent.taskView) then
			slot0_1.viewComponent.taskView:updateUI()
		end

		slot0_1.viewComponent:updateRedPotList()
	elseif slot2 == GAME.REFLUX_GET_PT_AWARD_DONE then
		if slot0_1:isCanUpdateView(slot0_1.viewComponent.ptView) then
			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
			slot0_1.viewComponent.ptView:updateAfterServer()
		end

		slot0_1.viewComponent:updateRedPotList()
	elseif slot2 == GAME.SHOPPING_DONE then
		if slot0_1:isCanUpdateView(slot0_1.viewComponent.shopView) then
			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
			slot0_1.viewComponent.shopView:updateUI()
		end
	elseif slot2 == GAME.CHARGE_CONFIRM_FAILED then
		-- Nothing
	elseif slot2 == GAME.CHARGED_LIST_UPDATED then
		if slot0_1:isCanUpdateView(slot0_1.viewComponent.shopView) then
			slot0_1.viewComponent.shopView:updateUI()
		end
	elseif slot2 == GAME.ZERO_HOUR_OP_DONE then
		slot0_1.viewComponent:closeView()
	end
end

slot0_0.isCanUpdateView = function(slot0, slot1)
	if slot1 and slot1:GetLoaded() then
		return true
	else
		return false
	end
end

return slot0_0
