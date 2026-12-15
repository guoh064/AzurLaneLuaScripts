local slot0_0, slot1_0, slot2_0
slot0_0 = class("SnapshotScene", import("..base.BaseUI"))
slot0_0.SELECT_CHAR_PANEL = "SnapshotScene.SELECT_CHAR_PANEL"
slot0_0.SHARE_PANEL = "SnapshotScene.SHARE_PANEL"
slot0_0.SHOW_PAINT = 0
slot0_0.SHOW_LIVE2D = 1
slot0_0.SHOW_SPINE = 2
slot0_0.STATE_TAKE_PHOTO = 0
slot0_0.STATE_TAKE_VIDEO = 1

slot0_0.getUIName = function(slot0)
	return "snapshot"
end

slot0_0.init = function(slot0_1)
	setActive(pg.UIMgr.GetInstance().OverlayEffect, false)

	slot0_1.dummy = slot0_1._tf:Find("SnapshotInvisible")

	slot0_1:SetDummyForIOS(true)

	slot0_1.ui = slot0_1._tf:Find("ui")
	slot0_1.backBtn = slot0_1._tf:Find("ui/back")
	slot0_1.switchDirBtn = slot0_1._tf:Find("ui/switchDir")
	slot0_1.takeBtn = slot0_1._tf:Find("ui/bg/take")
	slot0_1.videoTakeImg = slot0_1._tf:Find("ui/bg/take/videoTakeImg")

	SetActive(slot0_1.videoTakeImg, false)

	slot0_1.switchCamBtn = slot0_1._tf:Find("ui/bg/switchCam")
	slot0_1.selectCharBtn = slot0_1._tf:Find("ui/bg/selectChar")
	slot0_1.l2dCtrlPanl = slot0_1._tf:Find("ui/bg/l2dBgImg")
	slot0_1.l2dStopBtnGo = slot0_1._tf:Find("ui/bg/l2dBgImg/stopBtn")
	slot0_1.l2dPlayBtnGo = slot0_1._tf:Find("ui/bg/l2dBgImg/playBtn")

	SetActive(slot0_1.l2dPlayBtnGo, false)

	slot0_1.l2dAnimationBtnGo = slot0_1._tf:Find("ui/bg/l2dBgImg/animationsBtn").gameObject
	slot0_1.l2dAnimations = slot0_1._tf:Find("ui/bg/animationsBg")
	slot0_1.l2dAnimationBackBtnTrans = slot0_1.l2dAnimations:Find("animationsBackBtn")

	SetActive(slot0_1.l2dAnimations, false)

	slot0_1.selectedID = 1
	slot0_1.scrollItems = {}
	slot0_1.isPause = false
	slot0_1.animTpl = slot0_1.l2dAnimations:Find("animation_tpl")

	SetActive(slot0_1.animTpl, false)

	slot0_1.animLayout = slot0_1.l2dAnimations:Find("animation_container/animations")
	slot0_1.animContainer = slot0_1.l2dAnimations:Find("animation_container"):GetComponent("LScrollRect")
	slot0_1.animContainer.decelerationRate = 0.1

	slot0_1.animContainer.onInitItem = function(slot0)
		slot0_1:onInitItem(slot0)
	end

	slot0_1.animContainer.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateItem(slot0, slot1)
	end

	slot0_1.animContainer.onReturnItem = function(slot0, slot1)
		slot0_1:onReturnItem(slot0, slot1)
	end

	slot0_1.animContainer.onStart = function()
		slot0_1:updateSelectedItem()
	end

	slot0_1.paintBtn = slot0_1._tf:Find("ui/bg/paintBtn")
	slot0_1.live2dBtn = slot0_1._tf:Find("ui/bg/l2dBgImg/live2dBtn")
	slot0_1.spineBtn = slot0_1._tf:Find("ui/bg/spineBtn")
	slot0_1.modePnlTF = slot0_1._tf:Find("ui/bg/modePnl")
	slot0_1.takePhotoBtn = slot0_1._tf:Find("ui/bg/modePnl/takePhotoBtn")
	slot0_1.takeVideoBtn = slot0_1._tf:Find("ui/bg/modePnl/takeVideoBtn")
	slot0_1.stopRecBtn = slot0_1._tf:Find("stopRec")
	slot0_1.snapshot = slot0_1._tf:Find("snapshot")
	slot0_1.webcam = slot0_1.snapshot:GetComponent(typeof(WebCam))
	slot0_1.ysScreenShoter = slot0_1.snapshot:GetComponent(typeof(YSTool.YSScreenShoter))
	slot0_1.paint = slot0_1._tf:Find("container/paint")
	slot0_1.live2d = slot0_1.paint:Find("live2d")
	slot0_1.spine = slot0_1.paint:Find("spine")
	slot0_1.paintSkin = nil
	slot0_1.showLive2d = false
	slot0_1.showType = slot0_0.SHOW_PAINT
	slot0_1.state = slot0_0.STATE_TAKE_PHOTO

	slot0_1:setSkinAndLive2d(slot0_1.contextData.skinId, slot0_1.contextData.live2d)

	slot0_1.verticalEulerAngle = 90
	slot0_1.horizontalEulerAngle = 0
	slot0_1.rotateUseTime = 0.2
	slot0_1.isVertical = false
	slot0_1.backBtnImg = slot0_1._tf:Find("ui/back/Image")
	slot0_1.selectCharBtnImg = slot0_1._tf:Find("ui/bg/selectChar/Image")
	slot0_1.switchCamBtnImg = slot0_1._tf:Find("ui/bg/switchCam/Image")
	slot0_1.l2dBtnImg = slot0_1._tf:Find("ui/bg/paintBtn/Image")
	slot0_1.l2dStopBtnImg = slot0_1._tf:Find("ui/bg/l2dBgImg/stopBtn/Image")
	slot0_1.l2dPlayBtnImg = slot0_1._tf:Find("ui/bg/l2dBgImg/playBtn/Image")
	slot0_1.l2d2PaintBtnImg = slot0_1._tf:Find("ui/bg/l2dBgImg/live2dBtn/Image")
	slot0_1.takePhotoVerticalText = slot0_1._tf:Find("ui/bg/modePnl/takePhotoBtn/verticalText")
	slot0_1.takePhotoHorizontalText = slot0_1._tf:Find("ui/bg/modePnl/takePhotoBtn/horizontalText")
	slot0_1.takePhotoVerticalText:GetComponent("Text").text = i18n("word_photo_mode")
	slot0_1.takePhotoHorizontalText:GetComponent("Text").text = i18n("word_photo_mode")

	SetActive(slot0_1.takePhotoHorizontalText, false)

	slot0_1.takeVideoVerticalText = slot0_1._tf:Find("ui/bg/modePnl/takeVideoBtn/verticalText")
	slot0_1.takeVideoHorizontalText = slot0_1._tf:Find("ui/bg/modePnl/takeVideoBtn/horizontalText")
	slot0_1.takeVideoVerticalText:GetComponent("Text").text = i18n("word_video_mode")
	slot0_1.takeVideoHorizontalText:GetComponent("Text").text = i18n("word_video_mode")

	SetActive(slot0_1.takeVideoHorizontalText, false)

	slot0_1.isFlipping = false
	slot0_1.videoTipPanel = slot0_1._tf:Find("videoTipPanel")

	setActive(slot0_1.videoTipPanel, false)
end

slot0_0.back = function(slot0)
	if slot0.exited then
		return
	end

	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.saveVideo = function(slot0)
	local slot1
	slot1 = pg.MsgboxMgr.GetInstance()

	slot1:ShowMsgBox({
		content = i18n("word_save_video"),
		onYes = function ()
			YARecorder.Inst:DiscardVideo()
		end
	})
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:back()
	end)
	onButton(slot0_1, slot0_1.switchDirBtn, function ()
		slot0_1.isVertical = not slot0_1.isVertical

		slot0_1:updateUIDirection()
		slot0_1:updateCameraCanvas()
	end)
	onButton(slot0_1, slot0_1.takeBtn, function ()
		local slot2
		if slot0_1.state == slot0_0.STATE_TAKE_PHOTO then
			setActive(slot0_1.ui, false)
			slot0_1.ysScreenShoter:TakeScreenShotData(function (slot0)
				warning("截图结果：" .. tostring(slot0))
				setActive(slot0_1.ui, true)
			end, function (slot0)
				local slot1
				slot1 = UnityEngine.Texture2D.New(Screen.width, Screen.height)

				Tex2DExtension.LoadImage(slot1, slot0)
				slot0_1:emit(slot0_0.SHARE_PANEL, slot1, slot0)
			end)
		elseif slot0_1.state == slot0_0.STATE_TAKE_VIDEO then
			local slot0_2, slot1_2
			setActive(slot0_1.ui, false)

			slot0_2 = function(slot0)
				if not slot0 then
					setActive(slot0_1.ui, true)
					LeanTween.moveX(slot0_1.stopRecBtn, slot0_1.stopRecBtn.rect.width, 0.15)
				end
			end

			slot1_2 = function()
				setActive(slot0_1.stopRecBtn, true)
				LeanTween.moveX(slot0_1.stopRecBtn, 0, 0.15):setOnComplete(System.Action(function ()
					slot0_1:SetMute(true)

					slot0_1.recordFilePath = YSNormalTool.RecordTool.GenRecordFilePath()

					YSNormalTool.RecordTool.StartRecording(slot0_2, slot0_1.recordFilePath)
				end))
			end

			slot2 = PlayerPrefs.GetInt("hadShowForVideoTip")

			if not slot2 or slot2 <= 0 then
				PlayerPrefs.SetInt("hadShowForVideoTip", 1)

				slot0_1.videoTipPanel:Find("Text"):GetComponent("Text").text = i18n("word_take_video_tip")

				onButton(slot0_1, slot0_1.videoTipPanel, function ()
					setActive(slot0_1.videoTipPanel, false)
					slot1_2()
				end)
				setActive(slot0_1.videoTipPanel, true)
			else
				slot1_2()
			end
		end
	end)
	onButton(slot0_1, slot0_1.paintBtn, function ()
		if slot0_1.showType == slot0_0.SHOW_PAINT then
			slot0_1:clearSkin()

			slot0_1.showType = slot0_0.SHOW_LIVE2D

			slot0_1:updateShowType()
			slot0_1:updateSkin()
			slot0_1:ResetL2dPanel()
		end
	end)
	onButton(slot0_1, slot0_1.live2dBtn, function ()
		if slot0_1.showType == slot0_0.SHOW_LIVE2D then
			slot0_1:clearSkin()

			slot0_1.showType = slot0_0.SHOW_PAINT

			slot0_1:updateShowType()
			slot0_1:updateSkin()
		end
	end)
	onButton(slot0_1, slot0_1.spineBtn, function ()
		if slot0_1.showType == slot0_0.SHOW_SPINE then
			slot0_1:clearSkin()

			slot0_1.showType = slot0_0.SHOW_PAINT

			slot0_1:updateShowType()
			slot0_1:updateSkin()
		end
	end)

	slot1 = function()
		if slot0_1.state == slot0_0.STATE_TAKE_PHOTO then
			return
		end

		slot0_1.state = slot0_0.STATE_TAKE_PHOTO

		LeanTween.moveY(rtf(slot0_1.modePnlTF), 56, 0.1)
		SetActive(slot0_1.videoTakeImg, false)
	end

	onButton(slot0_1, slot0_1.takePhotoBtn, slot1)
	onButton(slot0_1, slot0_1.takeVideoBtn, function ()
		local slot0
		if CheckPermissionGranted(ANDROID_RECORD_AUDIO_PERMISSION) and CheckPermissionGranted(ANDROID_WRITE_EXTERNAL_PERMISSION) then
			slot0_1:changeToTakeVideo()
		else
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("apply_permission_record_audio_tip1"),
				onYes = function ()
					ApplyPermission({
						ANDROID_RECORD_AUDIO_PERMISSION,
						ANDROID_WRITE_EXTERNAL_PERMISSION
					})
				end
			})
		end
	end)
	slot1()
	onButton(slot0_1, slot0_1.stopRecBtn, function ()
		local slot0_2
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
		end

		if not LeanTween.isTweening(go(slot0_1.stopRecBtn)) then
			LeanTween.moveX(slot0_1.stopRecBtn, slot0_1.stopRecBtn.rect.width, 0.15):setOnComplete(System.Action(function ()
				setActive(slot0_1.ui, true)
				setActive(slot0_1.stopRecBtn, false)
				YSNormalTool.RecordTool.StopRecording(slot0_2)
				slot0_1:SetMute(false)
			end))
		end
	end)
	setActive(slot0_1.stopRecBtn, false)
	onButton(slot0_1, slot0_1.switchCamBtn, function ()
		slot0_1.isFlipping = not slot0_1.isFlipping

		slot0_1.webcam:SwitchCam()
		slot0_1:updateCameraCanvas()
	end)
	onButton(slot0_1, slot0_1.selectCharBtn, function ()
		slot0_1:emit(slot0_0.SELECT_CHAR_PANEL)
	end)

	slot0_1.webcam.takeCallback = function(slot0)
		setActive(slot0_1.ui, true)
	end

	onButton(slot0_1, slot0_1.l2dStopBtnGo, function ()
		slot0_1.isPause = true

		slot0_1:UpdateL2dPlayState()
	end)
	onButton(slot0_1, slot0_1.l2dPlayBtnGo, function ()
		slot0_1.isPause = false

		slot0_1:UpdateL2dPlayState()
	end)
	onButton(slot0_1, slot0_1.l2dAnimationBtnGo, function ()
		slot0_1:setLive2dAnimsPanelState(true)
	end)
	onButton(slot0_1, slot0_1.l2dAnimationBackBtnTrans, function ()
		slot0_1:setLive2dAnimsPanelState(false)
	end)
	cameraPaintViewAdjust(true)
	slot0_1:updateCameraCanvas()
	slot0_1:updateShowType()
end

slot0_0.changeToTakeVideo = function(slot0)
	if slot0.state == slot0_0.STATE_TAKE_VIDEO then
		return
	end

	slot0.state = slot0_0.STATE_TAKE_VIDEO

	LeanTween.moveY(rtf(slot0.modePnlTF), -56, 0.1)
	SetActive(slot0.videoTakeImg, true)
end

slot0_0.willExit = function(slot0)
	slot0:SetDummyForIOS(false)
	cameraPaintViewAdjust(false)
	slot0:clearSkin()
	setActive(pg.UIMgr.GetInstance().OverlayEffect, PlayerPrefs.GetInt(SHOW_TOUCH_EFFECT, 1) > 0)
end

slot0_0.clearSkin = function(slot0)
	if slot0.paintSkin and slot0.showType == slot0_0.SHOW_PAINT then
		retPaintingPrefab(slot0.paint, slot0.paintSkin)
	end

	if slot0.spineSkin and slot0.showType == slot0_0.SHOW_SPINE and slot0.spineChar then
		slot0.spineChar:Dispose()

		slot0.spineChar = nil
	end

	if slot0.live2dCom then
		slot0.live2dCom.FinishAction = nil
		slot0.live2dCom.EventAction = nil
	end

	if slot0.live2dCom and slot0.showType == slot0_0.SHOW_LIVE2D then
		Destroy(slot0.live2dCom.gameObject)

		slot0.live2dCom = nil
	end

	if slot0.live2dRequestId then
		pg.Live2DMgr.GetInstance():StopLoadingLive2d(slot0.live2dRequestId)

		slot0.live2dRequestId = nil
	end
end

slot0_0.checkSkin = function(slot0, slot1)
	local slot2
	slot2 = pg.ship_skin_template[slot1]

	assert(slot1 == -1 or slot2, "invalid skin id " .. slot1)

	slot0.skin = slot2
	slot3 = false

	if slot0.contextData.tbId then
		slot0.paintSkin = pg.secretary_special_ship[slot0.contextData.tbId].prefab or "tbniang"
		slot3 = true
		slot0.contextData.tbId = nil
	elseif slot0.paintSkin ~= slot2.painting or slot2.spineSkin ~= slot2.prefab then
		slot0:clearSkin()

		slot0.paintSkin = slot2.painting
		slot0.spineSkin = slot2.prefab
		slot0.l2dAnims = slot2.l2d_animations

		if slot0.l2dAnims == "" then
			slot0.l2dAnims = {
				"idle"
			}
		end

		slot3 = true
	end

	return slot3
end

slot0_0.setSkinAndLive2d = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:checkSkin(slot1)

	if slot0.showType ~= slot0_0.SHOW_LIVE2D and slot2 then
		slot0.showType = slot0_0.SHOW_LIVE2D

		slot0:updateShowType()

		slot3 = true
	end

	if slot3 then
		slot0:updateSkin()
	end
end

slot0_0.setSkin = function(slot0, slot1)
	if slot0:checkSkin(slot1) then
		slot0:updateSkin()
	end
end

slot0_0.setLive2d = function(slot0, slot1)
	if slot0.showType ~= slot0_0.SHOW_LIVE2D and slot1 then
		slot0:clearSkin()

		slot0.showType = slot0_0.SHOW_LIVE2D

		slot0:updateShowType()
		slot0:updateSkin()
	end
end

slot0_0.updateShowType = function(slot0)
	setActive(slot0.paintBtn, false)
	slot0:setLive2dAnimsPanelState(false)
	setActive(slot0.live2dBtn, false)
	setActive(slot0.l2dCtrlPanl, false)
	setActive(slot0.spineBtn, false)

	if slot0.showType == slot0_0.SHOW_PAINT then
		setActive(slot0.paintBtn, true)
	elseif slot0.showType == slot0_0.SHOW_LIVE2D then
		setActive(slot0.live2dBtn, true)
		SetActive(slot0.l2dCtrlPanl, true)
	elseif slot0.showType == slot0_0.SHOW_SPINE then
		setActive(slot0.spineBtn, true)
	end
end

slot1_0 = function(slot0)
	if slot0 == slot0_0.SHOW_PAINT then
		return 0.5, 2
	elseif slot0 == slot0_0.SHOW_LIVE2D then
		return 0.5, 2
	elseif slot0 == slot0_0.SHOW_SPINE then
		return 0.5, 4
	end
end

slot0_0.updateSkin = function(slot0_1)
	local slot1, slot2, slot3, slot4
	if slot0_1.showType == slot0_0.SHOW_LIVE2D and (not ResourceMgr.Inst:AssetExist("live2d/" .. slot0_1.paintSkin) or not checkABExist("live2d/" .. slot0_1.paintSkin)) then
		slot0_1.showType = slot0_0.SHOW_PAINT

		slot0_1:updateShowType()
	end

	slot1 = slot0_1.paint:GetComponent(typeof(Zoom))
	slot2 = 0
	slot3 = 0
	slot2, slot3 = slot1_0(slot0_1.showType)
	slot1.maxZoom = slot3
	slot1.minZoom = slot2

	if slot3 < slot0_1.paint.localScale.x then
		slot0_1.paint.localScale = Vector3(slot3, slot3, slot3)
	elseif slot0_1.paint.localScale.x < slot2 then
		slot0_1.paint.localScale = Vector3(slot2, slot2, slot2)
	end

	if slot0_1.showType == slot0_0.SHOW_LIVE2D then
		slot4 = pg.UIMgr.GetInstance()

		slot4:LoadingOn()

		slot4 = pg.Live2DMgr.GetInstance()
		slot0_1.live2dRequestId = slot4:GetLive2DModelAsync(slot0_1.paintSkin, function (slot0)
			local slot1, slot2, slot4, slot5, slot6
			HotfixHelper.SetLayerRecursively(slot0, LayerMask.NameToLayer("UI"))

			slot1 = slot0.transform

			slot1:SetParent(slot0_1.live2d, true)

			if slot0_1.skin.live2d_offset and #slot0_1.skin.live2d_offset >= 4 then
				slot1.localScale = Vector3(slot0_1.skin.live2d_offset[4], slot0_1.skin.live2d_offset[4], slot0_1.skin.live2d_offset[4])
			else
				slot1.localScale = Vector3(52, 52, 52)
			end

			slot1.localPosition = Vector3(slot0_1.skin.live2d_offset[1] + 500, slot0_1.skin.live2d_offset[2], slot0_1.skin.live2d_offset[3])
			slot2 = slot0:GetComponent(typeof(Live2dChar))

			slot2:SetAction(pg.AssistantInfo.action2Id.idle)

			slot2.FinishAction = function(slot0)
				if slot0_1.selectedID and slot0_1.selectedID ~= pg.AssistantInfo.action2Id.idle then
					slot0_1:setL2dAction(slot0_1.selectedID)
				end
			end

			Live2DPainting.SetL2dSortingLayer(slot0, LayerWeightConst.L2D_DEFAULT_LAYER)

			slot0_1.live2dCom = slot2
			slot0_1.live2dCom.name = slot0_1.paintSkin
			slot0_1.playActionId = pg.AssistantInfo.action2Id.idle
			slot0_1.selectedID = pg.AssistantInfo.action2Id.idle
			slot0_1.live2dAnimator = slot0:GetComponent(typeof(Animator))
			slot4 = slot0_1.live2dCom:GetCubismParameter("Paramring")

			if slot4 then
				if slot0_1.contextData and slot0_1.contextData.propose then
					slot0_1.live2dCom:AddParameterValue(slot4, 1, CubismParameterBlendMode.Override)
				else
					slot0_1.live2dCom:AddParameterValue(slot4, 0, CubismParameterBlendMode.Override)
				end
			end

			slot0_1:ResetL2dPanel()
			slot0_1:setLive2dAnimsPanelState(true)
			SetActive(slot0_1.spine, false)
			SetActive(slot0_1.live2d, true)
			pg.UIMgr.GetInstance():LoadingOff()

			slot5 = slot0_1.skin.lip_sync_gain
			slot6 = slot0_1.skin.lip_smoothing

			if slot5 and slot5 ~= 0 then
				slot0_1.live2d:GetChild(0):GetComponent("CubismCriSrcMouthInput").Gain = slot5
			end

			if slot6 and slot6 ~= 0 then
				slot0_1.live2d:GetChild(0):GetComponent("CubismCriSrcMouthInput").Smoothing = slot6
			end
		end)
	elseif slot0_1.showType == slot0_0.SHOW_PAINT then
		SetActive(slot0_1.live2d, false)
		SetActive(slot0_1.spine, false)
		setPaintingPrefabAsync(slot0_1.paint, slot0_1.paintSkin, "mainNormal")
	elseif slot0_1.showType == slot0_0.SHOW_SPINE then
		SetActive(slot0_1.live2d, false)
		SetActive(slot0_1.spine, true)

		slot0_1.spineChar = SpineAnimChar.New()
		slot4 = slot0_1.spineChar

		slot4:SetPaint(slot0_1.spineSkin)

		slot4 = slot0_1.spineChar

		slot4:Load(true, function (slot0)
			slot0:SetName("model")
			slot0:SetParent(slot0_1.spine, true)
			slot0:SetLocalScale(Vector3(0.5, 0.5, 0.5))
			slot0:SetLocalPosition(Vector3.zero)
			slot0_1:playAction("normal")
		end)
	end
end

slot0_0.playAction = function(slot0, slot1)
	if slot0.showType ~= slot0_0.SHOW_SPINE then
		return
	end

	if slot0.spineChar then
		slot0.spineChar:SetAction(slot1, 0)
	end
end

slot0_0.ResetL2dPanel = function(slot0)
	slot0.selectedID = pg.AssistantInfo.action2Id.idle
	slot0.isPause = false

	slot0:UpdateL2dPlayState(true)
	slot0:updateSelectedItem()
end

slot0_0.UpdateL2dPlayState = function(slot0, slot1)
	if slot0.showType ~= slot0_0.SHOW_LIVE2D then
		return
	end

	if slot0.isPause then
		SetActive(slot0.l2dStopBtnGo, false)
		SetActive(slot0.l2dPlayBtnGo, true)
	else
		SetActive(slot0.l2dStopBtnGo, true)
		SetActive(slot0.l2dPlayBtnGo, false)
	end

	if not slot1 then
		slot0:L2dAnimationState()
	end
end

slot0_0.L2dAnimationState = function(slot0)
	if slot0.showType ~= slot0_0.SHOW_LIVE2D then
		return
	end

	if slot0.isPause then
		slot0.live2dAnimator.speed = 0
	else
		slot0.live2dAnimator.speed = 1
	end
end

slot0_0.updateLive2dAnimationPanel = function(slot0)
	SetActive(slot0.l2dAnimations, slot0.isShowL2dAnims)
	SetActive(slot0.l2dAnimationBtnGo, not slot0.isShowL2dAnims)

	if slot0.isShowL2dAnims and #slot0.l2dAnims > 1 then
		slot0.animContainer:SetTotalCount(#slot0.l2dAnims, 0)
	end
end

slot0_0.setLive2dAnimsPanelState = function(slot0, slot1)
	slot0.isShowL2dAnims = slot1

	slot0:updateLive2dAnimationPanel()
end

slot2_0 = 3

slot0_0.onInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = SnapshotItem.New(slot1, false)

	onButton(slot0_1, slot2_1.go, function ()
		if slot0_1.l2dClickCD and Time.fixedTime - slot0_1.l2dClickCD < slot2_0 then
			return
		end

		if slot0_1.selectedID == slot2_1:GetID() then
			return
		end

		if slot2_1:GetID() == 6 or slot2_1:GetID() == 7 then
			slot0_1.l2dClickCD = Time.fixedTime
		end

		slot0_1.selectedID = slot2_1:GetID()

		slot0_1:updateSelectedItem()
		slot0_1:setL2dAction(slot0_1.selectedID)
	end, SFX_CONFIRM)

	slot0_1.scrollItems[slot1] = slot2_1
end

slot0_0.setL2dAction = function(slot0, slot1)
	if slot1 ~= pg.AssistantInfo.action2Id.idle then
		-- Nothing
	end

	if slot0.live2dCom and slot1 then
		if slot1 == pg.AssistantInfo.action2Id.idle then
			slot0.live2dCom:SetAction(slot1)
		elseif slot0.playActionId == pg.AssistantInfo.action2Id.idle then
			slot0.live2dCom:SetAction(slot1)
		elseif slot0.playActionId == slot1 then
			slot0.live2dCom:SetAction(slot1)
		end

		slot0.playActionId = slot1
	end
end

slot0_0.onUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot1 = slot1 + 1
	slot3 = slot0.scrollItems[slot2]

	if not slot3 then
		slot0:onInitItem(slot2)

		slot3 = slot0.scrollItems[slot2]
	end

	slot4 = slot0.l2dAnims[slot1]

	slot3:Update({
		id = pg.AssistantInfo.action2Id[slot4],
		name = i18n(slot4)
	})

	if slot0.isVertical then
		slot3:SetEulerAngle(slot0.verticalEulerAngle)
	else
		slot3:SetEulerAngle(slot0.horizontalEulerAngle)
	end

	if slot3:GetID() == slot0.selectedID then
		slot3:UpdateSelected(true)
	else
		slot3:UpdateSelected(false)
	end
end

slot0_0.onReturnItem = function(slot0, slot1, slot2)
end

slot0_0.updateSelectedItem = function(slot0)
	for slot4, slot5 in pairs(slot0.scrollItems) do
		if slot5:HasInfo() then
			if slot5:GetID() == slot0.selectedID then
				slot5:UpdateSelected(true)
			else
				slot5:UpdateSelected(false)
			end
		end
	end
end

slot0_0.updateUIDirection = function(slot0)
	if slot0.isVertical then
		slot1 = slot0.verticalEulerAngle
		slot2 = slot0.rotateUseTime

		LeanTween.rotateZ(go(slot0.backBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.selectCharBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.switchCamBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.l2dBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.l2dStopBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.l2dPlayBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.l2d2PaintBtnImg), slot1, slot2)
		SetActive(slot0.takePhotoVerticalText, false)
		SetActive(slot0.takePhotoHorizontalText, true)
		SetActive(slot0.takeVideoVerticalText, false)
		SetActive(slot0.takeVideoHorizontalText, true)
		LeanTween.rotateZ(go(slot0.paint), slot1, slot2)
		slot0:updateListItemRotate(slot1, slot2)
	else
		slot1 = slot0.horizontalEulerAngle
		slot2 = slot0.rotateUseTime

		LeanTween.rotateZ(go(slot0.backBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.selectCharBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.switchCamBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.l2dBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.l2dStopBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.l2dPlayBtnImg), slot1, slot2)
		LeanTween.rotateZ(go(slot0.l2d2PaintBtnImg), slot1, slot2)
		SetActive(slot0.takePhotoVerticalText, true)
		SetActive(slot0.takePhotoHorizontalText, false)
		SetActive(slot0.takeVideoVerticalText, true)
		SetActive(slot0.takeVideoHorizontalText, false)
		LeanTween.rotateZ(go(slot0.paint), slot1, slot2)
		slot0:updateListItemRotate(slot1, slot2)
	end
end

slot0_0.updateListItemRotate = function(slot0, slot1, slot2)
	for slot6, slot7 in pairs(slot0.scrollItems) do
		slot7:RotateUI(slot1, slot2)
	end
end

slot0_0.updateCameraCanvas = function(slot0)
	local slot1, slot4, slot5
	slot1 = pg.CameraFixMgr.GetInstance().targetRatio
	slot4 = 1
	slot5 = UnityEngine.Screen.width / UnityEngine.Screen.height

	if slot1 > slot5 then
		slot4 = slot1 / slot5
	elseif slot1 < slot5 then
		slot4 = slot5 / slot1
	end

	if slot0.isFlipping then
		slot0.snapshot.localScale = Vector3(-slot4, slot4, 1)
	else
		slot0.snapshot.localScale = Vector3(slot4, slot4, 1)
	end
end

slot0_0.SetDummyForIOS = function(slot0, slot1)
	local slot2
	if PLATFORM ~= PLATFORM_IPHONEPLAYER then
		setActive(slot0.dummy, false)

		return
	end

	slot2 = pg.UIMgr.GetInstance():GetMainCamera():GetComponent(typeof(Camera))

	if slot1 then
		slot2.nearClipPlane = 0

		slot0.dummy:SetParent(pg.UIMgr.GetInstance():GetMainCamera().transform)

		slot0.dummy.localPosition = Vector3(0, 0, 3)
		slot0.dummy.localRotation = Vector3(0, 0, 0)
		slot0.dummy.localScale = Vector3(1, 1, 1)

		setActive(slot0.dummy, true)
	else
		slot2.nearClipPlane = -100

		slot0.dummy:SetParent(slot0._tf)

		slot0.dummy.localPosition = Vector3(0, 0, 0)
		slot0.dummy.localRotation = Vector3(0, 0, 0)
		slot0.dummy.localScale = Vector3(1, 1, 1)
	end
end

slot0_0.SetMute = function(slot0, slot1)
	if slot1 then
		pg.CriMgr.GetInstance():MuteAllVolume()
	else
		pg.CriMgr.GetInstance():ResetAllVolume()
	end
end

return slot0_0
