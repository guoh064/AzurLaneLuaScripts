local slot0_0, slot1_0
slot0_0 = import("..facade.Facade")
slot1_0 = class("Notifier")

slot1_0.Ctor = function(slot0)
end

slot1_0.sendNotification = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0:getFacade()

	if slot4 ~= nil then
		slot4:sendNotification(slot1, slot2, slot3)
	end
end

slot1_0.initializeNotifier = function(slot0, slot1)
	slot0.multitonKey = slot1
	slot0.facade = slot0:getFacade()
end

slot1_0.getFacade = function(slot0)
	if slot0.multitonKey == nil then
		error(slot1_0.MULTITON_MSG)
	end

	return slot0_0.getInstance(slot0.multitonKey)
end

slot1_0.MULTITON_MSG = "multitonKey for this Notifier not yet initialized!"

return slot1_0
