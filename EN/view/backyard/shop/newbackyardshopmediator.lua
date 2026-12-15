local slot0_0
slot0_0 = class("NewBackYardShopMediator", import("...base.ContextMediator"))
slot0_0.ON_SHOPPING = "NewBackYardShopMediator:ON_SHOPPING"
slot0_0.ON_CHARGE = "NewBackYardShopMediator:ON_CHARGE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_SHOPPING, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BUY_FURNITURE, {
			furnitureIds = slot1,
			type = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_CHARGE, function (slot0, slot1)
		local slot2
		if slot0_1.contextData.onDeattch then
			slot0_1.contextData.onDeattch = nil
		end

		slot2 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(CourtYardMediator)

		if slot2 then
			slot2.data.skipToCharge = true
		end

		if slot1 == PlayerConst.ResDiamond then
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
				wrap = ChargeScene.TYPE_DIAMOND
			})
		elseif slot1 == PlayerConst.ResDormMoney then
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.EVENT)
		end
	end)
	slot0_1.viewComponent:SetDorm(getProxy(DormProxy):getRawData())
	slot0_1.viewComponent:SetPlayer(getProxy(PlayerProxy):getRawData())
end

slot0_0.remove = function(slot0)
	if slot0.contextData.onRemove then
		slot0.contextData.onRemove()
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.BUY_FURNITURE_DONE,
		DormProxy.DORM_UPDATEED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
	slot4 = slot1:getType()

	if slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:PlayerUpdated(slot3)
	elseif slot2 == GAME.BUY_FURNITURE_DONE then
		slot0.viewComponent:FurnituresUpdated(slot4)
	elseif slot2 == DormProxy.DORM_UPDATEED then
		slot0.viewComponent:DormUpdated(getProxy(DormProxy):getRawData())
	end
end

return slot0_0
