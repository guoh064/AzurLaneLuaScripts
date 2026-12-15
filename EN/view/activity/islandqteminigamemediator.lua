local slot0_0
slot0_0 = class("IslandQTEMiniGameMediator", import("..base.ContextMediator"))
slot0_0.GAME_FINISH = "IslandQTEMiniGameMediator.GAME_FINISH"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GAME_FINISH, function (slot0, slot1)
		slot0_1.contextData.finishCallback(slot1 or 0)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
