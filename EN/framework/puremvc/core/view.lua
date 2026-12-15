local slot0_0, slot1_0
slot0_0 = import("..patterns.observer.Observer")
slot1_0 = class("View")

slot1_0.Ctor = function(slot0, slot1)
	if slot1_0.instanceMap[slot1] ~= nil then
		error(slot1_0.MULTITON_MSG)
	end

	slot0.multitonKey = slot1
	slot1_0.instanceMap[slot0.multitonKey] = slot0
	slot0.mediatorMap = {}
	slot0.observerMap = {}

	slot0:initializeView()
end

slot1_0.initializeView = function(slot0)
end

slot1_0.getInstance = function(slot0)
	if slot0 == nil then
		return nil
	end

	if slot1_0.instanceMap[slot0] == nil then
		return slot1_0.New(slot0)
	else
		return slot1_0.instanceMap[slot0]
	end
end

slot1_0.registerObserver = function(slot0, slot1, slot2)
	if slot0.observerMap[slot1] ~= nil then
		table.insert(slot0.observerMap[slot1], slot2)
	else
		if slot1 == nil then
			print(debug.traceback())
		end

		slot0.observerMap[slot1] = {
			slot2
		}
	end
end

slot1_0.notifyObservers = function(slot0, slot1)
	local slot2
	slot2 = slot0.observerMap[slot1:getName()]

	if slot2 ~= nil then
		for slot7, slot8 in pairs(table.shallowCopy(slot2)) do
			if table.contains(slot2, slot8) then
				slot8:notifyObserver(slot1)
			end
		end

		slot3 = nil
	end
end

slot1_0.removeObserver = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.observerMap[slot1]

	for slot7, slot8 in pairs(slot3) do
		if slot8:compareNotifyContext(slot2) then
			table.remove(slot3, slot7)

			break
		end
	end

	if #slot3 == 0 then
		slot0.observerMap[slot1] = nil
	end
end

slot1_0.registerMediator = function(slot0, slot1)
	local slot2, slot3
	if slot0.mediatorMap[slot1:getMediatorName()] ~= nil then
		return
	end

	slot1:initializeNotifier(slot0.multitonKey)

	slot0.mediatorMap[slot1:getMediatorName()] = slot1
	slot2 = slot1:listNotificationInterests()

	if #slot2 > 0 then
		slot3 = slot0_0.New(slot1.handleNotification, slot1)

		for slot7, slot8 in pairs(slot2) do
			slot0:registerObserver(slot8, slot3)
		end
	end

	slot1:onRegister()
end

slot1_0.retrieveMediator = function(slot0, slot1)
	return slot0.mediatorMap[slot1]
end

slot1_0.removeMediator = function(slot0, slot1)
	local slot2
	slot2 = slot0.mediatorMap[slot1]

	if slot2 ~= nil then
		for slot7, slot8 in pairs(slot2:listNotificationInterests()) do
			slot0:removeObserver(slot8, slot2)
		end

		slot0.mediatorMap[slot1] = nil

		slot2:onRemove()
	end

	return slot2
end

slot1_0.hasMediator = function(slot0, slot1)
	return slot0.mediatorMap[slot1] ~= nil
end

slot1_0.removeView = function(slot0)
	slot1_0.instanceMap[slot0] = nil
end

slot1_0.instanceMap = {}
slot1_0.MULTITON_MSG = "View instance for this Multiton key already constructed!"

return slot1_0
