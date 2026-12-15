local slot0_0
slot0_0 = class("WorldSwitchPlanningMediator", import("view.base.ContextMediator"))
slot0_0.OnConfirm = "WorldSwitchPlanningMediator.OnConfirm"
slot0_0.OnMove = "WorldSwitchPlanningMediator.OnMove"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OnConfirm, function (slot0)
		slot0_1:sendNotification(WorldMediator.OnStartAutoSwitch)
	end)
	slot0_1:bind(slot0_0.OnMove, function (slot0, slot1)
		slot0_1:sendNotification(WorldMediator.OnMoveAndOpenLayer, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
