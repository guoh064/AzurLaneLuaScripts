local slot0_0
slot0_0 = class("EducateExtraAttrMediator", import(".base.EducateContextMediator"))
slot0_0.ON_ATTR_ADD = "EducateExtraAttrMediator:ON_ATTR_ADD"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_ATTR_ADD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_ADD_EXTRA_ATTR, {
			id = slot1.id
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.EDUCATE_ADD_EXTRA_ATTR_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.EDUCATE_ADD_EXTRA_ATTR_DONE then
		slot0.viewComponent:closeview()
	end
end

return slot0_0
