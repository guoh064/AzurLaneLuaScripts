local slot1_0
slot1_0 = class("Mediator", import("..observer.Notifier"))

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot0.mediatorName = slot1 or slot0.__cname or slot1_0.NAME
	slot0.viewComponent = slot2
end

slot1_0.NAME = "Mediator"

slot1_0.getMediatorName = function(slot0)
	return slot0.mediatorName
end

slot1_0.setViewComponent = function(slot0, slot1)
	slot0.viewComponent = slot1
end

slot1_0.getViewComponent = function(slot0)
	return slot0.viewComponent
end

slot1_0.listNotificationInterests = function(slot0)
	return {}
end

slot1_0.handleNotification = function(slot0, slot1)
end

slot1_0.onRegister = function(slot0)
end

slot1_0.onRemove = function(slot0)
end

return slot1_0
