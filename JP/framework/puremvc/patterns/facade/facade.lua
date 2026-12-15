local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = import("...core.Controller")
slot1_0 = import("...core.Model")
slot2_0 = import("...core.View")
slot3_0 = import("..observer.Notification")
slot4_0 = class("Facade")

slot4_0.Ctor = function(slot0, slot1)
	if slot4_0.instanceMap[slot1] ~= nil then
		error(slot4_0.MULTITON_MSG)
	end

	slot0:initializeNotifier(slot1)

	slot4_0.instanceMap[slot1] = slot0

	slot0:initializeFacade()
end

slot4_0.initializeFacade = function(slot0)
	slot0:initializeModel()
	slot0:initializeController()
	slot0:initializeView()
end

slot4_0.getInstance = function(slot0)
	if slot0 == nil then
		return nil
	end

	if slot4_0.instanceMap[slot0] == nil then
		slot4_0.instanceMap[slot0] = slot4_0.New(slot0)
	end

	return slot4_0.instanceMap[slot0]
end

slot4_0.initializeController = function(slot0)
	if slot0.controller ~= nil then
		return
	end

	slot0.controller = slot0_0.getInstance(slot0.multitonKey)
end

slot4_0.initializeModel = function(slot0)
	if slot0.model ~= nil then
		return
	end

	slot0.model = slot1_0.getInstance(slot0.multitonKey)
end

slot4_0.initializeView = function(slot0)
	if slot0.view ~= nil then
		return
	end

	slot0.view = slot2_0.getInstance(slot0.multitonKey)
end

slot4_0.registerCommand = function(slot0, slot1, slot2)
	assert(slot2)
	slot0.controller:registerCommand(slot1, slot2)
end

slot4_0.removeCommand = function(slot0, slot1)
	slot0.controller:removeCommand(slot1)
end

slot4_0.hasCommand = function(slot0, slot1)
	return slot0.controller:hasCommand(slot1)
end

slot4_0.registerProxy = function(slot0, slot1)
	slot0.model:registerProxy(slot1)
end

slot4_0.retrieveProxy = function(slot0, slot1)
	return slot0.model:retrieveProxy(slot1)
end

slot4_0.removeProxy = function(slot0, slot1)
	slot2 = nil

	if slot0.model ~= nil then
		slot2 = slot0.model:removeProxy(slot1)
	end

	return slot2
end

slot4_0.hasProxy = function(slot0, slot1)
	return slot0.model:hasProxy(slot1)
end

slot4_0.registerMediator = function(slot0, slot1)
	if slot0.view ~= nil then
		slot0.view:registerMediator(slot1)
	end
end

slot4_0.retrieveMediator = function(slot0, slot1)
	return slot0.view:retrieveMediator(slot1)
end

slot4_0.removeMediator = function(slot0, slot1)
	slot2 = nil

	if slot0.view ~= nil then
		slot2 = slot0.view:removeMediator(slot1)
	end

	return slot2
end

slot4_0.hasMediator = function(slot0, slot1)
	return slot0.view:hasMediator(slot1)
end

slot4_0.sendNotification = function(slot0, slot1, slot2, slot3)
	slot0:notifyObservers(slot3_0.New(slot1, slot2, slot3))
end

slot4_0.notifyObservers = function(slot0, slot1)
	if slot0.view ~= nil then
		slot0.view:notifyObservers(slot1)
	end
end

slot4_0.initializeNotifier = function(slot0, slot1)
	slot0.multitonKey = slot1
end

slot4_0.hasCore = function(slot0)
	return slot4_0.instanceMap[slot0] ~= nil
end

slot4_0.removeCore = function(slot0)
	if slot4_0.instanceMap[slot0] == nil then
		return
	end

	slot1_0.removeModel(slot0)
	slot2_0.removeView(slot0)
	slot0_0.removeController(slot0)

	slot4_0.instanceMap[slot0] = nil
end

slot4_0.instanceMap = {}
slot4_0.MULTITON_MSG = "Facade instance for this Multiton key already constructed!"

return slot4_0
