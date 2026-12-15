slot0 = class("BackYardSettlementMediator", import("...base.ContextMediator"))

slot0.register = function(slot0)
	local slot1
	slot1 = getProxy(DormProxy)

	slot0.viewComponent:setShipVOs(slot0.contextData.oldShips, slot0.contextData.newShips)
	slot0.viewComponent:setDormVO(slot1:getRawData())
end

slot0.listNotificationInterests = function(slot0)
	return {}
end

slot0.handleNotification = function(slot0)
end

return slot0
