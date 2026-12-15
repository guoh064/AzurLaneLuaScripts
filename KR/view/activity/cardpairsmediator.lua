local slot0_0
slot0_0 = class("CardPairsMediator", import("..base.ContextMediator"))
slot0_0.EVENT_OPERATION = "event operation"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.EVENT_OPERATION, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, slot1)
	end)
	slot0_1:setActivityData()
	slot0_1:setPlayerData()
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		PlayerProxy.UPDATED,
		ActivityProxy.ACTIVITY_SHOW_AWARDS,
		ActivityProxy.ACTIVITY_OPERATION_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		slot0.viewComponent:setActivityData(slot3)
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayerData(slot3)
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	elseif slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		slot0.viewComponent:checkActivityEnd()
	end
end

slot0_0.setPlayerData = function(slot0)
	slot0.viewComponent:setPlayerData(getProxy(PlayerProxy):getData())
end

slot0_0.setActivityData = function(slot0)
	slot0.viewComponent:setActivityData(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CARD_PAIRS))
end

return slot0_0
