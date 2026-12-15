local slot0_0
slot0_0 = class("LinerMediator", import("view.base.ContextMediator"))
slot0_0.GO_SCENE = "LinerMediator.GO_SCENE"
slot0_0.GO_SUBLAYER = "LinerMediator.GO_SUBLAYER"
slot0_0.SET_NAME = "LinerMediator.SET_NAME"
slot0_0.CLICK_ROOM = "LinerMediator.CLICK_ROOM"
slot0_0.CLICK_EVENT = "LinerMediator.CLICK_EVENT"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.GO_SUBLAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, nil, slot2)
	end)
	slot0_1:bind(slot0_0.SET_NAME, function (slot0, slot1)
		local slot5
		slot5 = {
			activity_id = slot1.actId,
			intValue = slot1.intValue or 0,
			strValue = slot1.strValue or "",
			callback = slot1.callback
		}

		slot0_1:sendNotification(GAME.ACTIVITY_STORE_DATE, slot5)
	end)
	slot0_1:bind(slot0_0.CLICK_ROOM, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ACTIVITY_LINER_OP, {
			cmd = 1,
			activity_id = slot1,
			arg1 = slot2
		})
	end)
	slot0_1:bind(slot0_0.CLICK_EVENT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_LINER_OP, {
			cmd = 1,
			activity_id = slot1.actId,
			arg1 = slot1.roomId,
			arg2 = slot1.eventId,
			callback = slot1.callback
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ACTIVITY_LINER_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.ACTIVITY_LINER_OP_DONE then
		slot0.viewComponent:UpdateData()
		slot0.viewComponent:UpdateTips()
	end
end

return slot0_0
