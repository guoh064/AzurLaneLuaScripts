local slot0_0
slot0_0 = class("SixthAnniversaryIslandShopWindowMediator", import("..base.ContextMediator"))
slot0_0.SHOPPING_CONFIRM = "SixthAnniversaryIslandShopWindowMediator.SHOPPING_CONFIRM"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SHOPPING_CONFIRM, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ISLAND_SHOPPING, {
			shop = slot0_1.contextData.shop,
			arg1 = slot0_1.contextData.goods.id,
			arg2 = slot1
		})
	end)
	slot0_1.viewComponent:setGoods(slot0_1.contextData.goods)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ISLAND_SHOPPING_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.ISLAND_SHOPPING_DONE then
		slot0.viewComponent:closeView()
	end
end

return slot0_0
