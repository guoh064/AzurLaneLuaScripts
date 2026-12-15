local slot0_0
slot0_0 = class("EducateTargetSetMediator", import(".base.EducateContextMediator"))
slot0_0.ON_TARGET_SET = "EducateTargetSetMediator:ON_TARGET_SET"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TARGET_SET, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_SET_TARGET, {
			id = slot1.id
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
