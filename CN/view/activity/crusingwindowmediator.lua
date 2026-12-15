local slot0_0
slot0_0 = class("CrusingWindowMediator", import("view.base.ContextMediator"))
slot0_0.GO_CRUSING = "CrusingWindowMediator.GO_CRUSING"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_CRUSING, function (slot0)
		slot0_1.contextData.onClose = nil

		slot0_1.viewComponent:closeView()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.CRUSING)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.remove = function(slot0)
	if slot0.contextData.onClose then
		slot0.contextData.onClose()
	end
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
