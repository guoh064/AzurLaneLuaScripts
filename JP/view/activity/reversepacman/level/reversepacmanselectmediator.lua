local slot0_0
slot0_0 = class("ReversePacmanSelectMediator", import("view.base.ContextMediator"))
slot0_0.GO_SCENE = "ReversePacmanSelectMediator.GO_SCENE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, slot2)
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
