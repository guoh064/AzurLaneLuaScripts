local slot0_0
slot0_0 = class("SixthAnniversaryJPDarkMediator", import("view.base.ContextMediator"))
slot0_0.GO_SCENE = "GO_SCENE"
slot0_0.GO_SUBLAYER = "GO_SUBLAYER"

slot0_0.register = function(slot0)
	slot0:BindEvent()
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.GO_SUBLAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, nil, slot2)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_TASK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3.id == ActivityConst.MINIGAME_ZUMA then
			slot0.viewComponent:UpdateLevels()
			slot0.viewComponent:UpdateCount()
		end
	elseif slot2 == GAME.SUBMIT_TASK_DONE then
		slot0.viewComponent:UpdateTaskTip()
	end
end

return slot0_0
