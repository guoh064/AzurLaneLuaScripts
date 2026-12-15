local slot0_0
slot0_0 = class("OtherworldBackHilllMediator", import("view.base.ContextMediator"))
slot0_0.MINI_GAME_OPERATOR = "MINI_GAME_OPERATOR"
slot0_0.GO_SCENE = "GO_SCENE"
slot0_0.CHANGE_SCENE = "CHANGE_SCENE"
slot0_0.GO_SUBLAYER = "GO_SUBLAYER"

slot0_0.register = function(slot0)
	slot0:BindEvent()
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.CHANGE_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.CHANGE_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.GO_SUBLAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, nil, slot2)
	end)
	slot0_1:bind(slot0_0.MINI_GAME_OPERATOR, function (slot0, ...)
		slot0_1:sendNotification(GAME.SEND_MINI_GAME_OP, ...)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SEND_MINI_GAME_OP_DONE,
		ActivityProxy.ACTIVITY_UPDATED,
		PlayerProxy.UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.SEND_MINI_GAME_OP_DONE then
		seriesAsync({
			function (slot0)
				local slot1
				slot1 = slot3_1.awards

				if #slot1 > 0 then
					slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1, slot0)
				else
					slot0()
				end
			end,
			function (slot0)
				slot0_1.viewComponent:UpdateView()
			end
		})
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		slot0_1.viewComponent:UpdateActivity(slot3_1)
	elseif slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:UpdateRes()
		slot0_1.viewComponent:UpdateView()
	end
end

return slot0_0
