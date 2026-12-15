local slot0_0
slot0_0 = class("NewEducateSelectMediator", import("view.base.ContextMediator"))
slot0_0.GO_SCENE = "NewEducateSelectMediator:GO_SCENE"
slot0_0.GO_SUBLAYER = "NewEducateSelectMediator.GO_SUBLAYER"
slot0_0.SWITCH_DIFFICULTY = "NewEducateSelectMediator.SWITCH_DIFFICULTY"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.GO_SUBLAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, nil, slot2)
	end)
	slot0_1:bind(slot0_0.SWITCH_DIFFICULTY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_REFRESH, {
			id = slot1.id,
			difficulty = slot1.difficulty,
			callback = slot1.callback
		})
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
