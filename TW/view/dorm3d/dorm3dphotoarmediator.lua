local slot0_0
slot0_0 = class("Dorm3dPhotoARMediator", import("view.base.ContextMediator"))
slot0_0.SHARE_PANEL = "Dorm3dPhotoARMediator:SHARE_PANEL"
slot0_0.Camera_Pinch_Value_Change = "Camera_Pinch_Value_Change"
slot0_0.PLAY_SINGLE_ACTION = "Dorm3dPhotoARMediator.PLAY_SINGLE_ACTION"
slot0_0.SCENE_CALL = "Dorm3dPhotoARMediator.SCENE_CALL"
slot0_0.EXIT_SHARE = "Dorm3dPhotoARMediator:EXIT_SHARE"
slot0_0.AR_PHOTO_INITED = "Dorm3dPhotoARMediator:AR_PHOTO_INITED"
slot0_0.ACTIVE_AR_UI = "Dorm3dPhotoARMediator:ACTIVE_AR_UI"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SHARE_PANEL, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = Dorm3dPhotoShareLayerMediator,
			viewComponent = Dorm3dPhotoShareLayer,
			data = {
				photoTex = slot1,
				photoData = slot2
			}
		}))
	end)
	slot0_1:bind(slot0_0.PLAY_SINGLE_ACTION, function (slot0, slot1)
		slot0_1:sendNotification(Dorm3dPhotoARMediator.PLAY_SINGLE_ACTION, {
			name = slot1
		})
	end)
	slot0_1:bind(slot0_0.SCENE_CALL, function (slot0, slot1, ...)
		slot0_1:sendNotification(Dorm3dPhotoARMediator.SCENE_CALL, {
			name = slot1,
			args = packEx(...)
		})
	end)
	slot0_1:bind(slot0_0.AR_PHOTO_INITED, function ()
		slot0_1:sendNotification(slot0_0.AR_PHOTO_INITED)
	end)
	slot0_1:bind(slot0_0.ACTIVE_AR_UI, function (slot0, slot1)
		slot0_1:sendNotification(slot0_0.ACTIVE_AR_UI, {
			flag = slot1
		})
	end)
	slot0_1.viewComponent:SetRoom(slot0_1.contextData.roomId)
	slot0_1.viewComponent:SetGroupId(slot0_1.contextData.groupId)
	slot0_1.viewComponent:SetARLite(slot0_1.contextData.arCheckState)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ApartmentProxy.UPDATE_APARTMENT,
		slot0_0.Camera_Pinch_Value_Change,
		Dorm3dARMediator.INIT_AR_PLANE,
		Dorm3dARMediator.AR_INIT_FINISH
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ApartmentProxy.UPDATE_APARTMENT then
		-- Nothing
	elseif slot2 == slot0_0.Camera_Pinch_Value_Change then
		slot0.viewComponent:SetCamaraPinchSliderValue(slot1.body.value)
	elseif slot2 == Dorm3dARMediator.INIT_AR_PLANE then
		slot0.viewComponent:SetPhotoUIActive(false)
	elseif slot2 == Dorm3dARMediator.AR_INIT_FINISH then
		slot0.viewComponent:SetPhotoUIActive(true)
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
