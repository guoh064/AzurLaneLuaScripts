local slot0_0
slot0_0 = class("WorldOverviewMediator", import("..base.ContextMediator"))
slot0_0.OnAchieveStar = "WorldOverviewMediator.OnAchieveStar"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OnAchieveStar, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_ACHIEVE, {
			list = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.WORLD_ACHIEVE_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.WORLD_ACHIEVE_DONE then
		-- Nothing
	end
end

return slot0_0
