local slot0_0
slot0_0 = class("SwitchSkinMediator", import("..base.ContextMediator"))
slot0_0.CHANGE_SKIN = "SwitchSkinMediator:CHANGE_SKIN"
slot0_0.BUY_ITEM = "SwitchSkinMediator:BUY_ITEM"
slot0_0.UPDATE_SKINCONFIG = "SwitchSkinMediator:UPDATE_SKINCONFIG"
slot0_0.BUY_ITEM_BY_ACT = "SwitchSkinMediator:BUY_ITEM_BY_ACT"

slot0_0.register = function(slot0_1)
	slot0_1.shipVO = slot0_1.contextData.shipVO

	if slot0_1.shipVO then
		slot0_1.viewComponent:setShip(slot0_1.shipVO)
		slot0_1.viewComponent:setSkinList(getProxy(ShipSkinProxy):getSkinList())
	end

	slot0_1:bind(slot0_0.BUY_ITEM_BY_ACT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SKIN_COUPON_SHOPPING, {
			shopId = slot1,
			cnt = slot2
		})
	end)
	slot0_1:bind(slot0_0.CHANGE_SKIN, function (slot0, slot1, slot2)
		local slot3, slot4
		slot3, slot4 = ShipPhantom.UnpackMark(slot1)

		slot0_1:sendNotification(GAME.SET_SHIP_SKIN, {
			shipId = slot3,
			phantomId = slot4,
			skinId = slot2
		})
	end)
	slot0_1:bind(slot0_0.BUY_ITEM, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SKIN_SHOPPIGN, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.UPDATE_SKINCONFIG, function (slot0, slot1)
		slot0_1:sendNotification(GAME.UPDATE_SKINCONFIG, {
			skinId = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ShipSkinProxy.SHIP_SKINS_UPDATE,
		GAME.SKIN_SHOPPIGN_DONE,
		GAME.SKIN_COUPON_SHOPPING_DONE,
		GAME.CHANGE_SKIN_UPDATE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.SKIN_SHOPPIGN_DONE or slot2 == GAME.SKIN_COUPON_SHOPPING_DONE then
		slot4 = ShopConst.GetShopConfig(slot3.id)

		if slot4 and slot4.genre == ShopArgs.SkinShop then
			slot0:addSubLayers(Context.New({
				mediator = NewSkinMediator,
				viewComponent = NewSkinLayer,
				data = {
					skinId = slot4.effect_args[1]
				}
			}))
		end
	elseif slot2 == ShipSkinProxy.SHIP_SKINS_UPDATE then
		slot0.viewComponent:setSkinList(getProxy(ShipSkinProxy):getSkinList())
		slot0.viewComponent:openSelectSkinPanel()
	elseif slot2 == GAME.CHANGE_SKIN_UPDATE then
		slot0.viewComponent:setShip(slot0.contextData.shipVO)
		slot0.viewComponent:setSkinList(getProxy(ShipSkinProxy):getSkinList())
		slot0.viewComponent:openSelectSkinPanel()
	end
end

return slot0_0
