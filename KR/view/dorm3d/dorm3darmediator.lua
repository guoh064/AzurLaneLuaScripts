local slot0_0
slot0_0 = class("Dorm3dARMediator", import("view.base.ContextMediator"))
slot0_0.IN_ITAR_PHOTO = "Dorm3dARMediator:IN_ITAR_PHOTO"
slot0_0.INIT_AR_PLANE = "Dorm3dARMediator:INIT_AR_PLANE"
slot0_0.AR_INIT_FINISH = "Dorm3dARMediator:AR_INIT_FINISH"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.IN_ITAR_PHOTO, function ()
		slot0_1:addSubLayers(Context.New({
			mediator = Dorm3dPhotoARMediator,
			viewComponent = Dorm3dPhotoARLayer,
			data = {
				roomId = slot0_1.contextData.roomId,
				groupId = slot0_1.contextData.groupId,
				arCheckState = slot0_1.contextData.ARCheckState,
				holyLightRoot = slot0_1.viewComponent.holyLightRoot
			}
		}))
	end)
	slot0_1:bind(slot0_0.INIT_AR_PLANE, function ()
		slot0_1:sendNotification(slot0_0.INIT_AR_PLANE)
	end)
	slot0_1:bind(slot0_0.AR_INIT_FINISH, function ()
		slot0_1:sendNotification(slot0_0.AR_INIT_FINISH)
	end)
	slot0_1.viewComponent:SetARLite(slot0_1.contextData.ARCheckState)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		Dorm3dPhotoShareLayerMediator.EXIT_SHARE,
		Dorm3dPhotoARMediator.AR_PHOTO_INITED,
		Dorm3dPhotoARMediator.ACTIVE_AR_UI,
		Dorm3dPhotoARMediator.SCENE_CALL
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == Dorm3dPhotoShareLayerMediator.EXIT_SHARE then
		slot0.viewComponent:SetARUIActive(true)
	elseif slot2 == Dorm3dPhotoARMediator.AR_PHOTO_INITED then
		slot0.viewComponent:InitARPlane()
	elseif slot2 == Dorm3dPhotoARMediator.ACTIVE_AR_UI then
		slot0.viewComponent:SetARUIActive(slot3.flag)
	elseif slot2 == Dorm3dPhotoARMediator.SCENE_CALL then
		slot0.viewComponent[slot3.name](slot0.viewComponent, unpackEx(slot3.args))
	end
end

return slot0_0
