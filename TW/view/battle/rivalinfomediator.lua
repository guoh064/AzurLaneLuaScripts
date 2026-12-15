local slot0_0
slot0_0 = class("RivalInfoMediator", import("..base.ContextMediator"))
slot0_0.START_BATTLE = "RivalInfoMediator:START_BATTLE"

slot0_0.register = function(slot0_1)
	local slot1
	assert(slot0_1.contextData.rival, "rival should exist")
	assert(slot0_1.contextData.type, "type should exist")

	slot1 = slot0_1.viewComponent

	slot1:setRival(slot0_1.contextData.rival)
	slot0_1:bind(slot0_0.START_BATTLE, function (slot0)
		local slot1
		slot1 = nil

		if slot0_1.contextData.type == RivalInfoLayer.TYPE_BATTLE then
			slot1 = SYSTEM_DUEL
		end

		slot0_1:sendNotification(GAME.MILITARY_STARTED, {
			rivalId = slot0_1.contextData.rival.id,
			system = slot1
		})
		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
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
