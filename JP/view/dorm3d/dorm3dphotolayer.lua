local slot1, slot0_0, slot2_0
slot0_0 = class("Dorm3dPhotoLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dPhotoUI"
end

slot1 = {
	"/OverlayCamera/Overlay/UIOverlay/TipPanel(Clone)"
}
slot0_0.PANEL = {
	ACTION = 1,
	LIGHTING = 3,
	CAMERA = 2
}

slot0_0.init = function(slot0)
	slot0.centerPanel = slot0._tf:Find("Center")
	slot0.normalPanel = slot0._tf:Find("Center/Normal")

	setActive(slot0.normalPanel, true)

	slot0.settingPanel = slot0._tf:Find("Center/Settings")
	slot0.btnAction = slot0.settingPanel:Find("Action")
	slot0.btnCamera = slot0.settingPanel:Find("Camera")
	slot0.btnLighting = slot0.settingPanel:Find("Lighting")
	slot0.panelAction = slot0.settingPanel:Find("ActionSelect")

	setActive(slot0.panelAction, false)
	setActive(slot0.panelAction:Find("Mask"), false)

	slot0.panelCamera = slot0.settingPanel:Find("CameraSettings")

	setActive(slot0.panelCamera, false)

	slot0.panelLightning = slot0.settingPanel:Find("LightningSettings")

	setActive(slot0.panelLightning, false)

	slot0.listZones = slot0._tf:Find("ZoneList")

	setActive(slot0.listZones, false)

	slot0.zoneMask = slot0.listZones:Find("Mask")
	slot0.btnHideUI = slot0._tf:Find("Center/HideUI")
	slot0.btnReset = slot0._tf:Find("Center/Reset")
	slot0.btnFreeze = slot0._tf:Find("Center/Freeze")
	slot0.btnMove = slot0._tf:Find("Center/Move")
	slot0.btnZone = slot0._tf:Find("Center/Zone")
	slot0.btnAr = slot0._tf:Find("Center/Ar")
	slot0.ARchecker = GetComponent(slot0.btnAr.gameObject, "ARChecker")

	if PLATFORM == PLATFORM_OPENHARMONY then
		setActive(slot0.btnAr, false)
	end

	slot0.btnAnimSpeed = slot0._tf:Find("Center/AnimSpeed")
	slot0.listAnimSpeed = slot0.btnAnimSpeed:Find("Bar")

	setActive(slot0.listAnimSpeed, false)

	slot0.textAnimSpeed = slot0.btnAnimSpeed:Find("Text")
	slot0.hideuiMask = slot0._tf:Find("RightTop/Mask")

	setActive(slot0.hideuiMask, false)

	slot0.btnFilm = slot0._tf:Find("RightTop/Film/Film")
	slot0.filmTime = slot0._tf:Find("RightTop/FilmTime")

	setActive(slot0.filmTime, false)

	slot0.shareUI = slot0._tf:Find("ShareUI")

	setActive(slot0.shareUI, false)

	slot0.ysScreenShoter = slot0._tf:Find("Shoter"):GetComponent(typeof(YSTool.YSScreenShoter))
	slot0.btnMenuSmall = slot0._tf:Find("Center/MenuSmall")
	slot0.btnMenu = slot0._tf:Find("Center/Menu")

	setActive(slot0.panelAction:Find("Layout/Regular/Index"), false)
	setText(slot0.panelCamera:Find("Layout/DepthOfField/Title/Text"), i18n("dorm3d_photo_len"))
	setText(slot0.panelCamera:Find("Layout/DepthOfField/Switch/Title"), i18n("dorm3d_photo_depthoffield"))
	setText(slot0.panelCamera:Find("Layout/DepthOfField/DepthOfField/FocusDistance/Title"), i18n("dorm3d_photo_focusdistance"))
	setText(slot0.panelCamera:Find("Layout/DepthOfField/DepthOfField/BlurRadius/Title"), i18n("dorm3d_photo_focusstrength"))
	setText(slot0.panelCamera:Find("Layout/Paramaters/Title/Text"), i18n("dorm3d_photo_paramaters"))
	setText(slot0.panelCamera:Find("Layout/Paramaters/PostExposure/PostExposure/Title"), i18n("dorm3d_photo_postexposure"))
	setText(slot0.panelCamera:Find("Layout/Paramaters/Saturation/Saturation/Title"), i18n("dorm3d_photo_saturation"))
	setText(slot0.panelCamera:Find("Layout/Paramaters/Contrast/Contrast/Title"), i18n("dorm3d_photo_contrast"))
	setText(slot0.panelCamera:Find("Layout/Other/Title/Text"), i18n("dorm3d_photo_Others"))
	setText(slot0.panelCamera:Find("Layout/Other/HideCharacter/Title"), i18n("dorm3d_photo_hidecharacter"))
	setText(slot0.panelCamera:Find("Layout/Other/FaceCamera/Title"), i18n("dorm3d_photo_facecamera"))
	setText(slot0.panelLightning:Find("Layout/Title/Filter/Name"), i18n("dorm3d_photo_filter"))
	setText(slot0.panelLightning:Find("Layout/Title/Filter/Selected"), i18n("dorm3d_photo_filter"))
	setText(slot0.panelAction:Find("Layout/Title/Regular/Name"), i18n("dorm3d_photo_regular_anim"))
	setText(slot0.panelAction:Find("Layout/Title/Regular/Selected"), i18n("dorm3d_photo_regular_anim"))
	setText(slot0.panelAction:Find("Layout/Title/Special/Name"), i18n("dorm3d_photo_special_anim"))
	setText(slot0.panelAction:Find("Layout/Title/Special/Selected"), i18n("dorm3d_photo_special_anim"))

	slot0.mainCamera = GameObject.Find("BackYardMainCamera"):GetComponent(typeof(Camera))
	slot0.stopRecBtn = slot0._tf:Find("stopRec")
	slot0.videoTipPanel = slot0._tf:Find("videoTipPanel")

	setActive(slot0.videoTipPanel, false)

	slot0.loader = AutoLoader.New()
end

slot0_0.SetSceneRoot = function(slot0, slot1)
	slot0.scene = slot1
end

slot0_0.SetRoom = function(slot0, slot1)
	slot0.room = slot1
end

slot0_0.SetGroupId = function(slot0, slot1)
	slot0.groupId = slot1
end

slot0_0.onBackPressed = function(slot0)
	if slot0.recordState then
		triggerButton(slot0.btnFilm)

		return
	end

	if slot0.activeSetting then
		triggerButton(slot0._tf:Find("Center/Settings/Back"))

		return
	end

	slot0:closeView()
end

slot0_0.didEnter = function(slot0_1)
	local slot5, slot1_1, slot2_1, slot4_1
	onButton(slot0_1, slot0_1._tf:Find("Center/Normal/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)

	slot1_1 = slot0_1.normalPanel:Find("Zoom/Slider")

	setSlider(slot1_1, 0, 1, 0)
	onSlider(slot0_1, slot1_1, function (slot0)
		slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "SetPhotoCameraHeight", slot0)
	end)
	setActive(slot1_1, false)

	slot2_1 = slot0_1._tf:Find("Center/Stick")

	setActive(slot2_1, false)

	slot0_1.activeSetting = false

	onButton(slot0_1, slot0_1._tf:Find("Center/Normal/Settings"), function ()
		slot0_1.activeSetting = true

		quickPlayAnimation(slot0_1._tf:Find("Center"), "anim_dorm3d_photo_normal_out")
		slot0_1:UpdateActionPanel()
		slot0_1:UpdateCameraPanel()
		slot0_1:UpdateLightingPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Center/Settings/Back"), function ()
		slot0_1.activeSetting = false

		quickPlayAnimation(slot0_1._tf:Find("Center"), "anim_dorm3d_photo_normal_in")
	end, SFX_CANCEL)

	slot0_1.hideUI = false

	onButton(slot0_1, slot0_1.btnHideUI, function ()
		if slot0_1.hideUI then
			return
		end

		setActive(slot0_1.hideuiMask, true)
		setActive(slot0_1.centerPanel, false)

		slot0_1.hideUI = true
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.hideuiMask, function ()
		if not slot0_1.hideUI then
			return
		end

		setActive(slot0_1.centerPanel, true)
		setActive(slot0_1.hideuiMask, false)

		slot0_1.hideUI = false
	end)
	onButton(slot0_1, slot0_1.btnReset, function ()
		slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "ResetPhotoCameraPosition")
	end, SFX_PANEL)

	slot0_1.recordState = false

	onButton(slot0_1, slot0_1.btnFilm, function ()
		local slot0_2
		slot0_2 = function(slot0)
			setActive(slot0_1.centerPanel, slot0)

			slot0_1._tf:Find("RightTop"):GetComponent("CanvasGroup").alpha = slot0 and 1 or 0
		end

		if not slot0_1.recordState then
			local slot1_2, slot2_2
			slot1_2 = function(slot0)
				if not slot0 then
					slot0_2(true)

					slot0_1.recordState = false

					LeanTween.moveX(slot0_1.stopRecBtn, slot0_1.stopRecBtn.rect.width, 0.15)
				else
					slot0_1.recordState = true
				end
			end

			slot2_2 = function()
				setActive(slot0_1.stopRecBtn, true)
				LeanTween.moveX(slot0_1.stopRecBtn, 0, 0.15):setOnComplete(System.Action(function ()
					slot0_0.SetMute(true)

					slot0_1.recordFilePath = YSNormalTool.RecordTool.GenRecordFilePath()

					YSNormalTool.RecordTool.StartRecording(slot1_2, slot0_1.recordFilePath)
				end))
			end

			seriesAsync({
				function (slot0)
					PermissionHelper.Request3DDorm(slot0, nil)
				end,
				function (slot0)
					local slot1
					slot0_2(false)

					slot1 = PlayerPrefs.GetInt("hadShowForVideoTipDorm", 0)

					if not slot1 or slot1 <= 0 then
						PlayerPrefs.SetInt("hadShowForVideoTipDorm", 1)

						slot0_1.videoTipPanel:Find("Text"):GetComponent("Text").text = i18n("word_take_video_tip")

						onButton(slot0_1, slot0_1.videoTipPanel, function ()
							setActive(slot0_1.videoTipPanel, false)
							slot2_2()
						end)
						setActive(slot0_1.videoTipPanel, true)
					else
						slot2_2()
					end
				end
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.stopRecBtn, function ()
		local slot0_2, slot1_2
		slot0_1.recordState = false

		slot0_2 = function(slot0)
			local slot1
			if slot0 and PLATFORM == PLATFORM_ANDROID then
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("word_save_video"),
					onNo = function ()
						if System.IO.File.Exists(slot0_1.recordFilePath) then
							System.IO.File.Delete(slot0_1.recordFilePath)
						end
					end,
					onYes = function ()
						YSNormalTool.MediaTool.SaveVideoToAlbum(slot0_1.recordFilePath, function (slot0, slot1)
							if slot0 then
								pg.TipsMgr.GetInstance():ShowTips(i18n("word_save_ok"))

								if System.IO.File.Exists(slot0_1.recordFilePath) then
									System.IO.File.Delete(slot0_1.recordFilePath)
								end
							end
						end)
					end
				})
			end

			slot0_1.recordState = false
		end

		slot1_2 = function(slot0)
			setActive(slot0_1.centerPanel, slot0)

			slot0_1._tf:Find("RightTop"):GetComponent("CanvasGroup").alpha = slot0 and 1 or 0
		end

		if not LeanTween.isTweening(go(slot0_1.stopRecBtn)) then
			LeanTween.moveX(slot0_1.stopRecBtn, slot0_1.stopRecBtn.rect.width, 0.15):setOnComplete(System.Action(function ()
				setActive(slot0_1.stopRecBtn, false)
				seriesAsync({
					function (slot0)
						YSNormalTool.RecordTool.StopRecording(slot0_2)
						slot1_2(true)
						slot0_0.SetMute(false)
						pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataCamera(slot0_1.scene.apartment:GetConfigID(), 2, slot0_1.room:GetConfigID(), Dorm3dTrackCommand.BuildCameraMsg(slot0_1.room:GetCameraZones()[slot0_1.zoneIndex]:GetName(), Dorm3dCameraAnim.New({
							configId = slot0_1.animID
						}):GetStateName(), slot0_1.cameraSettings.depthOfField.focusDistance.value, slot0_1.cameraSettings.depthOfField.blurRadius.value, slot0_1.cameraSettings.postExposure.value, slot0_1.cameraSettings.contrast.value, slot0_1.cameraSettings.saturate.value)))
					end
				})
			end))
		end
	end)
	setActive(slot0_1.stopRecBtn, false)
	onButton(slot0_1, slot0_1._tf:Find("RightTop/Film/Switch"), function ()
		GetOrAddComponent(slot0_1._tf:Find("RightTop/Film"), typeof(CanvasGroup)).blocksRaycasts = false

		quickPlayAnimation(slot0_1._tf:Find("RightTop"), "anim_dorm3d_photo_FtoS")
	end, SFX_PANEL)

	slot5 = slot0_1._tf

	onButton(slot0_1, slot5:Find("RightTop/Shot/Shot"), function ()
		local slot0, slot4, slot5, slot1_2, slot2_2
		slot0 = function(slot0)
			setActive(slot0_1.centerPanel, slot0)
			setActive(slot0_1._tf:Find("RightTop"), slot0)

			if PlayerPrefs.GetInt(SHOW_TOUCH_EFFECT, 1) > 0 then
				setActive(pg.UIMgr.GetInstance().OverlayEffect, slot0)
			end
		end

		slot1_2 = function(slot0)
			warning("截图结果：" .. tostring(slot0))
		end

		slot2_2 = function(slot0, slot1)
			local slot2
			slot0_1:emit(Dorm3dPhotoMediator.SHARE_PANEL, slot1, slot0)

			slot2 = getProxy(Dorm3dChatProxy)

			slot2:TriggerEvent({
				{
					value = 1,
					event_type = 160,
					ship_id = slot0_1.scene.apartment:GetConfigID()
				}
			})
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataCamera(slot0_1.scene.apartment:GetConfigID(), 1, slot0_1.room:GetConfigID(), Dorm3dTrackCommand.BuildCameraMsg(slot0_1.room:GetCameraZones()[slot0_1.zoneIndex]:GetName(), Dorm3dCameraAnim.New({
				configId = slot0_1.animID
			}):GetStateName(), slot0_1.cameraSettings.depthOfField.focusDistance.value, slot0_1.cameraSettings.depthOfField.blurRadius.value, slot0_1.cameraSettings.postExposure.value, slot0_1.cameraSettings.contrast.value, slot0_1.cameraSettings.saturate.value)))
		end

		slot4, slot5 = Dorm3dHxHelper.GetHolyLightScreenShotInfo(slot0_1.scene.holyLightRoot)

		GraphicsInterface.Instance:TakePhotoWithPost(slot0_1.mainCamera, slot4, slot5, function (slot0)
			slot1_2(true)
			slot2_2(Tex2DExtension.EncodeToJPG(slot0), slot0)
		end)
	end, "ui-dorm_photograph")

	GetOrAddComponent(slot0_1._tf:Find("RightTop/Film"), typeof(CanvasGroup)).blocksRaycasts = false

	onButton(slot0_1, slot0_1._tf:Find("RightTop/Shot/Switch"), function ()
		GetOrAddComponent(slot0_1._tf:Find("RightTop/Film"), typeof(CanvasGroup)).blocksRaycasts = true

		quickPlayAnimation(slot0_1._tf:Find("RightTop"), "anim_dorm3d_photo_StoF")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnAnimSpeed, function ()
		setActive(slot0_1.listAnimSpeed, not isActive(slot0_1.listAnimSpeed))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnZone, function ()
		setActive(slot0_1.listZones, not isActive(slot0_1.listZones))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.zoneMask, function ()
		setActive(slot0_1.listZones, false)
	end)
	onButton(slot0_1, slot0_1.btnAr, function ()
		slot0_1.ARchecker:StartCheck(function (slot0)
			if PLATFORM == PLATFORM_WINDOWSEDITOR then
				slot0 = -1
			end

			originalPrint("AR CODE: " .. slot0)
			slot0_1:emit(Dorm3dPhotoMediator.GO_AR, slot0)
		end)
	end)
	onButton(slot0_1, slot0_1.btnMove, function ()
		slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "SwitchPhotoCamera")

		slot0_1.freeMode = not slot0_1.freeMode

		setActive(slot1_1, slot0_1.freeMode)
		setActive(slot2_1, slot0_1.freeMode)
		setActive(slot0_1.btnMove:Find("Selected"), slot0_1.freeMode)
	end)
	onButton(slot0_1, slot0_1.btnMenuSmall, function ()
		setActive(slot0_1.btnMenuSmall, false)
		setActive(slot0_1.btnMenu, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnMenu:Find("Collapse"), function ()
		setActive(slot0_1.btnMenu, false)
		setActive(slot0_1.btnMenuSmall, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnMenu, function ()
		slot0_1:emit(Dorm3dPhotoMediator.OPEN_SKIN_SELECT_LAYER, slot0_1.groupId, slot0_1.scene.ladyDict[slot0_1.groupId], function (slot0, slot1, slot2)
			slot0_1:OnSwitchSkin(slot0, slot1, slot2)
		end, not slot0_1.scene.room:isPersonalRoom())
	end, SFX_PANEL)

	slot0_1.activePanel = 1
	slot4_1 = {}
	slot4_1[1] = {
		btn = slot0_1.btnAction,
		On = function ()
			slot0_1:UpdateActionPanel()
		end,
		Off = function ()
		end
	}
	slot4_1[2] = {
		btn = slot0_1.btnCamera,
		On = function ()
			slot0_1:UpdateCameraPanel()
		end,
		Off = function ()
		end
	}
	slot4_1[3] = {
		btn = slot0_1.btnLighting,
		On = function ()
			slot0_1:UpdateLightingPanel()
		end,
		Off = function ()
		end
	}

	table.Ipairs(slot4_1, function (slot0_2, slot1_2)
		onToggle(slot0_1, slot1_2.btn, function (slot0)
			if not slot0 then
				return
			end

			table.Ipairs(slot4_1, function (slot0, slot1)
				if slot0 == slot0_2 then
					return
				end

				slot1.Off()
			end)

			slot0_1.activePanel = slot0_2

			slot1_2.On()
		end, SFX_PANEL)
	end);
	(function ()
		triggerToggle(({
			slot0_1.panelAction:Find("Layout/Title/Regular"),
			slot0_1.panelAction:Find("Layout/Title/Special")
		})[1], true)
	end)();
	(function ()
		triggerToggle(({
			slot0_1.panelLightning:Find("Layout/Title/Filter")
		})[1], true)
	end)()

	slot0_1.zoneIndex = 1

	slot0_1:InitData()
	slot0_1:FirstEnterZone()
	triggerToggle(slot4_1[slot0_1.activePanel].btn, true)
	slot0_1:UpdateZoneList()
end

slot0_0.InitData = function(slot0)
	slot0.cameraSettings = Clone(slot0.scene:GetCameraSettings())
	slot0.settingHideCharacter = false
	slot0.settingFaceCamera = true
	slot0.settingFilterIndex = nil
	slot0.settingFilterStrength = 1

	slot0:RefreshData()
end

slot0_0.RefreshData = function(slot0)
	slot2 = slot0.room:GetCameraZones()[slot0.zoneIndex]
	slot0.animID = slot2:GetRegularAnimsByShipId(slot0.groupId)[1]:GetConfigID()

	slot4 = function(slot0, slot1)
		slot0.min = slot1[1]
		slot0.max = slot1[2]
		slot0.value = math.clamp(slot0.value, slot1[1], slot1[2])
	end

	slot4(slot0.cameraSettings.depthOfField.focusDistance, slot2:GetFocusDistanceRange())
	slot4(slot0.cameraSettings.depthOfField.blurRadius, slot2:GetDepthOfFieldBlurRange())
	slot4(slot0.cameraSettings.postExposure, slot2:GetExposureRange())
	slot4(slot0.cameraSettings.contrast, slot2:GetContrastRange())
	slot4(slot0.cameraSettings.saturate, slot2:GetSaturationRange())

	slot0.animSpeeds = slot2:GetAnimSpeeds()
	slot0.animSpeed = 1
end

slot0_0.FirstEnterZone = function(slot0)
	slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "EnterPhotoMode", slot0.room:GetCameraZones()[slot0.zoneIndex], Dorm3dCameraAnim.New({
		configId = slot0.animID
	}):GetStateName())
	slot0:UpdateAnimSpeedPanel()
end

slot0_0.SwitchZone = function(slot0)
	slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "SwitchCameraZone", slot0.room:GetCameraZones()[slot0.zoneIndex], Dorm3dCameraAnim.New({
		configId = slot0.animID
	}):GetStateName())

	if slot0.timerAnim then
		slot0.timerAnim:Stop()

		slot0.timerAnim = nil
	end

	slot0.animPlaying = nil

	slot0:UpdateActionPanel()
	slot0:UpdateCameraPanel()
	slot0:UpdateLightingPanel()
	slot0:UpdateAnimSpeedPanel()
	slot0:SetAllAnimSpeed(slot0.animSpeed)
end

slot0_0.UpdateZoneList = function(slot0_1)
	local slot4, slot5, slot1_1, slot2_1
	slot1_1 = slot0_1.room
	slot1_1 = slot1_1:GetCameraZones()

	slot2_1 = function()
		local slot1, slot2
		slot1 = slot0_1.btnZone
		slot2 = slot1_1[slot0_1.zoneIndex]

		setText(slot1:Find("Text"), slot2:GetName())

		slot1 = slot0_1.listZones
		slot2 = slot0_1.listZones
		slot2 = slot2:Find("List")

		UIItemList.StaticAlign(slot1:Find("List"), slot2:GetChild(0), #slot1_1, function (slot0, slot1, slot2)
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot1 = slot1 + 1

			setText(slot2:Find("Name"), slot1_1[slot1]:GetName())
			setTextColor(slot2:Find("Name"), slot0_1.zoneIndex == slot1 and Color.NewHex("5CCAFF") or Color.NewHex("FFFFFF99"))
			setActive(slot2:Find("Line"), slot1 < #slot1_1)
		end)
	end

	slot2_1()

	slot4 = slot0_1.listZones
	slot5 = slot0_1.listZones
	slot5 = slot5:Find("List")

	UIItemList.StaticAlign(slot4:Find("List"), slot5:GetChild(0), #slot1_1, function (slot0, slot1_2, slot2)
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot1_2 = slot1_2 + 1

		onButton(slot0_1, slot2, function ()
			if slot0_1.zoneIndex == slot1_2 then
				return
			end

			slot0_1.zoneIndex = slot1_2

			slot0_1:RefreshData()
			slot0_1:SwitchZone()
			setActive(slot0_1.listZones, false)
			slot2_1()
		end, SFX_PANEL)
	end)
end

slot2_0 = 0.2

slot0_0.UpdateActionPanel = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1
	if not slot0_1.activeSetting then
		return
	end

	if slot0_1.activePanel ~= slot0_0.PANEL.ACTION then
		return
	end

	slot1_1 = slot0_1.room:GetCameraZones()[slot0_1.zoneIndex]
	slot2_1 = slot1_1:GetRegularAnimsByShipId(slot0_1.groupId)
	slot3_1 = slot0_1.panelAction:Find("Layout/Regular/Scroll/Viewport/Content")
	slot4_1 = slot1_1:GetAllSpecialList(slot0_1.room.id)
	slot5_1 = slot0_1.panelAction:Find("Layout/Special/Scroll/Viewport/Content")

	setActive(slot0_1.panelAction:Find("Layout/Title/Special"), #slot4_1 > 0)

	slot7_1 = function()
		UIItemList.StaticAlign(slot3_1, slot3_1:GetChild(0), #slot2_1, function (slot0, slot1, slot2)
			local slot3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot2_1[slot1 + 1]

			setActive(slot2:Find("Selected"), slot3:GetConfigID() == slot0_1.animID)
			setActive(slot2:Find("Slider"), slot3:GetConfigID() == slot0_1.animID and tobool(slot0_1.timerAnim))
		end)
		UIItemList.StaticAlign(slot5_1, slot5_1:GetChild(0), #slot4_1, function (slot0, slot1, slot2)
			local slot5, slot4_3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot4_3 = slot4_1[slot1 + 1].anims
			slot5 = slot2:Find("Actions")

			UIItemList.StaticAlign(slot5, slot5:GetChild(0), #slot4_3, function (slot0, slot1, slot2)
				local slot3
				if slot0 ~= UIItemList.EventUpdate then
					return
				end

				slot3 = slot4_3[slot1 + 1]

				setActive(slot2:Find("Selected"), slot3:GetConfigID() == slot0_1.animID)
				setActive(slot2:Find("Slider"), slot3:GetConfigID() == slot0_1.animID and tobool(slot0_1.timerAnim))
			end)
		end)
	end

	slot8_1 = function(slot0, slot1_2)
		local slot3, slot5, slot2_2, slot4_2, slot6_2, slot7_2, slot8_2, slot9_2, slot10_2
		if slot0_1.animPlaying then
			return
		end

		slot2_2 = slot0:GetConfigID()

		if slot0_1.animID == slot2_2 then
			return
		end

		slot3 = slot0_1:GetAnimPlayList(slot2_2)
		slot4_2 = Dorm3dCameraAnim.New({
			configId = slot0_1.animID
		}):GetFinishAnimID()
		slot0_1.animID = slot2_2

		slot7_1()
		slot0_1:BlockActionPanel(true)

		slot0_1.animPlaying = true
		slot5 = (table.indexof(slot3, _.detect(slot3, function (slot0)
			return slot0:GetConfigID() == slot4_2
		end)) or 0) + 1
		slot3 = _.rest(slot3, slot5)
		slot6_2 = slot1_2:Find("Slider"):GetComponent(typeof(Slider))

		setActive(slot1_2:Find("Slider"), true)

		slot7_2 = function()
			setActive(slot1_2:Find("Selected"), true)
			setActive(slot1_2:Find("Slider"), false)
			slot0_1:BlockActionPanel(false)

			slot0_1.animPlaying = nil
		end

		if #slot3 == 0 then
			slot7_2()

			return
		end

		slot8_2 = function(slot0, slot1, slot2)
			slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "PlayEnterSceneAnim", slot0:GetEnterSceneAnim(), slot2 ~= slot1, slot0_1.animSpeed)
			slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "PlayEnterExtraItem", slot0:GetEnterExtraItem(), slot0_1.animSpeed)
			slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "HideSceneItem", slot0:GetHideSceneItem())

			slot0_1.cacheSceneAnim = slot0:GetEnterSceneAnim()
			slot0_1.cacheExtraItem = slot0:GetEnterExtraItem()
		end

		slot9_2 = _.reduce(slot3, 0, function (slot0, slot1)
			return slot0 + math.max(slot2_0, slot1:GetAnimTime())
		end)

		if slot0_1.timerAnim then
			slot0_1.timerAnim:Stop()
		end

		slot0_1.animInfo = {
			index = 1,
			passedTime = 0,
			ratio = 0,
			animPlayList = slot3,
			totalTime = slot9_2,
			startStamp = Time.time
		}
		slot0_1.timerAnim = FrameTimer.New(function ()
			local slot0, slot1, slot2, slot4, slot5, slot7, slot8
			slot0 = slot0_1.animInfo
			slot1 = slot0.animPlayList[slot0.index]
			slot2 = math.max(slot2_0, slot1:GetAnimTime())
			slot4 = Time.time
			slot5 = math.min(1, slot0.ratio + (slot4 - slot0.startStamp) * slot0_1.animSpeed / slot2)
			slot6_2.value = (slot0.passedTime + slot2 * slot5) / slot9_2

			if slot5 < 1 then
				return
			end

			slot0.index = slot0.index + 1
			slot0.ratio = 0
			slot0.passedTime = slot0.passedTime + slot2
			slot0.startStamp = slot4
			slot7 = slot1:GetStartPoint()

			if #slot7 > 0 then
				slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "ResetCurrentCharPoint", slot7)
			end

			if slot0.index > #slot0.animPlayList then
				slot7_2()
				slot0_1.timerAnim:Stop()

				slot0_1.timerAnim = nil
				slot0_1.animInfo = nil

				return
			end

			slot8 = slot0.animPlayList[slot0.index]

			slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "PlayCurrentSingleAction", slot8:GetStateName(), nil, 0)
			slot8_2(slot8, slot2_2, slot4_2)
		end, 1, -1)
		slot10_2 = slot0_1.animInfo.animPlayList[1]

		if slot5 == 1 then
			slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "SwitchCurrentAnim", slot10_2:GetStateName())
			onNextTick(function ()
				local slot0, slot1, slot2, slot3, slot4
				if #slot10_2:GetStartPoint() == 0 then
					slot0 = slot1_1:GetWatchCameraName()
				end

				slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "ResetCurrentCharPoint", slot0)
				slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "SyncCurrentInterestTransform")
				slot8_2(slot10_2, slot2_2, slot4_2)

				if slot0_1.freeMode then
					slot1 = slot0_1.scene.cameras[slot0_1.scene.CAMERA.PHOTO_FREE]
					slot2 = slot1:GetComponent(typeof(UnityEngine.CharacterController))
					slot3 = slot1.transform.forward
					slot3.y = 0

					slot3:Normalize()

					slot4 = slot3 * -0.01

					slot2:Move(slot4)
					slot2:Move(-slot4)
				end
			end)
		else
			slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "PlayCurrentSingleAction", slot10_2:GetStateName(), nil, 0)
			slot8_2(slot10_2, slot2_2, slot4_2)
		end

		slot0_1.timerAnim:Start()
	end

	UIItemList.StaticAlign(slot3_1, slot3_1:GetChild(0), #slot2_1, function (slot0, slot1, slot2_2)
		local slot3_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3_2 = slot2_1[slot1 + 1]

		setText(slot2_2:Find("Name"), slot3_2:GetName())
		GetImageSpriteFromAtlasAsync(string.format("Dorm3DPhoto/%s", slot3_2:GetZoneIcon()), "", slot2_2:Find("Icon"))
		setActive(slot2_2:Find("Slider"), false)
		setActive(slot2_2:Find("Selected"), false)
		onButton(slot0_1, slot2_2, function ()
			slot8_1(slot3_2, slot2_2)
		end)
	end)

	slot9_1 = function()
		UIItemList.StaticAlign(slot5_1, slot5_1:GetChild(0), #slot4_1, function (slot0, slot1, slot2)
			local slot5, slot4_3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot4_3 = slot4_1[slot1 + 1].anims
			slot5 = slot2:Find("Actions")

			UIItemList.StaticAlign(slot5, slot5:GetChild(0), #slot4_3, function (slot0, slot1, slot2)
				local slot3
				if slot0 ~= UIItemList.EventUpdate then
					return
				end

				slot3 = slot4_3[slot1 + 1]

				setActive(slot2:Find("Selected"), slot3:GetConfigID() == slot0_1.animID)
				setActive(slot2:Find("Slider"), slot3:GetConfigID() == slot0_1.animID and tobool(slot0_1.timerAnim))
			end)
		end)
	end

	slot10_1 = function()
		UIItemList.StaticAlign(slot5_1, slot5_1:GetChild(0), #slot4_1, function (slot0, slot1, slot2)
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot1 = slot1 + 1

			setActive(slot2:Find("Button/Active"), slot0_1.settingSpecialFurnitureIndex == slot1)
			setActive(slot2:Find("Actions"), slot0_1.settingSpecialFurnitureIndex == slot1)
		end)
		slot9_1()
	end

	slot11_1 = function(slot0_2, slot1)
		local slot2, slot3_2
		slot2 = slot1:Find("Actions")
		slot3_2 = slot0_2.anims

		UIItemList.StaticAlign(slot2, slot2:GetChild(0), #slot3_2, function (slot0, slot1, slot2_3)
			local slot4, slot5, slot6, slot3_3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3_3 = slot3_2[slot1 + 1]
			slot4 = slot1_1:CheckFurnitureIdInZone(slot0_2.furnitureId)
			slot5 = slot0_1.room
			slot6 = slot5
			slot5 = slot5.IsFurnitureSetIn(slot6, slot0_2.furnitureId)
			slot6 = slot4 and slot5

			SetActive(slot2_3:Find("Other"), not slot6)
			SetActive(slot2_3:Find("Name"), slot6)

			if slot6 then
				onButton(slot0_1, slot2_3, function ()
					slot8_1(slot3_3, slot2_3)
				end)
				setText(slot2_3:Find("Name"), slot3_3:GetName())
			else
				removeOnButton(slot2_3)

				if not slot4 then
					warnText = i18n("dorm3d_photo_active_zone", slot3_3:GetZoneName())
				else
					warnText = i18n("dorm3d_furniture_replace_tip")
				end

				setText(slot2_3:Find("Other/Content"), warnText)
			end

			GetImageSpriteFromAtlasAsync(string.format("Dorm3DPhoto/%s", slot3_3:GetZoneIcon()), "", slot2_3:Find("Icon"))
			setActive(slot2_3:Find("Slider"), false)
			setActive(slot2_3:Find("Selected"), false)
		end)
	end

	setActive(slot5_1, #slot4_1 > 0)
	UIItemList.StaticAlign(slot5_1, slot5_1:GetChild(0), #slot4_1, function (slot0, slot1_2, slot2)
		local slot4, slot7, slot3_2, slot5_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot1_2 = slot1_2 + 1
		slot3_2 = slot4_1[slot1_2]
		slot4 = Dorm3dFurniture.New({
			configId = slot3_2.furnitureId
		})
		slot5_2 = tobool(_.detect(slot0_1.room:GetFurnitures(), function (slot0)
			return slot0:GetConfigID() == slot3_2.furnitureId
		end))

		setText(slot2:Find("Button/Name"), slot4:GetName())
		GetImageSpriteFromAtlasAsync(slot4:GetIcon(), "", slot2:Find("Button/Icon"))
		setActive(slot2:Find("Button/Lock"), not slot5_2)
		setActive(slot2:Find("Button/BG"), slot5_2)

		slot7 = nil

		setImageColor(slot2:Find("Button/BG"), (not slot1_1:CheckFurnitureIdInZone(slot3_2.furnitureId) or Color.New(1, 1, 1, 0.8509803921568627)) and Color.New(0.788235294117647, 0.788235294117647, 0.788235294117647, 0.8509803921568627))
		onButton(slot0_1, slot2:Find("Button"), function ()
			if not slot5_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_furniture_locked"))

				return
			end

			if slot0_1.settingSpecialFurnitureIndex == slot1_2 then
				slot0_1.settingSpecialFurnitureIndex = nil
			else
				slot0_1.settingSpecialFurnitureIndex = slot1_2
			end

			slot10_1()
		end)
		slot11_1(slot3_2, slot2)
	end)
	slot10_1()
	slot7_1()
end

slot0_0.BlockActionPanel = function(slot0, slot1)
end

slot0_0.GetAnimPlayList = function(slot0, slot1)
	local slot3, slot5
	slot2 = slot1
	slot3 = {}
	slot4 = 100

	while true do
		slot5 = Dorm3dCameraAnim.New({
			configId = slot2
		})

		if not slot5 then
			return slot3
		end

		table.insert(slot3, 1, slot5)

		if slot5:GetPreAnimID() == 0 then
			return slot3
		end

		assert(slot4 - 1 > 0)
	end
end

slot0_0.UpdateCameraPanel = function(slot0_1)
	local slot4_1, slot5_1
	if not slot0_1.activeSetting then
		return
	end

	if slot0_1.activePanel ~= slot0_0.PANEL.CAMERA then
		return
	end

	(function ()
		local slot0
		slot0 = slot0_1.panelCamera:Find("Layout/DepthOfField/Switch/Toggle")

		triggerToggle(slot0, slot0_1.cameraSettings.depthOfField.enabled)
		onToggle(slot0_1, slot0, function (slot0)
			slot0_1.cameraSettings.depthOfField.enabled = slot0

			setActive(slot0_1.panelCamera:Find("Layout/DepthOfField/DepthOfField"), slot0_1.cameraSettings.depthOfField.enabled)
			slot0_1:RefreshCamera()
		end, SFX_UI_TAG, SFX_UI_CANCEL)
	end)()
	setActive(slot0_1.panelCamera:Find("Layout/DepthOfField/DepthOfField"), slot0_1.cameraSettings.depthOfField.enabled);
	(function ()
		local slot1, slot0_2
		slot0_2 = slot0_1.cameraSettings.depthOfField.focusDistance
		slot1 = slot0_1.panelCamera:Find("Layout/DepthOfField/DepthOfField/FocusDistance/Slider")

		setSlider(slot1, slot0_2.min, slot0_2.max, slot0_2.value)
		onSlider(slot0_1, slot1, function (slot0)
			slot0_2.value = slot0

			slot0_1:RefreshCamera()
		end)
	end)();
	(function ()
		local slot1, slot0_2
		slot0_2 = slot0_1.cameraSettings.depthOfField.blurRadius
		slot1 = slot0_1.panelCamera:Find("Layout/DepthOfField/DepthOfField/BlurRadius/Slider")

		setSlider(slot1, slot0_2.min, slot0_2.max, slot0_2.value)
		onSlider(slot0_1, slot1, function (slot0)
			slot0_2.value = slot0

			slot0_1:RefreshCamera()
		end)
	end)()

	slot4_1 = {
		"PostExposure",
		"Saturation",
		"Contrast"
	}
	slot0_1.paramIndex = slot0_1.paramIndex or 1

	slot5_1 = function()
		table.Ipairs(slot4_1, function (slot0, slot1)
			setActive(slot0_1.panelCamera:Find("Layout/Paramaters/Icons"):GetChild(slot0 - 1):Find("Selected"), slot0 == slot0_1.paramIndex)
			setActive(slot0_1.panelCamera:Find("Layout/Paramaters/" .. slot1), slot0 == slot0_1.paramIndex)
		end)
	end

	table.Ipairs(slot4_1, function (slot0_2, slot1)
		onButton(slot0_1, slot0_1.panelCamera:Find("Layout/Paramaters/Icons"):GetChild(slot0_2 - 1), function ()
			slot0_1.paramIndex = slot0_2

			slot5_1()
		end, SFX_PANEL)
	end)
	slot5_1();
	(function ()
		local slot1, slot0_2, slot2_2
		slot0_2 = slot0_1.cameraSettings.postExposure
		slot1 = slot0_1.panelCamera:Find("Layout/Paramaters/PostExposure/PostExposure/Slider")
		slot2_2 = slot1:Find("Background/Fill")

		onSlider(slot0_1, slot1, function (slot0)
			local slot1, slot3
			slot0_2.value = slot0
			slot1 = (slot0 - slot0_2.min) / (slot0_2.max - slot0_2.min)
			slot3 = math.max(slot1, 0.5)
			slot2_2.anchorMin = Vector2.New(math.min(slot1, 0.5), 0)
			slot2_2.anchorMax = Vector2.New(slot3, 1)
			slot2_2.offsetMin = Vector2.zero
			slot2_2.offsetMax = Vector2.zero

			slot0_1:RefreshCamera()
		end)
		setSlider(slot1, slot0_2.min, slot0_2.max, slot0_2.value)
	end)();
	(function ()
		local slot1, slot0_2, slot2_2
		slot0_2 = slot0_1.cameraSettings.contrast
		slot1 = slot0_1.panelCamera:Find("Layout/Paramaters/Contrast/Contrast/Slider")
		slot2_2 = slot1:Find("Background/Fill")

		onSlider(slot0_1, slot1, function (slot0)
			local slot1, slot3
			slot0_2.value = slot0
			slot1 = (slot0 - slot0_2.min) / (slot0_2.max - slot0_2.min)
			slot3 = math.max(slot1, 0.5)
			slot2_2.anchorMin = Vector2.New(math.min(slot1, 0.5), 0)
			slot2_2.anchorMax = Vector2.New(slot3, 1)
			slot2_2.offsetMin = Vector2.zero
			slot2_2.offsetMax = Vector2.zero

			slot0_1:RefreshCamera()
		end)
		setSlider(slot1, slot0_2.min, slot0_2.max, slot0_2.value)
	end)();
	(function ()
		local slot1, slot0_2, slot2_2
		slot0_2 = slot0_1.cameraSettings.saturate
		slot1 = slot0_1.panelCamera:Find("Layout/Paramaters/Saturation/Saturation/Slider")
		slot2_2 = slot1:Find("Background/Fill")

		onSlider(slot0_1, slot1, function (slot0)
			local slot1, slot3
			slot0_2.value = slot0
			slot1 = (slot0 - slot0_2.min) / (slot0_2.max - slot0_2.min)
			slot3 = math.max(slot1, 0.5)
			slot2_2.anchorMin = Vector2.New(math.min(slot1, 0.5), 0)
			slot2_2.anchorMax = Vector2.New(slot3, 1)
			slot2_2.offsetMin = Vector2.zero
			slot2_2.offsetMax = Vector2.zero

			slot0_1:RefreshCamera()
		end)
		setSlider(slot1, slot0_2.min, slot0_2.max, slot0_2.value)
	end)();
	(function ()
		local slot0
		slot0 = slot0_1.panelCamera:Find("Layout/Other/FaceCamera/Toggle")

		triggerToggle(slot0, slot0_1.settingFaceCamera)
		onToggle(slot0_1, slot0, function (slot0)
			slot0_1.settingFaceCamera = slot0

			slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "EnableCurrentHeadIK", slot0)
		end, SFX_UI_TAG, SFX_UI_CANCEL)
	end)();
	(function ()
		local slot0
		slot0 = slot0_1.panelCamera:Find("Layout/Other/HideCharacter/Toggle")

		triggerToggle(slot0, slot0_1.settingHideCharacter)
		onToggle(slot0_1, slot0, function (slot0)
			slot0_1.settingHideCharacter = slot0

			if slot0 then
				slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "HideCharacterBylayer")
			else
				slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "RevertCharacterBylayer")
			end
		end, SFX_UI_TAG, SFX_UI_CANCEL)
	end)()
end

slot0_0.RefreshCamera = function(slot0)
	slot0.scene:emit(Dorm3dLightingSystem.SET_CAMERA_SETTINGS, slot0.cameraSettings)
end

slot0_0.SetAllAnimSpeed = function(slot0, slot1)
	slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "SetCharacterAnimSpeed", slot1)
	slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "SetSceneAnimSpeed", slot0.cacheSceneAnim, slot1)
	slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "SetExtraAnimSpeed", slot0.cacheExtraItem, slot1)
end

slot0_0.UpdateAnimSpeedPanel = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = function()
		local slot0, slot4
		if not slot0_1.timerAnim then
			return
		end

		slot0 = slot0_1.animInfo
		slot4 = Time.time
		slot0.ratio = math.min(1, slot0.ratio + (slot4 - slot0.startStamp) * slot0_1.animSpeed / math.max(slot2_0, slot0.animPlayList[slot0.index]:GetAnimTime()))
		slot0.startStamp = slot4
	end

	slot2_1 = slot0_1.animSpeeds

	UIItemList.StaticAlign(slot0_1.listAnimSpeed, slot0_1.listAnimSpeed:GetChild(0), #slot2_1, function (slot0, slot1, slot2)
		local slot3_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot1 = #slot2_1 - slot1
		slot3_2 = slot2_1[slot1]

		setText(slot2:Find("Name"), slot3_2)
		setText(slot2:Find("Selected"), slot3_2)
		setActive(slot2:Find("Line"), slot1 ~= #slot2_1)
		onButton(slot0_1, slot2, function ()
			if slot0_1.animSpeed == slot3_2 then
				return
			end

			slot1_1()

			slot0_1.animSpeed = slot3_2

			slot0_1:SetAllAnimSpeed(slot3_2)
			slot0_1:UpdateAnimSpeedPanel()
		end, SFX_PANEL)
	end)
	onButton(slot0_1, slot0_1.btnFreeze, function ()
		local slot0
		slot0 = 0

		if slot0_1.animSpeed ~= 0 then
			slot0_1.lastAnimSpeed = slot0_1.animSpeed
		else
			slot0 = slot0_1.lastAnimSpeed or 1
			slot0_1.lastAnimSpeed = nil
		end

		slot1_1()

		slot0_1.animSpeed = slot0

		slot0_1:SetAllAnimSpeed(slot0)
		slot0_1:UpdateAnimSpeedPanel()
	end, SFX_PANEL)
	UIItemList.StaticAlign(slot0_1.listAnimSpeed, slot0_1.listAnimSpeed:GetChild(0), #slot2_1, function (slot0, slot1, slot2)
		local slot3
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot2_1[#slot2_1 - slot1]

		setActive(slot2:Find("Name"), slot0_1.animSpeed ~= slot3)
		setActive(slot2:Find("Selected"), slot0_1.animSpeed == slot3)
	end)
	setActive(slot0_1.btnFreeze:Find("Icon"), slot0_1.animSpeed ~= 0)
	setActive(slot0_1.btnFreeze:Find("Selected"), slot0_1.animSpeed == 0)
	setText(slot0_1.textAnimSpeed, i18n("dorm3d_photo_animspeed", string.format("%.1f", slot0_1.animSpeed)))
end

slot0_0.UpdateLightingPanel = function(slot0_1)
	local slot1_1, slot2_1
	if not slot0_1.activeSetting then
		return
	end

	if slot0_1.activePanel ~= slot0_0.PANEL.LIGHTING then
		return
	end

	slot1_1 = {}

	for slot5, slot6 in ipairs(pg.dorm3d_camera_volume_template.all) do
		table.insert(slot1_1, slot6)
	end

	table.sort(slot1_1, function (slot0, slot1)
		return slot0 < slot1
	end)

	slot2_1 = function()
		if not slot0_1.settingFilterIndex then
			slot0_1.scene:emit(Dorm3dLightingSystem.REVERT_VOLUME_PROFILE)

			return
		end

		slot0_1.scene:emit(Dorm3dLightingSystem.SET_VOLUME_PROFILE, pg.dorm3d_camera_volume_template[slot1_1[slot0_1.settingFilterIndex]].volume, slot0_1.settingFilterStrength)
	end

	UIItemList.StaticAlign(slot0_1.panelLightning:Find("Layout/Filter/List"), slot0_1.panelLightning:Find("Layout/Filter/List"):GetChild(0), #slot1_1, function (slot0, slot1_2, slot2_2)
		local slot3, slot4_2, slot5_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot1_2 = slot1_2 + 1
		slot3 = pg.dorm3d_camera_volume_template[slot1_1[slot1_2]]

		setText(slot2_2:Find("Name"), slot3.name)

		slot3.icon = ""

		if slot3.icon ~= "" then
			GetImageSpriteFromAtlasAsync(string.format("Dorm3DPhoto/%s", slot3.icon), "", slot2_2:Find("BG"))
		end

		if slot0_1.settingFilterIndex == slot1_2 then
			setActive(slot2_2:Find("Selected"), true)
		else
			setActive(slot2_2:Find("Selected"), false)
		end

		slot4_2, slot5_2 = ApartmentProxy.CheckUnlockConfig(slot3.unlock)

		setActive(slot2_2:Find("lock"), not slot4_2)

		if not slot4_2 then
			setText(slot2_2:Find("lock/Image/Text"), slot3.unlock_text)
		end

		onButton(slot0_1, slot2_2, function ()
			local slot0
			if not slot4_2 then
				pg.TipsMgr.GetInstance():ShowTips(slot5_2)

				return
			end

			slot0 = slot0_1.settingFilterIndex

			if slot0_1.settingFilterIndex ~= slot1_2 then
				slot0_1.settingFilterIndex = slot1_2
			else
				slot0_1.settingFilterIndex = nil
			end

			slot2_1()

			if slot0 then
				setActive(slot0_1.panelLightning:Find("Layout/Filter/List"):GetChild(slot0 - 1):Find("Selected"), false)
			end

			if slot0_1.settingFilterIndex == slot1_2 then
				setActive(slot2_2:Find("Selected"), true)
			end
		end, SFX_PANEL)
	end)
	setActive(slot0_1.panelLightning:Find("Layout/Filter/Slider"), false)
end

slot0_0.OnSwitchSkin = function(slot0_1, slot1_1, slot2_1, slot3_1)
	seriesAsync({
		function (slot0)
			if slot0_1.settingHideCharacter then
				slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "RevertCharacterBylayer")
			end

			slot1_1:SwitchCharacterSkin(slot2_1, slot3_1, slot0)
		end,
		function (slot0)
			local slot1, slot2, slot3, slot7
			setActive(slot1_1.ladySafeCollider, true)

			if not slot0_1.animInfo then
				return slot0()
			end

			slot1 = slot0_1.animInfo

			for slot5 = #slot1.animPlayList, 1, -1 do
				slot7 = slot1.animPlayList[slot5]:GetStartPoint()

				if #slot7 > 0 then
					slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "ResetCurrentCharPoint", slot7)

					break
				end

				if slot5 == 1 then
					slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "ResetCurrentCharPoint", slot0_1.room:GetCameraZones()[slot0_1.zoneIndex]:GetWatchCameraName())
				end
			end

			slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "SyncCurrentInterestTransform")

			slot2 = slot1.animPlayList[#slot1.animPlayList]
			slot3 = slot2:GetAnimTime()

			slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "PlayCurrentSingleAction", slot2:GetStateName())
			slot0_1.scene.ladyDict[slot2_1].ladyAnimator:Update(slot3)
			slot0_1.timerAnim:Stop()

			slot0_1.timerAnim = nil
			slot0_1.animInfo = nil
			slot0_1.animPlaying = nil

			slot0()
		end,
		function ()
			slot0_1:UpdateActionPanel()

			if slot0_1.settingHideCharacter then
				slot0_1.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "HideCharacterBylayer")
			end
		end
	})
end

slot0_0.SetMute = function(slot0)
	if slot0 then
		pg.CriMgr.GetInstance():MuteAllVolume()
	else
		pg.CriMgr.GetInstance():ResetAllVolume()
	end
end

slot0_0.willExit = function(slot0)
	slot0.loader:Clear()

	if slot0.timerAnim then
		slot0.timerAnim:Stop()

		slot0.timerAnim = nil
	end

	if slot0.animSpeed ~= 1 then
		slot0:SetAllAnimSpeed(1)
	end

	if slot0.settingHideCharacter then
		slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "RevertCharacterBylayer")
	end

	if not slot0.settingFaceCamera then
		slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "EnableCurrentHeadIK", true)
	end

	slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "ResetSceneItemAnimators")
	slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "ResetCharacterExtraItem")
	slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "ResetTempHideSceneItems")
	slot0.scene:emit(Dorm3dLightingSystem.REVERT_CHARACTER_LIGHT)
	slot0.scene:emit(Dorm3dLightingSystem.REVERT_VOLUME_PROFILE)
	slot0.scene:emit(Dorm3dLightingSystem.REVERT_CAMERA_SETTINGS)
	slot0.scene:emit(Dorm3dRoomTemplateScene.PHOTO_CALL, "ExitPhotoMode")
end

slot0_0.SetPhotoCameraSliderValue = function(slot0, slot1)
	setSlider(slot0.normalPanel:Find("Zoom/Slider"), 0, 1, slot1)
end

slot0_0.SetPhotoStickDelta = function(slot0, slot1)
	slot1 = slot1 * 0.5
	slot2 = slot0._tf:Find("Center/Stick")

	setAnchoredPosition(slot2:Find("Handler"), Vector2.New(slot2.rect.height * slot1.x, slot2.rect.width * slot1.y))
end

return slot0_0
