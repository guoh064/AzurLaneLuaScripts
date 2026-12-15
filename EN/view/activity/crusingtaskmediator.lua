local slot0_0
slot0_0 = class("CrusingTaskMediator", import("view.base.ContextMediator"))
slot0_0.ON_TASK_GO = "CrusingTaskMediator.ON_TASK_GO"
slot0_0.ON_TASK_SUBMIT = "CrusingTaskMediator.ON_TASK_SUBMIT"
slot0_0.ON_TASK_QUICK_SUBMIT = "CrusingTaskMediator.ON_TASK_QUICK_SUBMIT"
slot0_0.ON_BUY_QUICK_TASK_ITEM = "CrusingTaskMediator.ON_BUY_QUICK_TASK_ITEM"
slot0_0.ON_EXIT = "CrusingTaskMediator.ON_EXIT"
slot0_0.quickTaskGoodId = 61017

slot0_0.register = function(slot0_1)
	local slot1
	slot0_1:bind(slot0_0.ON_TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id)
	end)
	slot0_1:bind(slot0_0.ON_TASK_QUICK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.QUICK_TASK, slot1.id)
	end)
	slot0_1:bind(slot0_0.ON_BUY_QUICK_TASK_ITEM, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SHOPPING, {
			id = slot0_0.quickTaskGoodId,
			count = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_EXIT, function (slot0)
		slot0_1:sendNotification(CrusingMediator.UNFROZEN_MAP_UPDATE)
	end)

	slot1 = getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	slot0_1.viewComponent:setActivity(slot1)
	updateCrusingActivityTask(slot1)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		BagProxy.ITEM_UPDATED,
		GAME.SUBMIT_TASK_DONE,
		GAME.SUBMIT_ACTIVITY_TASK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
	slot4 = slot1:getType()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3.id == slot0.viewComponent.activity.id then
			slot0.viewComponent:setActivity(slot3)

			if slot0.viewComponent.phase == #slot0.viewComponent.awardList then
				pg.TipsMgr.GetInstance():ShowTips(i18n("battlepass_complete"))
				slot0.viewComponent:closeView()
			else
				slot0.viewComponent:updatePhaseInfo()
			end
		end
	elseif slot2 == BagProxy.ITEM_UPDATED then
		if slot3.id == Item.QUICK_TASK_PASS_TICKET_ID then
			slot0.viewComponent:updateItemInfo()
		end
	elseif slot2 == GAME.SUBMIT_TASK_DONE or slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		local slot5_1
		slot5_1 = {}

		for slot9, slot10 in ipairs(slot4) do
			slot5_1[slot10] = true
		end

		if underscore.any(slot0.viewComponent.tempTaskGroup, function (slot0)
			return underscore.any(slot0, function (slot0)
				return slot5_1[slot0.id]
			end)
		end) then
			slot0.viewComponent:updateCurrentTaskGroup()
		end
	end
end

return slot0_0
