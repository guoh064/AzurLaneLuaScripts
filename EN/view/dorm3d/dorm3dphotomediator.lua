local slot0_0
slot0_0 = class("Dorm3dPhotoMediator", import("view.base.ContextMediator"))
slot0_0.SHARE_PANEL = "Dorm3dPhotoMediator:SHARE_PANEL"
slot0_0.CAMERA_LIFT_CHANGED = "CAMERA_LIFT_CHANGED"
slot0_0.CAMERA_STICK_MOVE = "CAMERA_STICK_MOVE"
slot0_0.GO_AR = "Dorm3dPhotoMediator:GO_AR"
slot0_0.OPEN_SKIN_SELECT_LAYER = "Dorm3dPhotoMediator:OPEN_SKIN_SELECT_LAYER"

slot0_0.register = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1.contextData.view
	slot2 = slot0_1.viewComponent

	slot2:SetSceneRoot(slot1_1)

	slot2 = slot0_1.viewComponent

	slot2:SetRoom(slot1_1.room)

	slot2 = slot0_1.viewComponent

	slot2:SetGroupId(slot0_1.contextData.groupId)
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
	slot0_1:bind(slot0_0.GO_AR, function (slot0, slot1_2)
		local slot4, slot2_2, slot3_2
		if LOCK_DORM3D_AR then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_AR_switch"))

			return
		end

		if pg.SdkMgr.GetInstance():IsYunPackage() then
			pg.TipsMgr.GetInstance():ShowTips("指挥官，当前平台不支持该功能哦")

			return
		end

		slot2_2, slot3_2 = nil

		slot2_2 = function()
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DORM3D_AR, {
				ARCheckState = slot1_2,
				roomId = slot1_1.room:GetConfigID(),
				groupId = slot1_1.apartment:GetConfigID()
			})
		end

		slot3_2 = function()
			local slot0
			if PermissionHelper.IsAndroid() then
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("apply_permission_camera_tip3"),
					onYes = function ()
						PermissionHelper.RequestCamera(slot2_2, slot3_2)
					end
				})
			elseif PermissionHelper.IsIOS() then
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("apply_permission_camera_tip2")
				})
			end
		end

		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			content = i18n("apply_permission_camera_tip1"),
			onYes = function ()
				PermissionHelper.RequestCamera(slot2_2, slot3_2)
			end
		})
	end)
	slot0_1:bind(slot0_0.OPEN_SKIN_SELECT_LAYER, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dSkinSelectLayer,
			mediator = Dorm3dSkinSelectMediator,
			data = {
				groupId = slot1,
				ladyEnv = slot2,
				onSwitchSkin = slot3,
				isPublicRoom = slot4
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ApartmentProxy.UPDATE_APARTMENT,
		slot0_0.CAMERA_LIFT_CHANGED,
		slot0_0.CAMERA_STICK_MOVE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ApartmentProxy.UPDATE_APARTMENT then
		-- Nothing
	elseif slot2 == slot0_0.CAMERA_LIFT_CHANGED then
		slot0.viewComponent:SetPhotoCameraSliderValue(slot3.value)
	elseif slot2 == slot0_0.CAMERA_STICK_MOVE then
		slot0.viewComponent:SetPhotoStickDelta(slot3)
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
