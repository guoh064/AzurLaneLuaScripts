local slot0_0
slot0_0 = class("Dorm3dMiniGameMediator", import("view.base.ContextMediator"))
slot0_0.GAME_OPERATION = "Dorm3dMiniGameMediator:GAME_OPERATION"
slot0_0.OPERATION = "Dorm3dMiniGameMediator:OPERATION"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GAME_OPERATION, function (slot0, slot1, slot2)
		slot0_1:sendNotification(slot0_0.OPERATION, slot1)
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
