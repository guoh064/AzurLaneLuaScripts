slot0 = class("Dorm3dDanceGameSubView", import("..Dorm3dGameBaseSubView"))

slot0.Init = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.gamePanel = slot1:Find("main")
	slot1 = slot0_1.gamePanel
	slot0_1.cameraContainer = slot1:Find("camera")
	slot1 = slot0_1.gamePanel
	slot0_1.gameCucoloris = slot1:Find("cucoloris")
	slot1 = slot0_1.gamePanel
	slot0_1.gamePhotos = slot1:Find("photos")
	slot1 = slot0_1.gamePanel
	slot0_1.btnHide = slot1:Find("bottom/btn_hide")
	slot1 = slot0_1.gamePanel
	slot0_1.btnPhoto = slot1:Find("bottom/btn_photo")
	slot1 = slot0_1.gamePanel
	slot0_1.btnGameEnd = slot1:Find("bottom/game_end")
	slot1 = slot0_1.gamePanel
	slot0_1.photoCountText = slot1:Find("bottom/count")
	slot1 = slot0_1.gamePanel
	slot0_1.photoTpl = slot1:Find("tpl")
	slot1 = slot0_1._tf
	slot0_1.gameHideClickUI = slot1:Find("hide_click")

	setActive(slot0_1.gameHideClickUI, false)

	slot2 = slot0_1.btnGameEnd

	setText(slot2:Find("Text"), i18n("dorm3d_cafe_minigame3"))
	onButton(slot0_1, slot0_1.btnHide, function ()
		setActive(slot0_1.gamePanel, false)
		setActive(slot0_1.gameHideClickUI, true)
		slot0_1.contextData.onShowOrHideBaseUI(false)
	end, SFX_DORM_CLICK)
	onButton(slot0_1, slot0_1.gameHideClickUI, function ()
		setActive(slot0_1.gamePanel, true)
		setActive(slot0_1.gameHideClickUI, false)
		slot0_1.contextData.onShowOrHideBaseUI(true)
	end, SFX_DORM_CLICK)
	onButton(slot0_1, slot0_1.btnPhoto, function ()
		slot0_1.contextData.onTakePhoto()
	end, SFX_DORM_CLICK)
	onButton(slot0_1, slot0_1.btnGameEnd, function ()
		slot0_1.contextData.onEndGame()
	end, SFX_DORM_CLICK)
	onButton(slot0_1, slot0_1.gamePhotos, function ()
		if #slot0_1.contextData.photoData == 0 then
			return
		end

		slot0_1.contextData.onShowPhotoWindow(#slot0_1.contextData.photoData)
	end)

	slot0_1.gameConfig = pg.dorm3d_dance[slot0_1.contextData.groupId]
	slot3 = slot0_1.cameraContainer
	slot0_1.cameraItemList = UIItemList.New(slot0_1.cameraContainer, slot3:Find("tpl"))
	slot1 = slot0_1.cameraItemList

	slot1:make(function (slot0, slot1, slot2)
		slot0_1:UpdateCameraFunc(slot0, slot1, slot2)
	end)

	slot0_1.selectedCameraIndex = 1
end

slot0.UpdateCameraFunc = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot7, slot4_1, slot6_1
	slot4_1 = slot2 + 1
	slot5 = slot0_1.gameConfig.camera_names[slot4_1]
	slot6_1 = slot0_1.gameConfig.camera_tracks[slot4_1]

	if slot1 == UIItemList.EventUpdate then
		slot7 = slot4_1 == slot0_1.selectedCameraIndex

		setActive(slot3:Find("selected"), slot7)
		setActive(slot3:Find("normal"), not slot7)
	elseif slot1 == UIItemList.EventInit then
		setText(slot3:Find("selected/Text"), slot5)
		setText(slot3:Find("normal/Text"), slot5)
		onButton(slot0_1, slot3, function ()
			if slot0_1.selectedCameraIndex ~= slot4_1 then
				slot0_1.selectedCameraIndex = slot4_1

				slot0_1.contextData.onSwitchCamera(slot6_1)
				slot0_1:FlushCamera()
			end
		end, SFX_DORM_CLICK)
	end
end

slot0.FlushCamera = function(slot0)
	slot0.cameraItemList:align(#slot0.gameConfig.camera_names)
end

slot0.Flush = function(slot0)
	local slot2, slot3, slot7
	setText(slot0._tf:Find("main/hint"), i18n("dorm3d_cafe_minigame2", ShipGroup.getDefaultShipNameByGroupID(slot0.contextData.groupId)))

	slot2 = #slot0.contextData.photoData
	slot3 = Dorm3dDanceConst.PHOTO_TIMES <= slot2

	setActive(slot0.btnPhoto, not slot3)
	setActive(slot0.photoCountText, not slot3)
	setText(slot0.photoCountText, slot2 .. "/" .. Dorm3dDanceConst.PHOTO_TIMES)
	setActive(slot0.btnGameEnd, slot3)
	slot0:FlushCamera()

	for slot7 = 1, #slot0.contextData.cucoloris do
		LoadImageSpriteAtlasAsync(slot0.contextData.cucoloris[slot7]:GetIcon(), "", slot0.gameCucoloris:GetChild(slot7 - 1):Find("Image"), true)
	end

	if slot0.gamePhotos.childCount < slot2 then
		slot4 = cloneTplTo(slot0.photoTpl, slot0.gamePhotos)
		slot7 = math.random(Dorm3dDanceConst.GAME_RANDOM_RANGE_ANGLE[1], Dorm3dDanceConst.GAME_RANDOM_RANGE_ANGLE[2])
		slot4.localPosition = Vector3(math.random(Dorm3dDanceConst.GAME_RANDOM_RANGE_POSX[1], Dorm3dDanceConst.GAME_RANDOM_RANGE_POSX[2]), math.random(Dorm3dDanceConst.GAME_RANDOM_RANGE_POSY[1], Dorm3dDanceConst.GAME_RANDOM_RANGE_POSY[2]), 0)
		slot4.localEulerAngles = Vector3(0, 0, slot7)

		slot0.contextData.onShowRealImage(slot2, slot4:Find("mask/Image"), slot4:Find("mask"))
	end
end

slot0.ClearPhoto = function(slot0)
	for slot4 = slot0.gamePhotos.childCount, 1, -1 do
		Destroy(slot0.gamePhotos:GetChild(slot4 - 1).gameObject)
	end
end

return slot0
