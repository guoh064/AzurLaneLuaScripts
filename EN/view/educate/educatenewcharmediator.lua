local slot0_0
slot0_0 = class("EducateNewCharMediator", import(".base.EducateContextMediator"))
slot0_0.ON_SET_CALL = "EducateNewCharMediator:ON_SET_CALL"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_SET_CALL, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_SET_CALL, {
			name = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.EDUCATE_SET_CALL_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.EDUCATE_SET_CALL_DONE then
		slot0.viewComponent:closeView()
	end
end

return slot0_0
