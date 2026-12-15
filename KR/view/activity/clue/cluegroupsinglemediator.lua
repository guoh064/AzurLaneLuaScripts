local slot0_0
slot0_0 = class("ClueGroupSingleMediator", import("view.base.ContextMediator"))
slot0_0.OPEN_CLUE_JUMP = "ClueGroupSingleMediator.OPEN_CLUE_JUMP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OPEN_CLUE_JUMP, function (slot0, slot1)
		print(slot1)
		slot0_1:sendNotification(ClueMapMediator.OPEN_CLUE_JUMP, {
			jumpID = slot1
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
