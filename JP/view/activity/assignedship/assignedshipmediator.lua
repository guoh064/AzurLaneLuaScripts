local slot0_0
slot0_0 = class("AssignedShipMediator", import("...base.ContextMediator"))
slot0_0.ON_USE_ITEM = "AssignedShipMediator:ON_USE_ITEM"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_USE_ITEM, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.USE_ITEM, {
			id = slot1,
			count = slot2,
			arg = slot3
		})
	end)
	slot0_1.viewComponent:setItemVO(slot0_1.contextData.itemVO)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.USE_ITEM_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot3, slot4
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.USE_ITEM_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3.drops, function ()
			triggerButton(slot0_1.viewComponent.backBtn)
		end)
	end
end

return slot0_0
