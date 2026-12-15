local slot0_0
slot0_0 = class("Dorm3dInsPhoneMediator", import("view.base.ContextMediator"))
slot0_0.ON_DORM = "Dorm3dInsPhoneMediator.ON_DORM"
slot0_0.MARK_READ = "Dorm3dInsPhoneMediator.MARK_READ"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_DORM, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DORM3D_ROOM, {
			isVideoTalk = true,
			roomId = slot1.roomId,
			groupIds = slot1.groupIds,
			specialId = slot1.specialId
		})
	end)
	slot0_1:bind(slot0_0.MARK_READ, function (slot0, slot1)
		slot0_1:sendNotification(GAME.DORM3D_INS_PHONE_OP, {
			groupId = slot1.groupId,
			id = slot1.id
		})
	end)
end

slot0_0.initNotificationHandleDic = function(slot0_1)
	slot0_1.handleDic = {
		[GAME.DORM3D_INS_PHONE_OP_DONE] = function (slot0)
			slot0_1.viewComponent:Flush()
		end
	}
end

return slot0_0
