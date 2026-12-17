local slot0_0
slot0_0 = class("IslandPhotoMainPage", import("...base.IslandBasePage"))

slot0_0.getUIName = function(slot0)
	return "IslandMainPhotoUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.centerPanel = slot0._tf:Find("Center")
	slot0.normalPanel = slot0._tf:Find("Center/Normal")

	setActive(slot0.normalPanel, true)

	slot0.btnHideUI = slot0._tf:Find("Center/HideUI")
	slot0.btnReset = slot0._tf:Find("Center/Reset")
	slot0.btnFreeze = slot0._tf:Find("Center/Freeze")
	slot0.RightTopTf = slot0._tf:Find("RightTop")
	slot0.FilmTf = slot0._tf:Find("RightTop/Film")
	slot0.ShotTf = slot0._tf:Find("RightTop/Shot")
	slot0.btnFilm = slot0._tf:Find("RightTop/Film/Film")
	slot0.filmTime = slot0._tf:Find("RightTop/FilmTime")

	setActive(slot0.filmTime, false)

	slot0.btnShoot = slot0._tf:Find("RightTop/Shot/Shot")
	slot0.hideuiMask = slot0._tf:Find("Mask")

	setActive(slot0.hideuiMask, false)

	slot0.ysScreenShoter = slot0._tf:Find("Shoter"):GetComponent(typeof(YSTool.YSScreenShoter))
	slot0.stopRecTf = slot0._tf:Find("stopRec")
	slot0.stopRecBtn = slot0._tf:Find("stopRec/stopRec")
	slot0.videoTipPanel = slot0._tf:Find("videoTipPanel")

	setActive(slot0.videoTipPanel, false)

	slot0.photoModel = slot0._tf:Find("Center/photoModel")
	slot0.unselectBgTF = slot0.photoModel:Find("un_select_bg")
	slot0.select_bgTF = slot0.photoModel:Find("select_bg")
	slot0.firstModelTF = slot0.photoModel:Find("first")
	slot1 = slot0.photoModel
	slot0.thirdModelTF = slot1:Find("third")
	slot0.mainCamera = IslandCameraMgr.instance._mainCamera
	slot0.takeModelTFDic = {
		[IslandConst.TakePhotoModel.First] = slot0.firstModelTF,
		[IslandConst.TakePhotoModel.Third] = slot0.thirdModelTF
	}
	slot0.sliderZoom = slot0.normalPanel:Find("Zoom/Slider")
	slot0.fpsCamera = IslandCameraMgr.instance:GetVirtualCamera(IslandConst.FIRST_PERSON_TAKE_PHOTO_CAMERA_NAME)
	slot0.tpsCamera = IslandCameraMgr.instance:GetVirtualCamera(IslandConst.Third_PERSON_TAKE_PHOTO_CAMERA_NAME)
	slot0.fpsHeight = pg.island_set.island_photohight_FPS.key_value_varchar
	slot0.tpsHeight = pg.island_set.island_photohight_TPS.key_value_varchar
end

slot0_0.AddListeners = function(slot0)
end

slot0_0.RemoveListeners = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Center/Normal/Back/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_help_photo.tip
		})
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Center/Normal/Back"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	setActive(slot0_1.ShotTf, true)
	setActive(slot0_1.FilmTf, false)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("RightTop/Shot/Switch"), function ()
		setActive(slot0_1.ShotTf, false)
		setActive(slot0_1.FilmTf, true)
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("RightTop/Film/Switch"), function ()
		setActive(slot0_1.ShotTf, true)
		setActive(slot0_1.FilmTf, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnShoot, function ()
		local slot0, slot2
		slot0 = function(slot0)
			setActive(slot0_1.centerPanel, slot0)
			setActive(slot0_1._tf:Find("RightTop"), slot0)

			if SettingsConst.GetConfigSettingsActivate(SettingsConst.ShowTouchEffect) then
				setActive(pg.UIMgr.GetInstance().OverlayEffect, slot0)
			end
		end

		slot2 = pg.GameTrackerMgr.GetInstance()

		slot2:Record(GameTrackerBuilder.BuildIslandTakeThoto(2))
		BLHX.Rendering.HotUpdate.ScreenShooterPass.TakePhoto(slot0_1.mainCamera, function (slot0)
			warning("截图结果：" .. tostring(true))
			slot0_1:OpenPage(IslandPhotoSharePage, Tex2DExtension.EncodeToJPG(slot0), slot0)
			IslandTaskHelper.UpdateClientTaskProgress(IslandTaskTargetType.TAKE_PHOTO, 0)
			IslandAchievementHelper.OnTakePhoto(0)
		end)
	end, SFX_PANEL)

	slot3 = slot0_1.photoModel

	onButton(slot0_1, slot3:Find("left_btn"), function ()
		slot0_1:LeftSelectBtnHandle()
	end, SFX_PANEL)

	slot3 = slot0_1.select_bgTF

	onButton(slot0_1, slot3:Find("left_btn"), function ()
		slot0_1:RightSelectBtnHandle()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.firstModelTF, function ()
		slot0_1:ChangeTakePhotoModel(IslandConst.TakePhotoModel.First)
		slot0_1:RightSelectBtnHandle()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.thirdModelTF, function ()
		slot0_1:ChangeTakePhotoModel(IslandConst.TakePhotoModel.Third)
		slot0_1:RightSelectBtnHandle()
	end, SFX_PANEL)
	onSlider(slot0_1, slot0_1.sliderZoom, function (slot0)
		slot0_1:ChangeSliderValue(slot0)
	end)

	slot0_1.hideUI = false

	onButton(slot0_1, slot0_1.btnHideUI, function ()
		if slot0_1.hideUI then
			return
		end

		setActive(slot0_1.hideuiMask, true)
		setActive(slot0_1.centerPanel, false)

		slot0_1.RightTopTf:GetComponent("CanvasGroup").alpha = 0
		slot0_1.RightTopTf:GetComponent("CanvasGroup").blocksRaycasts = false
		slot0_1.hideUI = true

		slot0_1:emitCore(ISLAND_EVT.SetOpMoveBtnActve, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnReset, function ()
		local slot0
		slot0 = nil

		if slot0_1.takePhotoModel == 2 then
			slot0 = (slot0_1.fpsHeight[1] - slot0_1.fpsHeight[2]) / (slot0_1.fpsHeight[3] - slot0_1.fpsHeight[2])
		else
			slot0 = (slot0_1.tpsHeight[1] - slot0_1.tpsHeight[2]) / (slot0_1.tpsHeight[3] - slot0_1.tpsHeight[2])

			slot0_1:emitCore(ISLAND_EVT.Change_TakePhoto_Model, slot0_1.takePhotoModel)
		end

		setSlider(slot0_1.sliderZoom, 0, 1, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.hideuiMask, function ()
		if not slot0_1.hideUI then
			return
		end

		setActive(slot0_1.centerPanel, true)
		setActive(slot0_1.hideuiMask, false)

		slot0_1.RightTopTf:GetComponent("CanvasGroup").alpha = 1
		slot0_1.RightTopTf:GetComponent("CanvasGroup").blocksRaycasts = true
		slot0_1.hideUI = false

		slot0_1:emitCore(ISLAND_EVT.SetOpMoveBtnActve, true)
	end)

	slot0_1.recordState = false

	onButton(slot0_1, slot0_1.btnFilm, function ()
		local slot0_2
		slot0_2 = pg.GameTrackerMgr.GetInstance()

		slot0_2:Record(GameTrackerBuilder.BuildIslandTakeThoto(3))

		slot0_2 = function(slot0)
			setActive(slot0_1.centerPanel, slot0)

			slot0_1._tf:Find("RightTop"):GetComponent("CanvasGroup").alpha = slot0 and 1 or 0

			slot0_1:emitCore(ISLAND_EVT.SetOpMoveBtnActve, slot0, true)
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
				local slot0
				setActive(slot0_1.stopRecTf, true)

				slot0 = LeanTween.moveX(slot0_1.stopRecBtn, 0, 0.15)

				slot0:setOnComplete(System.Action(function ()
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
					local slot1, slot2
					slot0_2(false)

					slot1 = PlayerPrefs.GetInt("hadShowForVideoTipDorm", 0)

					if not slot1 or slot1 <= 0 then
						PlayerPrefs.SetInt("hadShowForVideoTipDorm", 1)

						slot2 = slot0_1.videoTipPanel
						slot2 = slot2:Find("Text")
						slot2:GetComponent("Text").text = i18n("word_take_video_tip")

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
		local slot2, slot0_2, slot1_2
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
			slot2 = LeanTween.moveX(slot0_1.stopRecBtn, slot0_1.stopRecBtn.rect.width, 0.15)

			slot2:setOnComplete(System.Action(function ()
				setActive(slot0_1.stopRecTf, false)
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
	setActive(slot0_1.stopRecTf, false)
end

slot0_0.ChangeSliderValue = function(slot0, slot1)
	local slot2
	slot2, slot3 = nil

	if slot0.takePhotoModel == 2 then
		slot2 = slot0.fpsCamera.gameObject:GetComponent(typeof(CameraPovLook))
		slot3 = slot1 * (slot0.fpsHeight[3] - slot0.fpsHeight[2]) + slot0.fpsHeight[2]
	else
		slot2 = slot0.tpsCamera.gameObject:GetComponent(typeof(CameraPovLook))

		slot0:emitCore(ISLAND_EVT.Change_Photo_Height, slot0.takePhotoModel, slot1 * (slot0.tpsHeight[3] - slot0.tpsHeight[2]) + slot0.tpsHeight[2])
	end

	slot2:SetTargetOffsetY(slot3)
end

slot0_0.RightSelectBtnHandle = function(slot0)
	setActive(slot0.unselectBgTF, true)
	setActive(slot0.select_bgTF, false)

	slot4 = "left_btn"

	setActive(slot0.photoModel:Find(slot4), true)

	for slot4, slot5 in pairs(slot0.takeModelTFDic) do
		if slot0.takePhotoModel == slot4 then
			setActive(slot5:Find("select"), true)
			setActive(slot5:Find("unSelect"), false)
			setActive(slot5, true)
			setAnchoredPosition(slot5, {
				x = 0
			})
		else
			setActive(slot5:Find("unSelect"), true)
			setActive(slot5:Find("select"), false)
			setActive(slot5, false)
		end
	end
end

slot0_0.LeftSelectBtnHandle = function(slot0)
	setActive(slot0.unselectBgTF, false)
	setActive(slot0.select_bgTF, true)
	setActive(slot0.photoModel:Find("left_btn"), false)

	slot1 = 1

	for slot5, slot6 in pairs(slot0.takeModelTFDic) do
		setActive(slot6, true)

		if slot0.takePhotoModel == slot5 then
			setAnchoredPosition(slot6, {
				x = 0
			})
		else
			setAnchoredPosition(slot6, {
				x = -66 * slot1
			})

			slot1 = slot1 + 1
		end
	end
end

slot0_0.ChangeTakePhotoModel = function(slot0, slot1)
	local slot3
	if slot0.takePhotoModel == slot1 then
		return
	end

	if slot0.takePhotoModel then
		slot2 = slot0.takeModelTFDic[slot0.takePhotoModel]

		setActive(slot2:Find("select"), false)
		setActive(slot2:Find("unSelect"), true)
	end

	slot0.takePhotoModel = slot1
	slot2 = slot0.takeModelTFDic[slot0.takePhotoModel]

	setActive(slot2:Find("select"), true)
	setActive(slot2:Find("unSelect"), false)

	slot3, slot4 = nil

	if slot0.takePhotoModel == 2 then
		slot3 = slot0.fpsCamera.gameObject:GetComponent(typeof(CameraPovZoom))
		slot4 = (slot0.fpsHeight[1] - slot0.fpsHeight[2]) / (slot0.fpsHeight[3] - slot0.fpsHeight[2])
	else
		slot3 = slot0.tpsCamera.gameObject:GetComponent(typeof(CameraPovZoom))
		slot4 = (slot0.tpsHeight[1] - slot0.tpsHeight[2]) / (slot0.tpsHeight[3] - slot0.tpsHeight[2])
	end

	setSlider(slot0.sliderZoom, 0, 1, slot4)
	slot3:SetCurrentZoom(50)
	slot0:emitCore(ISLAND_EVT.Change_TakePhoto_Model, slot0.takePhotoModel)
end

slot0_0.OnShow = function(slot0)
	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandTakeThoto(1))
	slot0:ChangeTakePhotoModel(IslandConst.TakePhotoModel.First)
	slot0:RightSelectBtnHandle()
end

slot0_0.OnDisable = function(slot0)
	slot0:OnHide()
end

slot0_0.OnHide = function(slot0)
	if slot0.recordState then
		triggerButton(slot0.btnFilm)

		return
	end
end

slot0_0.OnExit = function(slot0)
	local slot1
	slot1 = slot0.islandScene.sceneMgr:IsAllPageClose()
	slot0.takePhotoModel = nil

	slot0:emitCore(ISLAND_EVT.Change_TakePhoto_Model, IslandConst.TakePhotoModel.None, slot1)
end

slot0_0.SetMute = function(slot0)
	if slot0 then
		pg.CriMgr.GetInstance():MuteAllVolume()
	else
		pg.CriMgr.GetInstance():ResetAllVolume()
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
