local slot0_0, slot1_0
slot0_0 = class("Dorm3dPhotoARLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dARPhotoUI"
end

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
	slot0.btnZone = slot0._tf:Find("Center/Zone")
	slot0.btnAr = slot0._tf:Find("Center/Ar")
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
	setText(slot0.panelLightning:Find("Layout/Title/Lighting/Name"), i18n("dorm3d_photo_lighting"))
	setText(slot0.panelLightning:Find("Layout/Title/Lighting/Selected"), i18n("dorm3d_photo_lighting"))
	setText(slot0.panelLightning:Find("Layout/Title/Filter/Name"), i18n("dorm3d_photo_filter"))
	setText(slot0.panelLightning:Find("Layout/Title/Filter/Selected"), i18n("dorm3d_photo_filter"))
	setText(slot0.panelLightning:Find("Layout/Lighting/Strength/Name"), i18n("dorm3d_photo_strength"))
	setText(slot0.panelAction:Find("Layout/Title/Regular/Name"), i18n("dorm3d_photo_regular_anim"))
	setText(slot0.panelAction:Find("Layout/Title/Regular/Selected"), i18n("dorm3d_photo_regular_anim"))
	setText(slot0.panelAction:Find("Layout/Title/Special/Name"), i18n("dorm3d_photo_special_anim"))
	setText(slot0.panelAction:Find("Layout/Title/Special/Selected"), i18n("dorm3d_photo_special_anim"))

	slot0.stopRecBtn = slot0._tf:Find("stopRec")
	slot0.videoTipPanel = slot0._tf:Find("videoTipPanel")

	setActive(slot0.videoTipPanel, false)
end

slot0_0.SetSceneRoot = function(slot0, slot1)
	slot0.scene = slot1
end

slot0_0.SetRoom = function(slot0, slot1)
	slot0.room = getProxy(ApartmentProxy):getRoom(slot1)
end

slot0_0.SetGroupId = function(slot0, slot1)
	slot0.groupId = slot1
end

slot0_0.SetARLite = function(slot0, slot1)
	slot0.ARState = slot1
	slot0.ARCheck = table.contains({
		5,
		6,
		7
	}, slot1)

	if GraphApiHelper.IsUsingVulkan() then
		slot0.ARCheck = false
	end

	if slot0.ARCheck then
		slot0.mainCamera = GameObject.Find("AR/XR Origin/Camera Offset/Main Camera"):GetComponent(typeof(Camera))
	else
		slot0.mainCamera = GameObject.Find("FakeAR/Main Camera"):GetComponent(typeof(Camera))
	end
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
	local slot1, slot4, slot3_1
	setActive(slot0_1._tf:Find("Center/Normal/Back"), false)
	onButton(slot0_1, slot0_1._tf:Find("Center/Normal/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)

	slot1 = slot0_1.normalPanel:Find("Zoom/Slider")

	setSlider(slot1, 0, 1, 0)
	onSlider(slot0_1, slot1, function (slot0)
		slot0_1:emit(Dorm3dPhotoARMediator.SCENE_CALL, "SetPinchValue", (1 - slot0) * 0.5 + 0.5)
	end)

	slot0_1.activeSetting = false

	onButton(slot0_1, slot0_1._tf:Find("Center/Normal/Settings"), function ()
		slot0_1.activeSetting = true

		quickPlayAnimation(slot0_1._tf:Find("Center"), "anim_dorm3d_photo_normal_out")
		slot0_1:emit(Dorm3dPhotoARMediator.ACTIVE_AR_UI, false)
		slot0_1:UpdateActionPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Center/Settings/Back"), function ()
		slot0_1.activeSetting = false

		quickPlayAnimation(slot0_1._tf:Find("Center"), "anim_dorm3d_photo_normal_in")
		slot0_1:emit(Dorm3dPhotoARMediator.ACTIVE_AR_UI, true)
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
		slot0_1:emit(Dorm3dPhotoARMediator.SCENE_CALL, "ResetPhotoCameraPosition")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnFilm, function ()
		local slot0_2
		slot0_2 = function(slot0)
			setActive(slot0_1.centerPanel, slot0)

			slot0_1._tf:Find("RightTop"):GetComponent("CanvasGroup").alpha = slot0 and 1 or 0

			slot0_1:emit(Dorm3dPhotoARMediator.ACTIVE_AR_UI, slot0)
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

			slot0_1:emit(Dorm3dPhotoARMediator.ACTIVE_AR_UI, slot0)
		end

		if not LeanTween.isTweening(go(slot0_1.stopRecBtn)) then
			LeanTween.moveX(slot0_1.stopRecBtn, slot0_1.stopRecBtn.rect.width, 0.15):setOnComplete(System.Action(function ()
				setActive(slot0_1.stopRecBtn, false)
				seriesAsync({
					function (slot0)
						YSNormalTool.RecordTool.StopRecording(slot0_2)
						slot1_2(true)
						slot0_0.SetMute(false)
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

	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("RightTop/Shot/Shot"), function ()
		local slot0, slot4, slot5, slot1_2, slot2_2
		slot0 = function(slot0)
			setActive(slot0_1.centerPanel, slot0)
			setActive(slot0_1._tf:Find("RightTop"), slot0)

			if SettingsConst.GetConfigSettingsActivate(SettingsConst.ShowTouchEffect) then
				setActive(pg.UIMgr.GetInstance().OverlayEffect, slot0)
			end
		end

		slot1_2 = function(slot0)
			warning("截图结果：" .. tostring(slot0))
		end

		slot2_2 = function(slot0, slot1)
			local slot8
			slot0_1:emit(Dorm3dPhotoARMediator.SHARE_PANEL, slot1, slot0)

			slot8 = slot0_1.room:GetConfigID()

			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataCamera(slot0_1.groupId, 3, slot8, Dorm3dCameraAnim.New({
				configId = slot0_1.animID
			}):GetStateName()))
		end

		slot4, slot5 = Dorm3dHxHelper.GetHolyLightScreenShotInfo(slot0_1.contextData.holyLightRoot)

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
		slot0_1:emit(Dorm3dPhotoMediator.GO_AR)
	end)

	slot0_1.activePanel = 1
	slot3_1 = {}
	slot3_1[1] = {
		btn = slot0_1.btnAction,
		On = function ()
			slot0_1:UpdateActionPanel()
		end,
		Off = function ()
		end
	}
	slot3_1[2] = {
		btn = slot0_1.btnCamera,
		On = function ()
		end,
		Off = function ()
		end
	}
	slot3_1[3] = {
		btn = slot0_1.btnLighting,
		On = function ()
		end,
		Off = function ()
		end
	}

	table.Ipairs(slot3_1, function (slot0_2, slot1_2)
		onToggle(slot0_1, slot1_2.btn, function (slot0)
			if not slot0 then
				return
			end

			table.Ipairs(slot3_1, function (slot0, slot1)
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
			slot0_1.panelAction:Find("Layout/Title/Regular")
		})[1], true)
	end)();
	(function ()
		triggerToggle(({
			slot0_1.panelLightning:Find("Layout/Title/Lighting")
		})[1], true)
	end)()
	slot0_1:InitData()
	triggerToggle(slot3_1[slot0_1.activePanel].btn, true)
	slot0_1:emit(Dorm3dPhotoARMediator.AR_PHOTO_INITED)
end

slot0_0.InitData = function(slot0)
	slot0:RefreshData()
end

slot0_0.RefreshData = function(slot0)
	slot0.animID = slot0.room:getAllARAnimationListByShip(slot0.groupId)[1]:GetConfigID()
	slot0.animSpeed = 1
end

slot1_0 = 0.2

slot0_0.UpdateActionPanel = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1
	if not slot0_1.activeSetting then
		return
	end

	if slot0_1.activePanel ~= slot0_0.PANEL.ACTION then
		return
	end

	slot1_1 = slot0_1.room
	slot1_1 = slot1_1:getAllARAnimationListByShip(slot0_1.groupId)
	slot2_1 = slot0_1.panelAction
	slot2_1 = slot2_1:Find("Layout/Regular/Scroll/Viewport/Content")

	slot3_1 = function()
		local slot2
		slot2 = slot2_1

		UIItemList.StaticAlign(slot2_1, slot2:GetChild(0), #slot1_1, function (slot0, slot1, slot2)
			local slot3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot1_1[slot1 + 1]

			setActive(slot2:Find("Selected"), slot3:GetConfigID() == slot0_1.animID)
			setActive(slot2:Find("Slider"), slot3:GetConfigID() == slot0_1.animID and tobool(slot0_1.timerAnim))
		end)
	end

	slot4_1 = function(slot0, slot1_2)
		local slot2, slot3, slot5, slot9, slot10, slot4_2, slot6_2, slot7_2, slot8_2
		if slot0_1.animPlaying then
			return
		end

		slot2 = slot0:GetConfigID()

		if slot0_1.animID == slot2 then
			return
		end

		slot3 = slot0_1:GetAnimPlayList(slot2)
		slot4_2 = Dorm3dCameraAnim.New({
			configId = slot0_1.animID
		}):GetFinishAnimID()
		slot0_1.animID = slot2

		slot3_1()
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

		slot8_2 = _.reduce(slot3, 0, function (slot0, slot1)
			return slot0 + math.max(slot1_0, slot1:GetAnimTime())
		end)

		if slot0_1.timerAnim then
			slot0_1.timerAnim:Stop()
		end

		slot0_1.animInfo = {
			index = 1,
			passedTime = 0,
			ratio = 0,
			animPlayList = slot3,
			totalTime = slot8_2,
			startStamp = Time.time
		}
		slot0_1.timerAnim = FrameTimer.New(function ()
			local slot0, slot2, slot4, slot5
			slot0 = slot0_1.animInfo
			slot2 = math.max(slot1_0, slot0.animPlayList[slot0.index]:GetAnimTime())
			slot4 = Time.time
			slot5 = math.min(1, slot0.ratio + (slot4 - slot0.startStamp) * slot0_1.animSpeed / slot2)
			slot6_2.value = (slot0.passedTime + slot2 * slot5) / slot8_2

			if slot5 < 1 then
				return
			end

			slot0.index = slot0.index + 1
			slot0.ratio = 0
			slot0.passedTime = slot0.passedTime + slot2
			slot0.startStamp = slot4

			warning(slot0.startStamp)

			if slot0.index > #slot0.animPlayList then
				slot7_2()
				slot0_1.timerAnim:Stop()

				slot0_1.timerAnim = nil
				slot0_1.animInfo = nil

				return
			end

			slot0_1:emit(Dorm3dPhotoARMediator.SCENE_CALL, "PlaySingleAction", slot0.animPlayList[slot0.index]:GetStateName())
		end, 1, -1)
		slot9 = slot0_1.animInfo.animPlayList[1]

		if slot5 == 1 then
			slot10 = slot0_1

			slot10:emit(Dorm3dPhotoARMediator.SCENE_CALL, "SwitchAnim", slot9:GetStateName())
			onNextTick(function ()
				slot0_1:emit(Dorm3dPhotoARMediator.SCENE_CALL, "ResetCharPos")
			end)
		else
			slot0_1:emit(Dorm3dPhotoARMediator.SCENE_CALL, "PlaySingleAction", slot9:GetStateName())
		end

		slot0_1.timerAnim:Start()
	end

	UIItemList.StaticAlign(slot2_1, slot2_1:GetChild(0), #slot1_1, function (slot0, slot1, slot2_2)
		local slot3_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3_2 = slot1_1[slot1 + 1]

		setText(slot2_2:Find("Name"), slot3_2:GetName())
		GetImageSpriteFromAtlasAsync(string.format("Dorm3DPhoto/%s", slot3_2:GetZoneIcon()), "", slot2_2:Find("Icon"))
		setActive(slot2_2:Find("Slider"), false)
		setActive(slot2_2:Find("Selected"), false)
		onButton(slot0_1, slot2_2, function ()
			slot4_1(slot3_2, slot2_2)
		end)
	end)
	slot3_1()
end

slot0_0.BlockActionPanel = function(slot0, slot1)
end

slot0_0.SetPhotoUIActive = function(slot0, slot1)
	setActive(slot0._tf:Find("RightTop"), slot1)
	setActive(slot0._tf:Find("Center"), slot1)
end

slot0_0.GetAnimPlayList = function(slot0, slot1)
	local slot3, slot4
	slot2 = slot1
	slot3 = {}

	while true do
		slot4 = Dorm3dCameraAnim.New({
			configId = slot2
		})

		if not slot4 then
			return slot3
		end

		table.insert(slot3, 1, slot4)

		if slot4:GetPreAnimID() == 0 then
			return slot3
		end
	end
end

slot0_0.SetMute = function(slot0)
	if slot0 then
		pg.CriMgr.GetInstance():MuteAllVolume()
	else
		pg.CriMgr.GetInstance():ResetAllVolume()
	end
end

slot0_0.willExit = function(slot0)
	if slot0.timerAnim then
		slot0.timerAnim:Stop()

		slot0.timerAnim = nil
	end

	if slot0.filmTimer then
		slot0.filmTimer:Stop()

		slot0.filmTimer = nil
	end
end

slot0_0.SetCamaraPinchSliderValue = function(slot0, slot1)
	setSlider(slot0.normalPanel:Find("Zoom/Slider"), 0, 1, 1 - (slot1 - 0.5) / 0.5)
end

slot0_0.ShowPhotoImage = function(slot0, slot1)
	local slot2
	slot2 = slot1 and 1 or 0
	slot0.normalPanel:GetComponent("CanvasGroup").alpha = slot2
	slot0._tf:Find("RightTop"):GetComponent("CanvasGroup").alpha = slot2
end

return slot0_0
