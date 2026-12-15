local slot0_0
slot0_0 = class("Dorm3dInviteMediator", import("view.base.ContextMediator"))
slot0_0.ON_DORM = "Dorm3dInviteMediator.ON_DORM"
slot0_0.ON_UNLOCK_DORM_ROOM = "Dorm3dInviteMediator.ON_UNLOCK_DORM_ROOM"
slot0_0.OPEN_ROOM_UNLOCK_WINDOW = "Dorm3dInviteMediator.OPEN_ROOM_UNLOCK_WINDOW"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_DORM, function (slot0, slot1)
		slot0_1:sendNotification(Dorm3dInviteMediator.ON_DORM, slot1)
	end)
	slot0_1:bind(slot0_0.OPEN_ROOM_UNLOCK_WINDOW, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dRoomUnlockWindow,
			mediator = Dorm3dRoomUnlockWindowMediator,
			data = {
				roomId = slot1,
				groupId = slot2
			},
			onRemoved = function ()
				slot0_1.viewComponent:ShowSelectPanel()
			end
		}))
	end)
	slot0_1.viewComponent:UpdateRoom(getProxy(ApartmentProxy):getRoom(slot0_1.contextData.roomId))
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.APARTMENT_ROOM_INVITE_UNLOCK_DONE] = function (slot0, slot1)
			slot2 = slot1:getBody()
		end,
		[ApartmentProxy.UPDATE_ROOM] = function (slot0, slot1)
			local slot2
			slot2 = slot1:getBody()

			if slot2.id == slot0.contextData.roomId then
				slot0.viewComponent:UpdateRoom(slot2)
			end
		end
	}
end

return slot0_0
