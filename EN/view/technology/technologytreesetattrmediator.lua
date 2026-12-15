slot0 = class("TechnologyTreeSetAttrMediator", import("..base.ContextMediator"))

slot0.register = function(slot0)
end

slot0.listNotificationInterests = function(slot0)
	return {
		TechnologyConst.SET_TEC_ATTR_ADDITION_FINISH
	}
end

slot0.handleNotification = function(slot0, slot1)
	local slot4
	slot3 = slot1:getBody()

	if slot1:getName() == TechnologyConst.SET_TEC_ATTR_ADDITION_FINISH then
		slot4 = slot3.onSuccess

		if slot4 then
			slot4()
		end
	end
end

return slot0
