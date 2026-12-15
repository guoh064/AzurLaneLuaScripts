local slot0_0
slot0_0 = class("BuildShipRemindMediator", import("...base.ContextMediator"))
slot0_0.SHOW_NEW_SHIP = "BuildShipRemindMediator.SHOW_NEW_SHIP"
slot0_0.ON_LOCK = "BuildShipRemindMediator.ON_LOCK"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SHOW_NEW_SHIP, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = NewShipMediator,
			viewComponent = NewShipLayer,
			data = {
				ship = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_LOCK, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.UPDATE_LOCK, {
			ship_id_list = slot1,
			is_locked = slot2,
			callback = slot3
		})
	end)
	slot0_1.viewComponent:setShips(slot0_1.contextData.ships)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
