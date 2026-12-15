local slot0_0
slot0_0 = class("NewEducateCollectEntranceMediator", import("view.base.ContextMediator"))
slot0_0.GO_SUBLAYER = "NewEducateCollectEntranceMediator.GO_SUBLAYER"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_SUBLAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, nil, slot2)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		EducateProxy.CLEAR_NEW_TIP
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == EducateProxy.CLEAR_NEW_TIP and slot3.index == EducateTipHelper.NEW_MEMORY then
		slot0.viewComponent:UpdateMemoryTip()
	end
end

return slot0_0
