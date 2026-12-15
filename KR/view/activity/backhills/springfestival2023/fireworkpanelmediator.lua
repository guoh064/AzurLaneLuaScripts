local slot0_0
slot0_0 = class("FireworkPanelMediator", import("view.base.ContextMediator"))
slot0_0.LET_OFF_FIREWORKS = "LET_OFF_FIREWORKS"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.LET_OFF_FIREWORKS, function (slot0, slot1)
		slot0_1:sendNotification(SpringFestival2023Mediator.PLAY_FIREWORKS, slot1)
		slot0_1.viewComponent:closeView()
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
