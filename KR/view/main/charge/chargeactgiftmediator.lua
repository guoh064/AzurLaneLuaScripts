local slot0_0
slot0_0 = class("ChargeActGiftMediator", import("view.base.ContextMediator"))
slot0_0.DO_PAY = "ChargeActGiftMediator.DO_PAY"
slot0_0.GO_SHOP = "ChargeActGiftMediator.GO_SHOP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.DO_PAY, function (slot0)
		local slot1
		slot1 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.actId)

		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = slot1.id,
			costDrop = Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = PlayerConst.ResDiamond,
				count = GiftActCommodity.CalcPrice(slot1)
			})
		})
	end)
	slot0_1:bind(slot0_0.GO_SHOP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_OPERATION_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == ActivityProxy.ACTIVITY_OPERATION_DONE and slot3 == slot0.contextData.actId then
		slot0.viewComponent:closeView()
	end
end

return slot0_0
