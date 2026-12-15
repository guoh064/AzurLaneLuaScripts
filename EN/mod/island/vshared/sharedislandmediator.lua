local slot0_0
slot0_0 = class("SharedIslandMediator", import("..View.base.IslandBaseMediator"))
slot0_0.EXIT = "SharedIslandMediator:EXIT"
slot0_0.RETURN_SELF_ISLAND = "SharedIslandMediator:RETURN_SELF_ISLAND"

slot0_0._register = function(slot0_1)
	slot0_1:bind(IslandMediator.SELECT_GIFT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ISLAND_SELECT_GIFT, {
			islandId = slot1,
			pos = slot2
		})
	end)
	slot0_1:bind(slot0_0.EXIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ISLAND_EXIT_SHARED, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.RETURN_SELF_ISLAND, function (slot0)
		local slot2_2
		slot2_2 = getProxy(IslandProxy):GetIsland()

		pg.m02:sendNotification(GAME.ISLAND_EXIT, {
			id = slot0_1.viewComponent:GetIsland().id,
			callback = function ()
				pg.m02:sendNotification(GAME.ISLAND_ENTER, {
					id = slot2_2.id
				})
			end
		})
	end)
end

slot0_0._listNotificationInterests = function(slot0)
	return {
		GAME.ISLAND_EXIT_SHARED_DONE
	}
end

slot0_0._handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.ISLAND_EXIT_SHARED_DONE then
		slot0.viewComponent:emit(BaseUI.ON_HOME)
	end
end

return slot0_0
