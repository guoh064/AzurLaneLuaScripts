local slot0_0
slot0_0 = class("Dorm3dPhotoSelectFrameMediator", import("view.base.ContextMediator"))
slot0_0.CONFIRMFRAME = "Dorm3dPhotoSelectFrameMediator:CONFIRMFRAME"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.CONFIRMFRAME, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(slot0_0.CONFIRMFRAME, {
			selectFrameId = slot1,
			imagePos = slot2,
			imageScale = slot3,
			specialPosDic = slot4
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.remove = function(slot0)
end

return slot0_0
