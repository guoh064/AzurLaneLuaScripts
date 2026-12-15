local slot0_0
slot0_0 = class("BackyardFeedMediator", import("...base.ContextMediator"))
slot0_0.USE_FOOD = "BackyardFeedMediator:USE_FOOD"
slot0_0.BUY_FOOD = "BackyardFeedMediator:BUY_FOOD"
slot0_0.EXTEND = "BackyardFeedMediator:EXTEND"

slot0_0.register = function(slot0_1)
	local slot1_1
	slot1_1 = getProxy(SettingsProxy)

	slot0_1:bind(slot0_0.USE_FOOD, function (slot0, slot1, slot2, slot3)
		if slot3 then
			slot1_1:setBackyardRemind()
			slot0_1.viewComponent:SetIsRemind(slot1_1:getBackyardRemind())
		end

		slot0_1:sendNotification(GAME.USE_ITEM, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.BUY_FOOD, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SHOPPING, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.EXTEND, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SHOPPING, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1.viewComponent:SetIsRemind(slot1_1:getBackyardRemind())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ADD_FOOD_DONE,
		DormProxy.DORM_UPDATEED,
		GAME.SHOPPING_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
	slot4 = slot1:getType()

	if slot2 == GAME.ADD_FOOD_DONE then
		slot0.viewComponent:OnUsageItem(slot3.id)
	elseif slot2 == DormProxy.DORM_UPDATEED and slot4 == BackYardConst.DORM_UPDATE_TYPE_USEFOOD then
		slot0.viewComponent:OnDormUpdated()
	elseif slot2 == GAME.SHOPPING_DONE then
		slot0.viewComponent:OnShopDone()
	end
end

return slot0_0
