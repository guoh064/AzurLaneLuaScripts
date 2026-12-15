local slot0_0
slot0_0 = class("Dorm3dBaseMediator", import("view.base.ContextMediator"))

slot0_0.GetDefaultSystemClasses = function()
	return DormConst.GetDefaultSystemClasses()
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot0_0.super.handleNotification(slot0, slot1)

	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot0.viewComponent.systemManager then
		slot0.viewComponent.systemManager:BroadcastNotification(slot2, slot3)
	end
end

slot0_0.listNotificationInterests = function(slot0)
	local slot1
	slot1 = underscore.keys(slot0.handleDic or {})

	for slot6, slot7 in ipairs(slot0.GetDefaultSystemClasses()) do
		if slot7.GetInterests then
			slot1 = table.mergeArray(slot1, slot7.GetInterests(), true)
		end
	end

	if slot0.viewComponent and slot0.viewComponent.systemManager then
		slot1 = table.mergeArray(slot1, slot0.viewComponent.systemManager:GetAllInterests(), true)
	end

	return slot1
end

return slot0_0
