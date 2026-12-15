slot0 = class("IslandPhotoSharePage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandPhotoShareUI"
end

slot0.OnLoaded = function(slot0)
	slot0.shareBtnTrans = slot0._tf:Find("adapt/ShareBtn")
	slot0.confirmBtnTrans = slot0._tf:Find("adapt/ConfirmBtn")
	slot0.cancelBtnTrans = slot0._tf:Find("adapt/CancelBtn")
	slot0.frameBtn = slot0._tf:Find("adapt/frameBtn")
	slot0.photoAdapter = slot0._tf:Find("photoAdapter")
end

slot0.OnInit = function(slot0_1)
	local slot3
	slot0_1.frameDic = {}
	slot0_1.loadingDic = {}

	onButton(slot0_1, slot0_1.shareBtnTrans, function ()
		local slot0
		slot0 = slot0_1.frameDic[slot0_1.selectFrameId]

		if slot0 then
			pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeDorm3dPhoto, nil, nil, true, slot0:Find("frame").sizeDelta, pg.island_camera_photo_frame[slot0_1.selectFrameId].watermark_location)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtnTrans, function ()
		local slot0, slot1, slot2, slot4, slot7
		slot0 = slot0_1.frameDic[slot0_1.selectFrameId]

		if slot0 then
			slot1 = pg.ShareMgr.GetInstance()
			slot2 = slot0:Find("frame").sizeDelta

			if pg.island_camera_photo_frame[slot0_1.selectFrameId].frameTfName == "IslandWoodFrame" then
				slot4 = slot0:Find("frame"):GetComponent("Image").sprite
				slot7 = UnityEngine.Texture2D.New(slot4.rect.width, slot4.rect.height)

				slot7:SetPixels(Object.Instantiate(slot4.texture):GetPixels(0, 0, slot4.rect.width, slot4.rect.height))
				slot7:Apply()
				slot0_1:TakePhoto(pg.ShareMgr.TypeDorm3dPhoto, slot2, slot7, slot0:Find("mask").sizeDelta)
			else
				slot0_1:TakePhoto(pg.ShareMgr.TypeDorm3dPhoto, slot2)
			end
		end
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Mask"), function ()
		slot0_1:Hide()
	end)
	onButton(slot0_1, slot0_1.cancelBtnTrans, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.frameBtn, function ()
		local slot0
		slot0 = slot0_1

		slot0:OpenPage(IslandPhotoSelectFramePage, slot0_1.bytes, slot0_1.photoTexture, slot0_1.selectFrameId, function (slot0)
			slot0_1:AfterSelectFrame(slot0)
		end)
	end)

	slot0_1.lateFuncDic = {}
	slot0_1.specialLateFuncDic = {}
end

slot0.OnShow = function(slot0, slot1, slot2)
	slot0.bytes = slot1
	slot0.photoTexture = slot2

	slot0:InitFrame()
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf, {
		staticBlur = true
	})
end

slot0.InitFrame = function(slot0)
	slot0.selectFrameId = 1001

	for slot4, slot5 in pairs(slot0.frameDic) do
		setActive(slot5, false)
	end

	slot0:LoadFrame({
		0,
		0
	})
end

slot0.AddListeners = function(slot0)
end

slot0.RemoveListeners = function(slot0)
end

slot0.AfterSelectFrame = function(slot0, slot1)
	slot0.selectFrameId = slot1.selectFrameId

	for slot5, slot6 in pairs(slot0.frameDic) do
		setActive(slot6, false)
	end

	slot0:LoadFrame(slot1.imagePos, slot1.imageScale, slot1.specialPosDic)
end

slot0.LoadFrame = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot8, slot5_1, slot6_1, slot7_1, slot9_1
	slot4 = pg.island_camera_photo_frame[slot0_1.selectFrameId]
	slot5_1 = slot4.frameTfName == "IslandFilmFrame"
	slot6_1 = slot4.frameTfName == "IslandInsFrame"

	slot7_1 = function(slot0)
		local slot1, slot2, slot4, slot5, slot6, slot12, slot13, slot14, slot15, slot16
		slot1 = slot0:Find("mask/realImage")
		slot2 = slot1:GetComponent(typeof(RawImage))
		slot2.texture = slot0_1.photoTexture
		slot1.sizeDelta = GameObject.Find("OverlayCamera").transform:GetChild(0).sizeDelta

		setAnchoredPosition(slot2, {
			x = slot1_1.x,
			y = slot1_1.y
		})

		if slot2_1 then
			slot1.localScale = slot2_1
		end

		if slot3_1 then
			slot4 = {
				"mask_up/realImage"
			}

			if slot5_1 then
				table.insert(slot4, "mask_down/realImage")
			end

			slot5 = {
				"upPos",
				"downPos"
			}
			slot6 = {
				"upScale",
				"downScale"
			}

			for slot10, slot11 in ipairs(slot4) do
				slot12 = slot0:Find(slot11)
				slot13 = slot12:GetComponent(typeof(RawImage))
				slot13.texture = slot0_1.photoTexture
				slot14 = GameObject.Find("OverlayCamera").transform:GetChild(0)

				if slot6_1 and slot11 == "mask_up/realImage" then
					slot12.sizeDelta = Vector2(slot14.sizeDelta.x / 10, slot14.sizeDelta.y / 10)
				else
					slot12.sizeDelta = slot14.sizeDelta
				end

				slot15 = slot5[slot10]

				setAnchoredPosition(slot13, {
					x = slot3_1[slot15].x,
					y = slot3_1[slot15].y
				})

				slot16 = slot3_1[slot6[slot10]]

				if slot16 then
					slot12.localScale = slot16
				end
			end
		end
	end

	slot8 = slot0_1.frameDic[slot0_1.selectFrameId]

	if slot8 then
		setActive(slot8, true)
		slot7_1(slot8)

		return
	end

	if slot0_1.loadingDic[slot0_1.selectFrameId] then
		return
	end

	slot9_1 = slot0_1.selectFrameId

	table.insert(slot0_1.loadingIdList or {}, IslandAssetLoadDispatcher.Instance:Enqueue("ui/" .. slot4.frameTfName, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1, slot4, slot5
		slot0_1.loadingDic[slot9_1] = false
		slot1 = Object.Instantiate(slot0, slot0_1.photoAdapter).transform
		slot0_1.frameDic[slot9_1] = slot1
		slot1:Find("mask/realImage"):GetComponent(typeof(ScrollRect)).enabled = false
		slot1:Find("mask/realImage"):GetComponent(typeof(PinchZoom)).enabled = false
		slot4 = slot1:Find("mask_up/realImage")
		slot5 = slot1:Find("mask_down/realImage")

		if slot4 then
			slot4:GetComponent(typeof(PinchZoom)).enabled = false
		end

		if slot5 then
			slot5:GetComponent(typeof(PinchZoom)).enabled = false
		end

		if slot0_1.selectFrameId == slot9_1 then
			slot7_1(slot1)
		else
			setActive(slot1, false)
		end

		slot7_1(slot1)
	end), true, true))
end

slot0.TakePhoto = function(slot0, slot1, slot2_1, slot3_1, slot4_1)
	local slot8, slot9, slot5_1, slot6_1, slot7_1, slot10_1
	slot5_1 = {}
	slot6_1 = {}
	slot7_1 = {}
	slot8 = pg.share_template[slot1]

	assert(slot8, "share_template not exist: " .. slot1)
	_.each(slot8.hidden_comps, function (slot0)
		local slot1
		slot1 = GameObject.Find(slot0)

		if not IsNil(slot1) and slot1.activeSelf then
			table.insert(slot5_1, slot1)
			slot1:SetActive(false)
		end
	end)
	_.each(slot8.show_comps, function (slot0)
		local slot1
		slot1 = GameObject.Find(slot0)

		if not IsNil(slot1) and not slot1.activeSelf then
			table.insert(slot6_1, slot1)
			slot1:SetActive(true)
		end
	end)
	_.each(slot8.move_comps, function (slot0)
		local slot1
		slot1 = GameObject.Find(slot0.path)

		if not IsNil(slot1) then
			table.insert(slot7_1, {
				slot1,
				slot1.transform.anchoredPosition.x,
				slot1.transform.anchoredPosition.y
			})
			setAnchoredPosition(slot1, {
				x = slot0.x,
				y = slot0.y
			})
		end
	end)

	slot9 = GameObject.Find(slot8.camera)
	slot9 = slot9:GetComponent(typeof(Camera))
	slot10_1 = slot9.transform
	slot10_1 = slot10_1:GetChild(0)

	BLHX.Rendering.HotUpdate.ScreenShooterPass.TakePhoto(slot9, function (slot0)
		local slot1, slot2, slot3, slot7, slot8, slot9, slot10, slot12
		_.each(slot5_1, function (slot0)
			slot0:SetActive(true)
		end)

		slot5_1 = {}

		_.each(slot6_1, function (slot0)
			slot0:SetActive(false)
		end)

		slot6_1 = {}

		_.each(slot7_1, function (slot0)
			setAnchoredPosition(slot0[1], {
				x = slot0[2],
				y = slot0[3]
			})
		end)

		slot7_1 = {}
		slot1 = slot2_1.x / slot10_1.sizeDelta.x * Screen.width
		slot2 = slot2_1.y / slot10_1.sizeDelta.y * Screen.height
		slot3 = UnityEngine.Texture2D.New(slot1, slot2)

		slot3:SetPixels(slot0:GetPixels((Screen.width - slot1) / 2, (Screen.height - slot2) / 2, slot1, slot2))
		slot3:Apply()

		if not slot4_1 then
			YSNormalTool.MediaTool.SaveImageWithBytes(Tex2DExtension.EncodeToPNG(slot3), function (slot0, slot1)
				if slot0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("word_save_ok"))
				end
			end)

			return
		end

		slot7 = slot4_1.x / slot10_1.sizeDelta.x * Screen.width
		slot8 = slot4_1.y / slot10_1.sizeDelta.y * Screen.height
		slot9 = slot1 - slot7
		slot10 = slot2 - slot8
		slot12 = slot3_1

		slot12:SetPixels(slot9 / 2, slot10 / 2, slot7, slot8, slot3:GetPixels(slot9 / 2, slot10 / 2, slot7, slot8))
		YSNormalTool.MediaTool.SaveImageWithBytes(Tex2DExtension.EncodeToPNG(slot3_1), function (slot0, slot1)
			if slot0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_save_ok"))
			end
		end)
	end)
end

slot0.OnHide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0.OnDestroy = function(slot0)
	slot0:OnHide()

	slot1 = ipairs
	slot2 = slot0.loadingIdList or {}

	for slot4, slot5 in slot1(slot2) do
		IslandAssetLoadDispatcher.Instance:Cancel(slot5)
	end

	slot0.loadingIdList = nil
end

return slot0
