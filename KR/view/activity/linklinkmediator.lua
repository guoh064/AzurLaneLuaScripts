local slot0_0
slot0_0 = class("LinkLinkMediator", import("..base.ContextMediator"))
slot0_0.EVENT_OPERATION = "event operation"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.EVENT_OPERATION, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, slot1)
	end)
	slot0_1:SetActivityData()
	slot0_1:SetPlayerData()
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
	local slot2, slot3, slot5
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:SetPlayer(slot3)
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	elseif slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		slot5 = getProxy(ActivityProxy):getActivityById(slot3)

		if slot5:getConfig("type") == ActivityConst.ACTIVITY_TYPE_LINK_LINK then
			slot0.viewComponent:DisplayResult(slot5)
		end
	end
end

slot0_0.SetPlayerData = function(slot0)
	slot0.viewComponent:SetPlayer(getProxy(PlayerProxy):getRawData())
end

slot0_0.SetActivityData = function(slot0)
	slot0.viewComponent:SetActivity(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LINK_LINK))
end

return slot0_0
