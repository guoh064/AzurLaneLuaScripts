local slot0_0
slot0_0 = class("Dorm3dShopDetailMediator", import("view.base.ContextMediator"))
slot0_0.SHOPPING = "Dorm3dShopDetailMediator.SHOPPING"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SHOPPING, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SHOPPING, {
			id = slot1.shopId,
			count = slot1.count,
			silentTip = slot1.silentTip
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SHOPPING_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.SHOPPING_DONE then
		slot0.viewComponent:closeView()
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
