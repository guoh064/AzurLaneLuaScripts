local slot0_0
slot0_0 = class("CityRebuildBookMediator", import("view.base.ContextMediator"))
slot0_0.REBUILD_OR_START_RECRUIT = "CityRebuildBookMediator.REBUILD_OR_START_RECRUIT"
slot0_0.END_RECRUIT = "CityRebuildBookMediator.END_RECRUIT"
slot0_0.UPGRADE_BUFF = "CityRebuildBookMediator.UPGRADE_BUFF"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.REBUILD_OR_START_RECRUIT, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(GAME.CITY_REBUILD, {
			operation = CityRebuildProxy.REBUILD_OR_START_RECRUIT,
			activityId = slot1,
			buildingId = slot2,
			cost = slot3,
			ptCost = slot4
		})
	end)
	slot0_1:bind(slot0_0.END_RECRUIT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.CITY_REBUILD, {
			operation = CityRebuildProxy.END_RECRUIT,
			activityId = slot1,
			roles = slot2
		})
	end)
	slot0_1:bind(slot0_0.UPGRADE_BUFF, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(GAME.CITY_REBUILD, {
			operation = CityRebuildProxy.UPGRADE_BUFF,
			activityId = slot1,
			group = slot2,
			count = slot3,
			ptCost = slot4
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.CITY_REBUILD_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot3
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.CITY_REBUILD_DONE and (slot3.operation == CityRebuildProxy.REBUILD_OR_START_RECRUIT or slot3.operation == CityRebuildProxy.END_RECRUIT or slot3.operation == CityRebuildProxy.UPGRADE_BUFF) then
		slot0.viewComponent:Refresh()
	end
end

return slot0_0
