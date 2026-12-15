slot0 = class("BeachPacketMediator", import("view.base.ContextMediator"))

slot0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_SHOW_RED_PACKET_AWARDS,
		ActivityProxy.ACTIVITY_UPDATED
	}
end

slot0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_SHOW_RED_PACKET_AWARDS then
		slot4 = slot0_1.viewComponent

		slot4:playAni(function ()
			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, slot3_1.callback)
		end)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED and slot3_1.id == slot0_1.viewComponent.activityID then
		slot0_1.viewComponent:onSubmitFinished()
	end
end

return slot0
