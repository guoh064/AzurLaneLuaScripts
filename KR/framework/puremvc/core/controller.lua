local slot0_0, slot1_0, slot2_0
slot0_0 = import(".View")
slot1_0 = import("..patterns.observer.Observer")
slot2_0 = class("Controller")

slot2_0.Ctor = function(slot0, slot1)
	if slot2_0.instanceMap[slot1] ~= nil then
		error(slot2_0.MULTITON_MSG)
	end

	slot0.multitonKey = slot1
	slot2_0.instanceMap[slot0.multitonKey] = slot0
	slot0.commandMap = {}

	slot0:initializeController()
end

slot2_0.initializeController = function(slot0)
	slot0.view = slot0_0.getInstance(slot0.multitonKey)
end

slot2_0.getInstance = function(slot0)
	if slot0 == nil then
		return nil
	end

	if slot2_0.instanceMap[slot0] == nil then
		return slot2_0.New(slot0)
	else
		return slot2_0.instanceMap[slot0]
	end
end

slot2_0.executeCommand = function(slot0, slot1)
	local slot2
	slot2 = slot0.commandMap[slot1:getName()]

	if slot2 == nil then
		return
	end

	slot3 = slot2.New()

	slot3:initializeNotifier(slot0.multitonKey)
	slot3:execute(slot1)
end

slot2_0.registerCommand = function(slot0, slot1, slot2)
	if slot0.commandMap[slot1] == nil then
		slot0.view:registerObserver(slot1, slot1_0.New(slot0.executeCommand, slot0))
	end

	slot0.commandMap[slot1] = slot2
end

slot2_0.hasCommand = function(slot0, slot1)
	return slot0.commandMap[slot1] ~= nil
end

slot2_0.removeCommand = function(slot0, slot1)
	if slot0:hasCommand(slot1) then
		slot0.view:removeObserver(slot1, slot0)

		slot0.commandMap[slot1] = nil
	end
end

slot2_0.removeController = function(slot0)
	slot2_0.instanceMap[slot0] = nil
end

slot2_0.instanceMap = {}
slot2_0.MULTITON_MSG = "controller key for this Multiton key already constructed"

return slot2_0
