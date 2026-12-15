local slot0_0
slot0_0 = class("LinerBackHillMediator", import("..TemplateMV.BackHillMediatorTemplate"))
slot0_0.GO_MINIGAME = "GO_MINIGAME"

slot0_0.register = function(slot0_1)
	slot0_1:BindEvent()
	slot0_1:bind(slot0_0.GO_MINIGAME, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_MINI_GAME, slot1, ...)
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.ACTIVITY_LINER_OP_DONE] = function (slot0, slot1)
			slot0.viewComponent:UpdateView()
		end
	}
end

return slot0_0
