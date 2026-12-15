local slot0_0
slot0_0 = class("EducateSchedulePerformMediator", import(".base.EducateContextMediator"))
slot0_0.WEEKDAY_UPDATE = "WEEKDAY_UPDATE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.WEEKDAY_UPDATE, function (slot0, slot1)
		slot0_1:sendNotification(EducateProxy.TIME_WEEKDAY_UPDATED, {
			weekDay = slot1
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
