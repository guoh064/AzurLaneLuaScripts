local slot0_0
slot0_0 = class("NewYearHotSpringShopMediator", import("view.base.ContextMediator"))
slot0_0.ON_ACT_SHOPPING = "NewYearHotSpringShopMediator:ON_ACT_SHOPPING"

slot0_0.register = function(slot0_1)
	local slot1
	slot1 = getProxy(ActivityProxy)

	slot0_1:TransActivity2ShopData(slot1:getActivityById(ActivityConst.HOTSPRING_SHOP))
	slot0_1:bind(slot0_0.ON_ACT_SHOPPING, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(GAME.ACTIVITY_SHOP_PROGRESS_REWARD, {
			activity_id = slot1,
			cmd = slot2,
			arg1 = slot3,
			arg2 = slot4
		})
	end)
	slot0_1:bind(GAME.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
end

slot0_0.TransActivity2ShopData = function(slot0, slot1)
	if slot1 and not slot1:isEnd() then
		slot2 = ActivityShop.New(slot1)

		slot0.viewComponent:SetShop(slot2)

		return slot2
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		ActivityShopWithProgressRewardCommand.SHOW_SHOP_REWARD
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3_1.id == ActivityConst.HOTSPRING_SHOP then
			slot0_1:TransActivity2ShopData(slot3_1)
			slot0_1.viewComponent:UpdateView()
		end
	elseif slot2 == ActivityShopWithProgressRewardCommand.SHOW_SHOP_REWARD then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, function ()
			slot0_1.viewComponent:OnShoppingDone()
			existCall(slot3_1.callback)
		end)
	end
end

return slot0_0
