local slot0_0
slot0_0 = class("FormationSuggestionShipInfoMediator", import("view.base.ContextMediator"))
slot0_0.JUMP_TO_SCENE = "FormationSuggestionShipInfoMediator::JUMP_TO_SCENE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.JUMP_TO_SCENE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.JUMP_TO_SCENE, slot1)
	end)
	slot0_1:sendNotification(GAME.FORMATION_SUGGESTION_OPEN_SHIP_INFO)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.FORMATION_SUGGESTION_CLOSE_SHIP_INFO] = function (slot0, slot1)
			slot0.viewComponent:closeView()
		end
	}
end

return slot0_0
