local slot0_0
slot0_0 = class("BackChargeMediator", import("..base.ContextMediator"))
slot0_0.CHARGE = "BackChargeMediator:CHARGE"

slot0_0.register = function(slot0_1)
	local slot4
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())

	slot4 = getProxy(ShopsProxy):getChargedList()

	if slot4 then
		slot0_1.viewComponent:setChargedList(slot4)
	end

	slot0_1:bind(slot0_0.CHARGE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.REFUND_CHHARGE, {
			shopId = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.CHARGE_SUCCESS,
		GAME.REFUND_INFO_UPDATE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		-- Nothing
	elseif slot2 == ShopsProxy.CHARGED_LIST_UPDATED then
		-- Nothing
	elseif slot2 == GAME.CHARGE_CONFIRM_FAILED then
		-- Nothing
	elseif slot2 == GAME.CHARGE_SUCCESS then
		slot0:sendNotification(GAME.GET_REFUND_INFO)
	elseif slot2 == GAME.REFUND_INFO_UPDATE then
		slot0.viewComponent:refundUpdate()
	end
end

return slot0_0
