local slot0_0
slot0_0 = class("NewRecommendationShopMediator", import("...base.ContextMediator"))
slot0_0.GO_SHOP = "NewRecommendationShopMediator.GO_SHOP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_SHOP, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.CHANGE_SCENE, slot1, slot2)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		NewShopMainScene.CLOSE_ALL_LAYER,
		PlayerProxy.UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == NewShopMainScene.CLOSE_ALL_LAYER then
		slot0.viewComponent:closeView()
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:ShowResUI()
	end
end

return slot0_0
