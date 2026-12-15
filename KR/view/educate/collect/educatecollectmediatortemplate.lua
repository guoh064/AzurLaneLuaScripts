local slot0_0
slot0_0 = class("EducateCollectMediatorTemplate", import("..base.EducateContextMediator"))
slot0_0.UNLOCK = "EducateCollectMediatorTemplate.UNLOCK"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.UNLOCK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_BUY_COLLECT, {
			type = slot1.type,
			id = slot1.id,
			cost = slot1.cost
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		EducateProxy.CLEAR_NEW_TIP,
		GAME.EDUCATE_BUY_COLLECT_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == EducateProxy.CLEAR_NEW_TIP then
		if slot3.index == EducateTipHelper.NEW_MEMORY or slot3.index == EducateTipHelper.NEW_POLAROID then
			slot0.viewComponent:Flush()
		end
	elseif slot2 == GAME.EDUCATE_BUY_COLLECT_DONE then
		slot0.viewComponent:Flush()
	end
end

return slot0_0
