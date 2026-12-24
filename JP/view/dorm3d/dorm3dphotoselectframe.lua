slot0 = class("Dorm3dPhotoSelectFrame", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "Dorm3dPhotoSelectfFrameUI"
end

slot0.init = function(slot0_1)
	local slot4, slot1_1, slot2_1, slot3_1
	slot1_1 = slot0_1._tf
	slot0_1.cancelBtnTrans = slot1_1:Find("cancelBtn")
	slot1_1 = slot0_1._tf
	slot0_1.confirmBtnTrans = slot1_1:Find("selectPage/confirmBtn")
	slot1_1 = slot0_1._tf
	slot0_1.frameAdapter = slot1_1:Find("frameAdapter")
	slot1_1 = slot0_1._tf
	slot1_1 = slot1_1:Find("selectPage/Scroll/Viewport/Content")
	slot2_1 = pg.dorm3d_camera_photo_frame.all

	slot3_1 = function()
		local slot2
		slot2 = slot1_1

		UIItemList.StaticAlign(slot1_1, slot2:GetChild(0), #slot2_1, function (slot0, slot1, slot2)
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			setActive(slot2:Find("Selected"), slot0_1.selectIndex == slot1 + 1)
		end)
	end

	slot4 = pg.UIMgr.GetInstance()

	slot4:BlurPanel(slot0_1._tf, {
		staticBlur = true
	})

	slot0_1.frameDic = {}
	slot0_1.loadingDic = {}
	slot0_1.lateFuncDic = {}
	slot0_1.specialLateFuncDic = {}

	UIItemList.StaticAlign(slot1_1, slot1_1:GetChild(0), #slot2_1, function (slot0, slot1_2, slot2)
		local slot3_2, slot4_2, slot5_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot1_2 = slot1_2 + 1
		slot3_2 = pg.dorm3d_camera_photo_frame[slot2_1[slot1_2]]

		GetImageSpriteFromAtlasAsync(string.format("Dorm3DPhoto/%s", slot3_2.farme_small_path), "", slot2:Find("Icon"))
		setActive(slot2:Find("Selected"), false)

		slot4_2, slot5_2 = ApartmentProxy.CheckUnlockConfig(slot3_2.unlock)

		setActive(slot2:Find("lock"), not slot4_2)

		if not slot4_2 then
			setText(slot2:Find("lock/Image/Text"), slot3_2.unlock_text)
		end

		onButton(slot0_1, slot2, function ()
			local slot3, slot0_3, slot1_3, slot2_3
			if not slot4_2 then
				pg.TipsMgr.GetInstance():ShowTips(slot5_2)

				return
			end

			if slot0_1.selectIndex == slot1_2 then
				return
			end

			slot0_1.selectIndex = slot1_2

			slot3_1()

			slot0_3 = slot3_2.frameTfName == "FilmFrame"
			slot1_3 = slot3_2.frameTfName == "InsFrame"

			for slot5, slot6 in pairs(slot0_1.frameDic) do
				setActive(slot6, false)
			end

			slot2_3 = function(slot0)
				local slot1, slot4, slot10, slot12
				slot1 = slot0:Find("mask/realImage")
				slot1:GetComponent(typeof(RawImage)).texture = slot0_1.contextData.photoTex
				slot1.sizeDelta = GameObject.Find("OverlayCamera").transform:GetChild(0).sizeDelta

				setAnchoredPosition(slot1, {
					x = 0,
					y = 0
				})

				slot1.localScale = Vector3(1, 1, 1)
				slot4 = {}

				if slot1_3 then
					table.insert(slot4, "mask_up/realImage")
				elseif slot0_3 then
					table.insert(slot4, "mask_up/realImage")
					table.insert(slot4, "mask_down/realImage")
				end

				for slot8, slot9 in ipairs(slot4) do
					slot10 = slot0:Find(slot9)
					slot10:GetComponent(typeof(RawImage)).texture = slot0_1.contextData.photoTex
					slot12 = GameObject.Find("OverlayCamera").transform:GetChild(0)

					if slot1_3 and slot9 == "mask_up/realImage" then
						slot10.sizeDelta = Vector2(slot12.sizeDelta.x / 10, slot12.sizeDelta.y / 10)
					else
						slot10.sizeDelta = slot12.sizeDelta
					end

					setAnchoredPosition(slot10, {
						x = 0,
						y = 0
					})

					slot10.localScale = Vector3(1, 1, 1)
				end
			end

			slot3 = slot0_1.frameDic[slot0_1.selectIndex]

			if slot3 then
				setActive(slot3, true)
				slot2_3(slot3)

				return
			end

			if slot0_1.loadingDic[slot1_2] then
				return
			end

			slot0_1.loadingDic[slot1_2] = true

			Dorm3dLoader.LoadFrameInstance("ui/" .. slot3_2.frameTfName, function (slot0)
				local slot1_4, slot2_4, slot3_4
				slot0_1.loadingDic[slot1_2] = nil

				if IsNil(slot0) then
					return
				end

				if slot0_1.exited then
					Object.Destroy(slot0)

					return
				end

				setParent(slot0, slot0_1.frameAdapter)

				slot1_4 = slot0.transform
				slot0_1.frameDic[slot1_2] = slot1_4
				slot2_4 = {
					"mask/realImage"
				}
				slot3_4 = {
					"mask"
				}

				if slot1_3 then
					table.insert(slot2_4, "mask_up/realImage")
					table.insert(slot3_4, "mask_up")
				elseif slot0_3 then
					table.insert(slot2_4, "mask_up/realImage")
					table.insert(slot2_4, "mask_down/realImage")
					table.insert(slot3_4, "mask_up")
					table.insert(slot3_4, "mask_down")
				end

				(function ()
					local slot7, slot12
					for slot3, slot4 in ipairs(slot2_4) do
						local slot5_5, slot6_5, slot8_5, slot9_5, slot10_5, slot11_5
						slot5_5 = slot1_4:Find(slot4)
						slot6_5 = GetOrAddComponent(slot1_4:Find(slot4), "PinchZoom")
						slot7 = GetOrAddComponent(slot1_4:Find(slot4), "EventTriggerListener")
						slot8_5 = true

						slot7:AddPointDownFunc(function (slot0)
							if Input.touchCount == 1 or IsUnityEditor then
								slot8_5 = true
							elseif Input.touchCount >= 2 then
								slot8_5 = false
							end
						end)
						slot7:AddPointUpFunc(function (slot0)
							if Input.touchCount <= 2 then
								slot8_5 = true
							end
						end)

						slot9_5 = GameObject.Find("OverlayCamera").transform:GetChild(0).sizeDelta

						if slot1_3 and slot4 == "mask_up/realImage" then
							slot9_5 = Vector2(slot9_5.x / 10, slot9_5.y / 10)
						end

						slot10_5 = slot1_4:Find(slot3_4[slot3]).sizeDelta

						slot7:AddBeginDragFunc(function (slot0, slot1)
							touchOffsetX = slot1.position.x - slot5_5.localPosition.x
							touchOffsetY = slot1.position.y - slot5_5.localPosition.y
						end)

						slot11_5 = math.max(slot10_5.x / slot9_5.x, slot10_5.y / slot9_5.y)
						slot12 = LateUpdateBeat:CreateListener(function ()
							local slot0, slot1, slot2
							if slot6_5.processing then
								slot0 = slot5_5.localScale

								if slot0.x < slot11_5 then
									slot5_5.localScale = Vector3(slot11_5, slot11_5, slot0.z)
									slot0 = slot5_5.localScale
								end

								slot1 = (slot9_5.x * slot0.x - slot10_5.x) / 2
								slot2 = (slot9_5.y * slot0.x - slot10_5.y) / 2
								slot5_5.localPosition = Vector3(math.clamp(slot5_5.localPosition.x, -slot1, slot1), math.clamp(slot5_5.localPosition.y, -slot2, slot2), 1)
							end
						end, slot0_1)

						LateUpdateBeat:AddListener(slot12)

						if slot0_3 or slot1_3 then
							table.insert(slot0_1.specialLateFuncDic, slot12)
						else
							slot0_1.lateFuncDic[slot1_2] = slot12
						end

						slot7:AddDragFunc(function (slot0, slot1)
							local slot2, slot3, slot4
							if slot6_5.processing then
								return
							end

							if slot8_5 then
								slot2 = slot5_5.localScale
								slot3 = (slot9_5.x * slot2.x - slot10_5.x) / 2
								slot4 = (slot9_5.y * slot2.x - slot10_5.y) / 2
								slot5_5.localPosition = Vector3(math.clamp(slot1.position.x - touchOffsetX, -slot3, slot3), math.clamp(slot1.position.y - touchOffsetY, -slot4, slot4), 1)
							end
						end)
					end
				end)()

				if slot0_1.selectIndex == slot1_2 then
					slot2_3(slot1_4)
				else
					setActive(slot1_4, false)
				end
			end)
		end)

		if slot1_2 == 1 then
			triggerButton(slot2)
		end
	end)
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.cancelBtnTrans, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.confirmBtnTrans, function ()
		if not slot0_1.frameDic[slot0_1.selectIndex] then
			return
		end

		slot0_1:SelectFrame()
		slot0_1:closeView()
	end, SFX_CANCEL)
end

slot0.SelectFrame = function(slot0)
	local slot1, slot2, slot5, slot6
	slot1 = pg.dorm3d_camera_photo_frame.all[slot0.selectIndex]
	slot2 = slot0.frameDic[slot0.selectIndex]
	slot3 = slot2:Find("mask/realImage").anchoredPosition
	slot4 = slot2:Find("mask/realImage").localScale
	slot5 = nil
	slot6 = pg.dorm3d_camera_photo_frame[slot1].frameTfName

	if slot6 == "FilmFrame" or slot6 == "InsFrame" then
		slot5 = {
			upPos = slot2:Find("mask_up/realImage").anchoredPosition,
			upScale = slot2:Find("mask_up/realImage").localScale
		}

		if slot2:Find("mask_down/realImage") then
			slot5.downPos = slot2:Find("mask_down/realImage").anchoredPosition
			slot5.downScale = slot2:Find("mask_up/realImage").localScale
		end
	end

	slot0:emit(Dorm3dPhotoSelectFrameMediator.CONFIRMFRAME, slot1, slot3, slot4, slot5)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	for slot4, slot5 in pairs(slot0.lateFuncDic) do
		LateUpdateBeat:RemoveListener(slot5)
	end

	for slot4, slot5 in ipairs(slot0.specialLateFuncDic) do
		LateUpdateBeat:RemoveListener(slot5)
	end
end

return slot0
