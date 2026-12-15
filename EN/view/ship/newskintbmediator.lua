local slot0_0
slot0_0 = class("NewSkinTBMediator", import("..base.ContextMediator"))
slot0_0.ON_EXIT = "NewSkinTBMediator:ON_EXIT"
slot0_0.GO_SET_TB_SKIN = "NewSkinTBMediator:GO_SET_TB_SKIN"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_SET_TB_SKIN, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.EDUCATE_DOCK, {
			OnSelected = function (slot0)
				slot0_1:sendNotification(GAME.CHANGE_EDUCATE, {
					id = slot0
				})
			end,
			tbSkinId = slot0_1.contextData.skinId
		})
	end)

	slot0_1.contextData.secId = NewEducateHelper.GetSecIdBySkinId(slot0_1.contextData.skinId)
	slot0_1.contextData.isClose = getProxy(PlayerProxy):getRawData():GetEducateCharacter() == slot0_1.contextData.secId

	slot0_1.viewComponent:setSkin(slot0_1.contextData.skinId)
end

slot0_0.onUIAvalible = function(slot0)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
