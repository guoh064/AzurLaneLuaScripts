local slot0_0
slot0_0 = class("WorldShopMediator", import("view.base.ContextMediator"))
slot0_0.BUY_ITEM = "WorldShopMediator:BUY_ITEM"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.BUY_ITEM, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SHOPPING, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getRawData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.SHOPPING_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayer(slot3)
	elseif slot2 == GAME.SHOPPING_DONE and #slot3.awards > 0 then
		slot0.viewComponent:emit(BaseUI.ON_AWARD, {
			items = slot3.awards
		})
	end
end

return slot0_0
