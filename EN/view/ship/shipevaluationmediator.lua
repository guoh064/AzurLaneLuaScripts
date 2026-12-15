slot0 = class("ShipEvaluationMediator", import("..base.ContextMediator"))

slot0.register = function(slot0_1)
	local slot1, slot3
	slot1 = getProxy(CollectionProxy)
	slot0_1.showTrans = slot0_1.contextData.showTrans
	slot0_1.groupId = slot0_1.contextData.groupId
	slot3 = slot0_1.viewComponent

	slot3:setShipGroup(slot1:getShipGroup(slot0_1.groupId))

	slot3 = slot0_1.viewComponent

	slot3:setShowTrans(slot0_1.showTrans)

	slot3 = slot0_1.viewComponent

	slot3:flushAll()
	slot0_1:bind(ShipEvaluationLayer.EVENT_LIKE, function (slot0)
		slot0_1:sendNotification(GAME.LIKE_SHIP, slot0_1.groupId)
	end)
	slot0_1:bind(ShipEvaluationLayer.EVENT_EVA, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EVALUATE_SHIP, {
			groupId = slot0_1.groupId,
			content = slot1
		})
	end)
	slot0_1:bind(ShipEvaluationLayer.EVENT_ZAN, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ZAN_SHIP_EVALUATION, {
			groupId = slot0_1.groupId,
			evaId = slot1,
			operation = slot2
		})
	end)
	slot0_1:bind(ShipEvaluationLayer.EVENT_IMPEACH, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.IMPEACH_SHIP_EVALUATION, {
			groupId = slot0_1.groupId,
			evaId = slot1,
			reason = slot2
		})
	end)
end

slot0.listNotificationInterests = function(slot0)
	return {
		CollectionProxy.GROUP_INFO_UPDATE,
		CollectionProxy.GROUP_EVALUATION_UPDATE
	}
end

slot0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == CollectionProxy.GROUP_INFO_UPDATE then
		slot4 = slot3

		if slot0.groupId == slot4 then
			slot0.viewComponent:setShipGroup(getProxy(CollectionProxy):getShipGroup(slot4))
			slot0.viewComponent:flushHeart()
		end
	elseif slot2 == CollectionProxy.GROUP_EVALUATION_UPDATE then
		slot4 = slot3

		if slot0.groupId == slot4 then
			slot0.viewComponent:setShipGroup(getProxy(CollectionProxy):getShipGroup(slot4))
			slot0.viewComponent:flushEva()
		end
	end
end

return slot0
