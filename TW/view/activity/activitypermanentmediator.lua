local slot0_0
slot0_0 = class("ActivityPermanentMediator", import("..base.ContextMediator"))
slot0_0.START_SELECT = "ActivityPermanentMediator.START_SELECT"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.START_SELECT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_PERMANENT_START, {
			activity_id = slot1
		})
	end)
	slot0_1.viewComponent:setActivitys(getProxy(ActivityPermanentProxy):getActivityIdsByType(ActivityPermanentProxy.TYPE_NORMAL_ACTIVITY))
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ACTIVITY_PERMANENT_START_DONE,
		GAME.ACTIVITY_PERMANENT_FINISH_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot4 = slot1
	slot3 = slot1.getBody(slot4)
	slot4 = slot3 and (slot3.id or slot3.activity_id)

	if slot2 == GAME.ACTIVITY_PERMANENT_START_DONE or slot2 == GAME.ACTIVITY_PERMANENT_FINISH_DONE then
		if not getProxy(ActivityPermanentProxy):IsNormalActivityId(slot4) then
			return
		end

		slot0.viewComponent:closeView()
	end
end

return slot0_0
