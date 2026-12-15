local slot0_0
slot0_0 = class("BuildShipRegularExchangeMediator", import("...base.ContextMediator"))
slot0_0.EXCHAGNE_SHIP = "BuildShipRegularExchangeMediator.EXCHAGNE_SHIP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.EXCHAGNE_SHIP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.REGULAR_BUILD_POOL_EXCHANGE, {
			id = slot1
		})
	end)
	slot0_1.viewComponent:setCount(getProxy(BuildShipProxy):getRegularExchangeCount())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.REGULAR_BUILD_POOL_EXCHANGE_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.REGULAR_BUILD_POOL_EXCHANGE_DONE then
		slot0.viewComponent:flush()
	end
end

return slot0_0
