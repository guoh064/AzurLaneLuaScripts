local slot0_0
slot0_0 = class("Dorm3dCollectionMediator", import("view.base.ContextMediator"))
slot0_0.DO_TALK = "Dorm3dCollectionMediator.DO_TALK"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.DO_TALK, function (slot0, slot1, slot2)
		slot0_1:sendNotification(Dorm3dRoomMediator.OTHER_DO_TALK, {
			isReplay = true,
			talkId = slot1,
			callback = slot2
		})
		slot0_1.viewComponent:closeView()
	end)
	slot0_1.viewComponent:SetRoom(slot0_1.contextData.roomId)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {}
end

slot0_0.remove = function(slot0)
end

return slot0_0
