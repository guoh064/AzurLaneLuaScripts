slot0 = class("MainCameraBtn", import(".MainBaseBtn"))

slot0.OnClick = function(slot0)
	slot0:OpenCamera()
end

slot0.Flush = function(slot0, slot1)
	setActive(slot0._tf, true)
end

slot0.OpenCamera = function(slot0_1)
	local slot3, slot1_1, slot2_1
	if pg.SdkMgr.GetInstance():IsYunPackage() then
		pg.TipsMgr.GetInstance():ShowTips("指挥官，当前平台不支持该功能哦")

		return
	end

	slot1_1, slot2_1 = nil

	slot1_1 = function()
		slot0_1:emit(NewMainMediator.GO_SNAPSHOT)
	end

	slot2_1 = function()
		local slot0
		if PermissionHelper.IsAndroid() then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("apply_permission_camera_tip3"),
				onYes = function ()
					PermissionHelper.RequestCamera(slot1_1, slot2_1)
				end
			})
		elseif PermissionHelper.IsIOS() then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("apply_permission_camera_tip2")
			})
		end
	end

	slot3 = pg.MsgboxMgr.GetInstance()

	slot3:ShowMsgBox({
		content = i18n("apply_permission_camera_tip1"),
		onYes = function ()
			PermissionHelper.RequestCamera(slot1_1, slot2_1)
		end
	})
end

return slot0
