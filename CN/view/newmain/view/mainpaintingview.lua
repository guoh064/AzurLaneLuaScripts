local slot0_0
slot0_0 = class("MainPaintingView", import("..base.MainBaseView"))
slot0_0.STATE_PAINTING = 1
slot0_0.STATE_L2D = 2
slot0_0.STATE_SPINE_PAINTING = 3
slot0_0.STATE_EDUCATE_CHAR = 4
slot0_0.STATE_EDUCATE_SPINE = 5
slot0_0.STATE_CG = 6
slot0_0.STATE_EDUCATE_L2D = 7
slot0_0.MESH_POSITION_X_OFFSET = 145

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	local slot4
	slot0_0.super.Ctor(slot0, slot1, slot3)

	slot0._bgTf = slot2
	slot0._bgGo = slot2.gameObject
	slot0.l2dContainer = slot1:Find("live2d")
	slot0.spineContainer = slot1:Find("spinePainting")
	slot0.meshContainer = slot1:Find("fitter")
	slot0.bgOffset = slot0._bgTf.localPosition - slot0._tf.localPosition
	slot4 = slot0._tf
	slot0.cg = slot4:GetComponent(typeof(CanvasGroup))
	slot0.paintings = {
		MainMeshImagePainting.New(slot0._tf, slot0.event),
		MainLive2dPainting.New(slot0._tf, slot0.event),
		MainSpinePainting.New(slot0._tf, slot0.event, slot0._bgGo),
		MainEducateCharPainting.New(slot0._tf, slot0.event),
		MainEducateSpinePainting.New(slot0._tf, slot0.event, slot0._bgGo),
		MainCGPainting.New(slot0._tf, slot0.event, slot0._bgGo)
	}

	slot0:Register()
end

slot0_0.Register = function(slot0_1)
	slot0_1:bind(TaskProxy.TASK_ADDED, function (slot0)
		slot0_1:OnStopVoice()
	end)
	slot0_1:bind(NewMainScene.CHAT_STATE_CHANGE, function (slot0, slot1)
		slot0_1:OnChatStateChange(slot1)
	end)
	slot0_1:bind(NewMainScene.ENABLE_PAITING_MOVE, function (slot0, slot1)
		slot0_1:EnableOrDisableMove(slot1)
	end)
	slot0_1:bind(NewMainScene.SAVE_PART_SCALE, function (slot0, slot1)
		slot0_1.painting:SavePartScaleData()
	end)
	slot0_1:bind(NewMainScene.ENABLE_PAITING_SCALE, function (slot0, slot1)
		slot0_1:EnableOrDisableScale(slot1)
	end)
	slot0_1:bind(NewMainScene.RESET_PAITING_SCALE, function (slot0, slot1)
		slot0_1.painting:ResetPartScale()
	end)
	slot0_1:bind(NewMainScene.ON_ENTER_DONE, function (slot0)
		if slot0_1.painting then
			slot0_1.painting:TriggerEventAtFirstTime()
		end
	end)
	slot0_1:bind(NewMainScene.ENTER_SILENT_VIEW, function ()
		slot0_1.cg.blocksRaycasts = false
		slot0_1.silentFlag = true

		for slot3, slot4 in ipairs(slot0_1.paintings) do
			slot4:PauseForSilent()
		end
	end)
	slot0_1:bind(NewMainScene.EXIT_SILENT_VIEW, function ()
		slot0_1.cg.blocksRaycasts = true
		slot0_1.silentFlag = false

		for slot3, slot4 in ipairs(slot0_1.paintings) do
			slot4:ResumeForSilent()
		end
	end)
	slot0_1:bind(NewMainScene.RESET_L2D, function ()
		if not slot0_1.painting then
			return
		end

		if not isa(slot0_1.painting, MainLive2dPainting) then
			return
		end

		slot0_1.painting:ResetState()
	end)
	slot0_1:bind(NewMainScene.STORY_BEGIN, function ()
		if slot0_1.painting then
			slot0_1.painting:Pause()
		end
	end)
	slot0_1:bind(NewMainScene.STORY_END, function ()
		if slot0_1.painting then
			slot0_1.painting:Resume()
		end
	end)
	slot0_1:bind(NewMainScene.PAINTING_LOAD_COMPLETE, function ()
		slot0_1:MakePaintingFadeIn()
	end)
end

slot0_0.OnChatStateChange = function(slot0, slot1)
	if not slot1 then
		slot0.painting:StopChatAnimtion()
	end
end

slot0_0.OnStopVoice = function(slot0)
	if slot0.painting then
		slot0.painting:OnStopVoice()
	end
end

slot0_0.MakePaintingFadeIn = function(slot0_1)
	local slot1, slot4
	if not slot0_1.painting then
		return
	end

	if not slot0_1._paintingManager then
		return
	end

	slot1 = slot0_1.painting:GetPaintingTransform()

	if slot1 == nil then
		return
	end

	slot0_1._paintingManager:SetOpacityPainting(slot1, slot0_1:getPaintingContainer(), slot0_1:getPaintingManagerType())
	slot0_1.painting:OnPaintingFade(true)
	print("painting fade in ")

	if slot0_1._firstPaintingLoading then
		slot0_1._firstPaintingLoading = false

		slot0_1._paintingManager:RevertPaintingContainer()
		slot0_1._paintingManager:SetPaintingAlpha(1)
		slot0_1.painting:OnPaintingFade(false)
	else
		slot4 = slot0_1._paintingManager

		slot4:SetPaintingAlpha(0)

		slot4 = slot0_1._paintingManager

		slot4:SetPaintingFadeIn(function ()
			slot0_1.painting:OnPaintingFade(false)
		end)
	end
end

slot0_0.getPaintingManagerType = function(slot0)
	local slot1, slot2
	slot1 = slot0.state
	slot2 = nil

	return (slot1 ~= slot0_0.STATE_L2D and slot1 ~= slot0_0.STATE_EDUCATE_L2D or slot0._paintingManager.PAINTING_TYPE.LIVE2D) and (slot1 ~= slot0_0.STATE_SPINE_PAINTING and slot1 ~= slot0_0.STATE_EDUCATE_SPINE or slot0._paintingManager.PAINTING_TYPE.SPINE) and slot0._paintingManager.PAINTING_TYPE.MESH
end

slot0_0.getPaintingContainer = function(slot0)
	local slot1, slot2
	slot1 = slot0.state
	slot2 = nil

	if slot1 == slot0_0.STATE_L2D or slot1 == slot0_0.STATE_EDUCATE_L2D then
		return slot0.l2dContainer
	elseif slot1 == slot0_0.STATE_SPINE_PAINTING or slot1 == slot0_0.STATE_EDUCATE_SPINE then
		return slot0.spineContainer
	else
		return slot0.meshContainer
	end
end

slot0_0.IsLive2DState = function(slot0)
	return slot0_0.STATE_L2D == slot0.state
end

slot0_0.IsLoading = function(slot0)
	if slot0.painting and slot0.painting:IsLoading() then
		return true
	end

	return false
end

slot0_0.Init = function(slot0_1, slot1, slot2, slot3, slot4_1)
	local slot5, slot6
	if slot0_1:ShouldReLoad(slot1) then
		slot0_1.shift = slot2 or slot0_1.shift

		assert(slot0_1.shift)

		slot0_1.ship = slot1
		slot0_1.anim = slot3
		slot5, slot6 = slot0_0.GetAssistantStatus(slot1)
		slot0_1.painting = slot0_1.paintings[slot5]
		slot0_1.state = slot5
		slot0_1.skinId = slot0_1.ship:getSkinId()
		slot0_1.bgToggle = PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot1:getPainting(), 0)

		slot0_1:Reload(function ()
			local slot0, slot1, slot2
			if slot0_1._paintingManager and slot0_1.painting then
				slot0 = slot0_1.painting:GetPaintingTransform()
				slot1 = slot0_1:getPaintingManagerType()
				slot2 = slot0_1:getPaintingContainer()

				if slot0 then
					slot0_1._paintingManager:SetOpacityPainting(slot0, slot2, slot1)
					slot0_1.painting:OnPaintingFade(true)
				end
			end

			slot0_1:InitShipShift()

			if slot4_1 then
				slot4_1()

				slot4_1 = nil
			end
		end)
	else
		slot0_1.shift = slot2 or slot0_1.shift

		assert(slot0_1.shift)
		slot0_1.painting:Resume()
		slot0_1:InitShipShift()

		if slot4_1 then
			slot4_1()

			slot4_1 = nil
		end
	end
end

slot0_0.InitShipShift = function(slot0)
	local slot2
	slot1 = slot0.shift
	slot2 = slot0.ship

	if slot0.anim then
		slot0:AdjustPositionWithAnim(slot2)
	else
		slot0:AdjustPosition(slot2)
	end

	slot0.painting:SetShift(slot0.shift)
end

slot0_0.Reload = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = function()
		print("开始加载舰船 = " .. slot0_1.ship:getPainting())

		slot0_1._paintingFadeFlag = false

		if slot0_1._loadingPainting then
			if slot0_1._paintingManager then
				slot0_1._paintingManager:DisablePainting()
			end

			slot0_1._loadingPainting:Unload()
		end

		slot0_1.painting:Load(slot0_1.ship, slot1_1)

		slot0_1._loadingPainting = slot0_1.painting
	end

	if slot0_1._paintingManager and not slot0_1._paintingFadeFlag then
		slot3 = slot0_1.painting

		slot3:OnPaintingFade(true)

		slot3 = slot0_1._paintingManager

		slot3:SetLoading(true)
		seriesAsync({
			function (slot0)
				onDelayTick(slot0, 0.2)
			end,
			function (slot0)
				if isa(slot0_1.painting, MainLive2dPainting) then
					pg.Live2DMgr.GetInstance():preloadL2dModelAsync(slot0_1.ship:getPainting(), slot0)
				else
					slot0()
				end
			end,
			function (slot0)
				if slot0_1._paintingManager then
					slot0_1._paintingManager:SetLoading(false)

					slot0_1._paintingFadeFlag = true

					slot0_1._paintingManager:SetPaintingFadeOut(slot0)
					slot0_1.painting:OnPaintingFade(false)
				end
			end
		}, slot2)
	else
		slot2()
	end
end

slot0_0.Refresh = function(slot0, slot1, slot2, slot3)
	slot0:Init(slot1, slot2, nil, slot3)
end

slot0_0.Disable = function(slot0)
	if slot0._paintingManager then
		slot0._paintingManager:Dispose()

		slot0._paintingManager = nil
		slot0._paintingFadeFlag = false
	end

	if slot0.painting then
		slot0.painting:Pause()
	end
end

slot0_0.ShouldReLoad = function(slot0, slot1)
	local slot2, slot3
	if not slot0.painting or not slot0._loadingPainting or not slot0.ship or not slot0.state or not slot0.bgToggle then
		return true
	end

	slot2 = slot0_0.GetAssistantStatus(slot1)
	slot3 = PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot0._loadingPainting.paintingName, 0)

	if slot0.skinId == slot0.ship:getSkinId() and slot1.id == slot0.ship.id and slot0.state == slot2 and slot0.bgToggle == slot3 and slot1:GetRecordPosKey() == slot0.ship:GetRecordPosKey() and not slot0.reloadOnResume then
		print("不加载舰船 = " .. slot1:getPainting())

		return false
	else
		if slot0.reloadOnResume then
			slot0.reloadOnResume = false
		end

		return true
	end
end

slot0_0.SetOnceLoadedCall = function(slot0, slot1)
	slot0.painting:SetOnceLoadedCall(slot1)
end

slot0_0.PlayChangeSkinActionIn = function(slot0, slot1)
	slot0.painting:PlayChangeSkinActionIn(slot1)
end

slot0_0.PlayChangeSkinActionOut = function(slot0, slot1)
	slot0.painting:PlayChangeSkinActionOut(slot1)
end

slot0_0.AdjustPositionWithAnim = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	LeanTween.cancel(go(slot0_1._tf))
	LeanTween.cancel(go(slot0_1._bgTf))

	slot2 = slot0_1:GetPositionAndScale(slot1_1)

	LeanTween.moveLocal(go(slot0_1._tf), slot2, 0.3):setEase(LeanTweenType.easeInOutExpo)
	LeanTween.moveLocal(go(slot0_1._bgTf), slot2, 0.3):setEase(LeanTweenType.easeInOutExpo)

	slot3, slot4 = slot0_1.shift:GetSpineShift()

	LeanTween.moveLocal(go(slot0_1.spineContainer), slot3, 0.3):setEase(LeanTweenType.easeInOutExpo)

	slot5, slot6 = slot0_1.shift:GetL2dShift()

	if slot0_1.painting:IslimitYPos() then
		slot5.y = slot0_1.painting:GetHalfBodyOffsetY()
	end

	slot7 = LeanTween.moveLocal(go(slot0_1.l2dContainer), slot5, 0.3)
	slot7 = slot7:setEase(LeanTweenType.easeInOutExpo)

	slot7:setOnComplete(System.Action(function ()
		slot0_1:AdjustPosition(slot1_1)
	end))
end

slot0_0.AdjustPosition = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot7, slot8, slot9, slot10
	slot2, slot3 = slot0:GetPositionAndScale(slot1)
	slot0._tf.anchoredPosition = slot2
	slot0._bgTf.anchoredPosition = slot2
	slot4, slot5 = slot0.shift:GetL2dShift()

	if slot0.painting:IslimitYPos() then
		slot4.y = slot0.painting:GetHalfBodyOffsetY()
	end

	slot0.l2dContainer.anchoredPosition = slot4
	slot0.spineContainer.anchoredPosition, slot7 = slot0.shift:GetSpineShift()
	slot8, slot9, slot10 = getProxy(SettingsProxy):getSkinPosSetting(slot1)

	if slot10 then
		slot0._bgTf.localScale = Vector3(slot10, slot10, 1)
		slot0._tf.localScale = Vector3(slot10, slot10, 1)
	elseif slot0.state == slot0_0.STATE_L2D then
		slot0._bgTf.localScale = slot5
		slot0._tf.localScale = slot5
	elseif slot0.state == slot0_0.STATE_SPINE_PAINTING then
		slot0._bgTf.localScale = slot7
		slot0._tf.localScale = slot7
	else
		slot0._bgTf.localScale = slot3
		slot0._tf.localScale = slot3
	end

	if slot0._paintingManager then
		slot0._paintingManager:ResetPaintingContainerOffset(slot0.l2dContainer.anchoredPosition, slot0.spineContainer.anchoredPosition, slot0.meshContainer.anchoredPosition)
	end
end

slot0_0.GetPositionAndScale = function(slot0, slot1)
	slot2, slot3, slot4 = getProxy(SettingsProxy):getSkinPosSetting(slot1)
	slot5 = Vector3(0, 0, 0)
	slot6 = Vector3(1, 1, 1)

	if slot2 then
		slot5 = Vector3(slot2, slot3, 0)
		slot6 = Vector3(slot4, slot4, 1)
	else
		slot5, slot6 = slot0.shift:GetMeshImageShift()
	end

	return slot5, slot6
end

slot0_0.GetAssistantStatus = function(slot0)
	local slot1, slot2, slot4, slot5, slot6, slot7
	slot1 = slot0:getPainting()
	slot2 = getProxy(SettingsProxy)
	slot4 = checkABExist(HXSet.autoHxShiftPath("spinepainting/" .. slot1))
	slot5 = HXSet.autoHxShiftPath("live2d/" .. slot1)
	slot6 = slot0_0.Live2dIsDownload(slot5) and checkABExist(slot5)
	slot7 = slot2:getCharacterSetting(slot0.id, SHIP_FLAG_BG)

	if isa(slot0, VirtualCgCharShip) then
		return slot0_0.STATE_CG, false
	end

	if slot2:getCharacterSetting(slot0.id, SHIP_FLAG_L2D) and slot6 then
		return isa(slot0, VirtualEducateCharShip) and slot0_0.STATE_EDUCATE_L2D or slot0_0.STATE_L2D, slot7
	elseif slot2:getCharacterSetting(slot0.id, SHIP_FLAG_SP) and slot4 then
		return isa(slot0, VirtualEducateCharShip) and slot0_0.STATE_EDUCATE_SPINE or slot0_0.STATE_SPINE_PAINTING, slot7
	elseif isa(slot0, VirtualEducateCharShip) then
		return slot0_0.STATE_EDUCATE_CHAR, slot7
	else
		return slot0_0.STATE_PAINTING, slot7
	end
end

slot0_0.OnBoundChange = function(slot0)
	if slot0.painting then
		slot0.painting:UpdateBound()
	end
end

slot0_0.Live2dIsDownload = function(slot0)
	local slot2
	slot2 = GroupHelper.GetGroupMgrByName("L2D"):CheckF(slot0)

	return slot2 == DownloadState.None or slot2 == DownloadState.UpdateSuccess
end

slot0_0.Fold = function(slot0, slot1, slot2)
end

slot0_0.EnableOrDisableScale = function(slot0, slot1)
	slot0.painting:EnableOrDisableMove(slot1)
	slot0.painting:OnEnablePartScale(slot1)
end

slot0_0.EnableOrDisableMove = function(slot0, slot1)
	slot0.painting:EnableOrDisableMove(slot1)

	if slot1 then
		slot0:EnableDragAndZoom()
	else
		slot0:DisableDragAndZoom()
	end
end

slot0_0.OnAsmrTurnning = function(slot0, slot1)
	slot0.painting:OnAsmrTurnning(slot1)
end

slot0_0.EnableDragAndZoom = function(slot0_1)
	local slot3, slot1_1, slot2_1, slot4_1
	slot0_1.isEnableDrag = true
	slot1_1 = slot0_1._tf.parent.gameObject
	slot2_1 = GetOrAddComponent(slot1_1, typeof(PinchZoom))
	slot3 = GetOrAddComponent(slot1_1, typeof(EventTriggerListener))
	slot4_1 = Vector3(0, 0, 0)

	slot3:AddBeginDragFunc(function (slot0, slot1)
		if Application.isEditor and Input.GetMouseButton(2) then
			return
		end

		if slot2_1.processing then
			return
		end

		setButtonEnabled(slot1_1, false)

		if Input.touchCount > 1 then
			return
		end

		slot4_1 = slot0_1._tf.localPosition - slot0_0.Screen2Local(slot1_1.transform.parent, slot1.position)
	end)
	slot3:AddDragFunc(function (slot0, slot1)
		local slot2, slot3
		if Application.isEditor and Input.GetMouseButton(2) then
			return
		end

		if slot2_1.processing then
			return
		end

		if Input.touchCount > 1 then
			return
		end

		slot2 = slot0_0.Screen2Local(slot1_1.transform.parent, slot1.position)
		slot3 = nil
		slot0_1._tf.localPosition = slot0_1.painting:IslimitYPos() and Vector3(slot2.x, slot0_1._tf.localPosition.y, 0) + Vector3(slot4_1.x, 0, 0) or Vector3(slot2.x, slot2.y, 0) + slot4_1
		slot0_1._bgTf.localPosition = slot0_1.bgOffset + slot0_1._tf.localPosition
	end)
	slot3:AddDragEndFunc(function ()
		setButtonEnabled(slot1_1, true)
	end)

	if not slot0_1.painting:IslimitYPos() then
		slot2_1.enabled = true
	end

	slot3.enabled = true
	Input.multiTouchEnabled = true
	slot0_1.cg.blocksRaycasts = false

	slot0_1:AdjustPosition(slot0_1.ship)
end

slot0_0.DisableDragAndZoom = function(slot0)
	if slot0.isEnableDrag then
		slot1 = slot0._tf.parent:GetComponent(typeof(EventTriggerListener))

		ClearEventTrigger(slot1)

		slot1.enabled = false
		slot0._tf.parent:GetComponent(typeof(PinchZoom)).enabled = false
		slot0.cg.blocksRaycasts = true
		slot0.isEnableDrag = false
	end

	slot0:AdjustPosition(slot0.ship)
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)

	if slot0._paintingManager then
		slot0._paintingManager:Dispose()

		slot0._paintingManager = nil
	end

	slot0:DisableDragAndZoom()

	if slot0.painting then
		slot0.painting:Unload()
	end

	slot0.painting = nil
	slot0._loadingPainting = nil

	for slot4, slot5 in ipairs(slot0.paintings) do
		slot5:Dispose()
	end

	slot0.paintings = nil
end

slot0_0.Screen2Local = function(slot0, slot1)
	slot4 = LuaHelper.ScreenToLocal(slot0:GetComponent("RectTransform"), slot1, GameObject.Find("UICamera"):GetComponent("Camera"))

	return Vector3(slot4.x, slot4.y, 0)
end

return slot0_0
