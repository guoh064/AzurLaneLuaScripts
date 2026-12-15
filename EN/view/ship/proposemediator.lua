local slot0_0
slot0_0 = class("ProposeMediator", import("..base.ContextMediator"))
slot0_0.ON_PROPOSE = "ProposeMediator.ON_PROPOSE"
slot0_0.RENAME_SHIP = "ProposeMediator.RENAME_SHIP"
slot0_0.HIDE_SHIP_MAIN_WORD = "ShipMainMediator.HIDE_SHIP_MAIN_WORD"
slot0_0.EXCHANGE_TIARA = "ProposeMediator.EXCHANGE_TIARA"
slot0_0.REGISTER_SHIP = "ProposeMediator.REGISTER_SHIP"
slot0_0.GIFT_SHIP = "ProposeMediaotr.GIFT_SHIP"

slot0_0.register = function(slot0_1)
	local slot1, slot3, slot4
	slot1 = getProxy(BayProxy)

	if slot0_1.contextData.shipId then
		slot0_1.viewComponent:setShip(slot1:getShipById(slot0_1.contextData.shipId))
	elseif slot0_1.contextData.review then
		slot0_1.viewComponent:setShipGroupID(slot0_1.contextData.group.id)
		slot0_1.viewComponent:setWeddingReviewSkinID(slot0_1.contextData.skinID)
	end

	slot3 = slot0_1.viewComponent

	slot3:setBagProxy(getProxy(BagProxy))

	slot3 = getProxy(PlayerProxy)
	slot4 = slot0_1.viewComponent

	slot4:setPlayer(slot3:getData())
	slot0_1:bind(slot0_0.ON_PROPOSE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PROPOSE_SHIP, {
			shipId = slot1
		})
	end)
	slot0_1:bind(slot0_0.RENAME_SHIP, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.RENAME_SHIP, {
			shipId = slot1,
			name = slot2
		})
	end)
	slot0_1:bind(slot0_0.HIDE_SHIP_MAIN_WORD, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.HIDE_Ship_MAIN_SCENE_WORD)
	end)
	slot0_1:bind(slot0_0.EXCHANGE_TIARA, function (slot0)
		slot0_1:sendNotification(GAME.PROPOSE_EXCHANGE_RING)
	end)
	slot0_1:bind(slot0_0.REGISTER_SHIP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PROPOSE_REGISTER_SHIP, {
			shipId = slot1
		})
	end)
	slot0_1:bind(slot0_0.GIFT_SHIP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIP_GIFT, {
			shipID = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.PROPOSE_SHIP_DONE,
		GAME.RENAME_SHIP_DONE,
		GAME.PROPOSE_EXCHANGE_RING_DONE,
		GAME.PROPOSE_REGISTER_SHIP_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.PROPOSE_SHIP_DONE then
		slot4 = slot3.ship:getProposeSkin()

		if slot4 then
			slot0_1:sendNotification(GAME.SET_SHIP_SKIN, {
				phantomId = 0,
				hideTip = true,
				shipId = slot3.ship.id,
				skinId = slot4.id
			})
		end

		slot0_1.viewComponent:setShip(slot3.ship)
		slot0_1.viewComponent:RingFadeout()
	elseif slot2 == GAME.RENAME_SHIP_DONE then
		slot0_1.viewComponent:closeView()
	elseif slot2 == GAME.PROPOSE_EXCHANGE_RING_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3.items, function ()
			slot0_1.viewComponent:onUpdateItemCount()
		end)
	elseif slot2 == GAME.PROPOSE_REGISTER_SHIP_DONE and slot0_1.viewComponent.afterRegisterCall then
		slot0_1.viewComponent.afterRegisterCall()
	end
end

return slot0_0
