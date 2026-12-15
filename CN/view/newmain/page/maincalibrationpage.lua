local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("MainCalibrationPage", import("view.base.BaseSubView"))
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3

slot0_0.getUIName = function(slot0)
	return "MainCalibrationUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.moveBtn = slot0._tf:Find("move")
	slot0.setBtn = slot0._tf:Find("set")
	slot0.scaleSetBtn = slot0._tf:Find("scale_set")
	slot0.backBtn = slot0._tf:Find("back")
	slot0.scaleContent = slot0._tf:Find("scale_content")
	slot0.resetBtn = slot0._tf:Find("reset")
	slot0.saveBtn = slot0._tf:Find("save")
	slot0.bgImage = slot0._tf:Find("adapt/bg"):GetComponent(typeof(Image))
	slot0.paintingTF = slot0._parentTf:Find("paint")
	slot0._bgTf = slot0._parentTf:Find("paintBg")
	slot0.l2dContainer = slot0.paintingTF:Find("live2d")
	slot0.spineContainer = slot0.paintingTF:Find("spinePainting")
	slot0.setBtnX = slot0.setBtn.localPosition.x
	slot0.scaleSetBtnX = slot0.scaleSetBtn.localPosition.x
	slot0.btnSelectX = slot0.moveBtn.localPosition.x
	slot0.showing = false
	slot0.pageCG = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
	slot0.pageCG.ignoreParentGroups = true
	slot0.pageCG.interactable = true
	slot0.pageCG.blocksRaycasts = true
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.stateType = 0

	onButton(slot0_1, slot0_1._parentTf, function ()
		if slot0_1.stateType > 0 then
			return
		end

		if slot0_1.showing then
			slot0_1:exitToggle()
			slot0_1:emit(NewMainScene.FOLD, false)
		end
	end)
	onToggle(slot0_1, slot0_1.moveBtn, function (slot0)
		local slot1, slot2
		slot1 = slot0_1
		slot2 = slot0 and slot2_0
		slot1.stateType = slot2 or slot1_0

		slot0_1:updateState()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.setBtn, function (slot0)
		local slot1, slot2
		slot1 = slot0_1
		slot2 = slot0 and slot3_0
		slot1.stateType = slot2 or slot1_0

		slot0_1:updateState()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.scaleSetBtn, function (slot0)
		local slot1, slot2
		slot1 = slot0_1
		slot2 = slot0 and slot4_0
		slot1.stateType = slot2 or slot1_0

		slot0_1:updateState()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:exitToggle()
		slot0_1:emit(NewMainScene.FOLD, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.saveBtn, function ()
		slot0_1:SavePostion()
		slot0_1:updateState()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetBtn, function ()
		if slot0_1.stateType == slot3_0 then
			slot0_1:ResetPostion()
		elseif slot0_1.stateType == slot4_0 then
			slot0_1:emit(NewMainScene.RESET_PAITING_SCALE)
		end
	end, SFX_PANEL)
	slot0_1:bind(NewMainScene.SET_SCALE_PART_CONTENT, function (slot0, slot1)
		setParent(slot1, slot0_1.scaleContent, true)
	end)
end

slot0_0.Move = function(slot0, slot1)
	setToggleEnabled(slot0.setBtn, not slot1)
	slot0:emit(NewMainScene.ENABLE_PAITING_MOVE, slot1)
end

slot0_0.exitToggle = function(slot0)
	if slot0.stateType == slot2_0 then
		triggerToggle(slot0.moveBtn, false)
	elseif slot0.stateType == slot3_0 then
		triggerToggle(slot0.setBtn, false)
	elseif slot0.stateType == slot4_0 then
		triggerToggle(slot0.scaleSetBtn, false)
	end

	slot0.stateType = slot1_0
end

slot0_0.updateState = function(slot0_1)
	local slot3
	setActive(slot0_1.moveBtn, slot0_1.stateType == slot1_0)
	setActive(slot0_1.setBtn, slot0_1.stateType == slot1_0)
	setActive(slot0_1.scaleSetBtn, slot0_1.stateType == slot1_0 and not slot0_1.hideScaleSet)
	setActive(slot0_1.scaleContent, false)

	if slot0_1.stateType == slot2_0 then
		setActive(slot0_1.moveBtn, true)
	elseif slot0_1.stateType == slot3_0 then
		setActive(slot0_1.setBtn, true)
	elseif slot0_1.stateType == slot4_0 then
		setActive(slot0_1.scaleContent, true)
		setActive(slot0_1.scaleSetBtn, true)
	end

	setActive(slot0_1.backBtn, slot0_1.stateType == slot1_0)
	setActive(slot0_1.resetBtn, slot2_0 < slot0_1.stateType)
	setActive(slot0_1.saveBtn, slot2_0 < slot0_1.stateType)

	slot0_1.bgImage.enabled = slot0_1.stateType ~= slot1_0 and slot0_1.stateType ~= slot2_0

	if slot0_1.stateType > 0 then
		if slot0_1.stateType == slot2_0 then
			LeanTween.moveLocalX(slot0_1.moveBtn.gameObject, slot0_1.btnSelectX, 0.2)
		elseif slot0_1.stateType == slot3_0 then
			LeanTween.moveLocalX(slot0_1.setBtn.gameObject, slot0_1.btnSelectX, 0.2)
		elseif slot0_1.stateType == slot4_0 then
			LeanTween.moveLocalX(slot0_1.scaleSetBtn.gameObject, slot0_1.btnSelectX, 0.2)
		end
	else
		LeanTween.moveLocalX(slot0_1.moveBtn.gameObject, slot0_1.btnSelectX, 0.2)
		LeanTween.moveLocalX(slot0_1.setBtn.gameObject, slot0_1.setBtnX, 0.2)
		LeanTween.moveLocalX(slot0_1.scaleSetBtn.gameObject, slot0_1.scaleSetBtnX, 0.2)
	end

	if slot0_1.stateType == slot1_0 then
		slot0_1:emit(NewMainScene.ENABLE_PAITING_MOVE, false)
		slot0_1:emit(NewMainScene.ENABLE_PAITING_SCALE, false)
	elseif slot0_1.stateType == slot2_0 or slot0_1.stateType == slot3_0 then
		slot0_1:emit(NewMainScene.ENABLE_PAITING_MOVE, true)
	elseif slot0_1.stateType == slot4_0 then
		slot0_1:emit(NewMainScene.ENABLE_PAITING_SCALE, true)
	end

	slot3 = LeanTween.value(slot0_1.backBtn.gameObject, slot0_1.stateType > 1 and 0 or -150, slot0_1.stateType > 1 and -150 or 0, 0.3):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.resetBtn.anchoredPosition = Vector2(slot0, slot0_1.resetBtn.anchoredPosition.y)
		slot0_1.saveBtn.anchoredPosition = Vector2(slot0, slot0_1.saveBtn.anchoredPosition.y)
	end))
end

slot0_0.SetPostion = function(slot0_1, slot1_1)
	local slot2, slot6
	slot2 = function()
		setActive(slot0_1.moveBtn, not slot1_1)
		setActive(slot0_1.backBtn, not slot1_1)
		setActive(slot0_1.scaleSetBtn, not slot1_1)
	end

	slot0_1.bgImage.enabled = slot1_1

	LeanTween.moveLocalX(slot0_1.setBtn.gameObject, slot1_1 and slot0_1.moveBtn.localPosition.x or slot0_1.setBtnX, 0.2)

	slot6 = LeanTween.value(slot0_1.backBtn.gameObject, slot1_1 and 0 or -150, slot1_1 and -150 or 0, 0.3):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.resetBtn.anchoredPosition = Vector2(slot0, slot0_1.resetBtn.anchoredPosition.y)
		slot0_1.saveBtn.anchoredPosition = Vector2(slot0, slot0_1.saveBtn.anchoredPosition.y)
	end))

	if slot1_1 then
		slot2()
	else
		slot6:setOnComplete(System.Action(slot2))
	end

	slot0_1:emit(NewMainScene.ENABLE_PAITING_MOVE, slot1_1)
end

slot0_0.SavePostion = function(slot0_1)
	local slot1, slot3, slot4
	if slot0_1.stateType == slot3_0 then
		local slot1_1, slot2_1
		slot1_1 = slot0_1.paintingTF.anchoredPosition
		slot2_1 = slot0_1.paintingTF.localScale.x
		slot3 = slot0_1.flagShip:getSkinId()
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			content = i18n("secretary_pos_save"),
			onYes = function ()
				getProxy(SettingsProxy):setSkinPosSetting(slot0_1.flagShip, slot1_1.x, slot1_1.y, slot2_1)
				pg.TipsMgr.GetInstance():ShowTips(i18n("secretary_pos_save_success"))
				slot0_1:exitToggle()
				slot0_1:emit(NewMainScene.FOLD, false)
			end
		})

		return
	end

	if slot0_1.stateType == slot4_0 then
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			content = i18n("secretary_pos_save"),
			onYes = function ()
				slot0_1:emit(NewMainScene.SAVE_PART_SCALE)
				pg.TipsMgr.GetInstance():ShowTips(i18n("secretary_pos_save_success"))
				slot0_1:exitToggle()
				slot0_1:emit(NewMainScene.FOLD, false)
			end
		})
	end
end

slot0_0.ResetPostion = function(slot0)
	local slot1
	getProxy(SettingsProxy):resetSkinPosSetting(slot0.flagShip)

	slot1 = MainPaintingView.GetAssistantStatus(slot0.flagShip)
	slot2, slot3 = slot0.shift:GetMeshImageShift()
	slot0.paintingTF.anchoredPosition = slot2
	slot0._bgTf.anchoredPosition = slot2
	slot4, slot5 = slot0.shift:GetL2dShift()

	if MainPaintingShift.IsLimitYPos(slot0.flagShip:getPainting()) then
		slot4.y = MainPaintingShift.GetHalfBodyOffsetY(slot0.paintingTF.parent, slot0.l2dContainer)
	end

	slot0.l2dContainer.anchoredPosition = slot4
	slot0.spineContainer.anchoredPosition, slot7 = slot0.shift:GetSpineShift()

	if slot1 == MainPaintingView.STATE_L2D then
		slot0._bgTf.localScale = slot5
		slot0.paintingTF.localScale = slot5
	elseif slot1 == MainPaintingView.STATE_SPINE_PAINTING then
		slot0._bgTf.localScale = slot7
		slot0.paintingTF.localScale = slot7
	else
		slot0._bgTf.localScale = slot3
		slot0.paintingTF.localScale = slot3
	end
end

slot0_0.ShowOrHide = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6
	slot0.flagShip = slot2
	slot0.showing = slot1
	slot5 = MainPaintingView.GetAssistantStatus(slot0.flagShip)
	slot0.hideScaleSet = true
	slot6 = pg.ship_skin_template[slot0.flagShip:getSkinId()].part_scale

	if slot5 == MainPaintingView.STATE_PAINTING and slot6.paint and #slot6.paint > 0 then
		slot0.hideScaleSet = false
	elseif slot5 == MainPaintingView.STATE_SPINE_PAINTING and slot6.spine and #slot6.spine > 0 then
		slot0.hideScaleSet = false
	end

	if slot1 then
		slot0:Show(slot3)
		slot0:UpdateBg(slot4)
		slot0:updateState()
	else
		slot0:Hide()
	end
end

slot0_0.UpdateBg = function(slot0_1, slot1)
	if slot1 == slot0_1.bgName then
		return
	end

	LoadSpriteAsync("clutter/" .. slot1, "", function (slot0)
		if slot0_1.exited then
			return
		end

		slot0_1.bgImage.sprite = slot0
	end)

	slot0_1.bgName = slot1
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.shift = slot1

	slot0:DoBottomAnimation(0, 100)
	slot0:DoLeftAnimation(0, -150, function ()
	end)
end

slot0_0.DoLeftAnimation = function(slot0_1, slot1, slot2, slot3)
	LeanTween.value(slot0_1.backBtn.gameObject, slot1, slot2, 0.3):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.backBtn.anchoredPosition = Vector2(slot0, slot0_1.backBtn.anchoredPosition.y)
	end)):setOnComplete(System.Action(slot3))
end

slot0_0.DoBottomAnimation = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = LeanTween.value(slot0_1.moveBtn.gameObject, slot1, slot2, 0.3)

	slot3:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.moveBtn.anchoredPosition = Vector2(slot0_1.moveBtn.anchoredPosition.x, slot0)
		slot0_1.setBtn.anchoredPosition = Vector2(slot0_1.setBtn.anchoredPosition.x, slot0)
		slot0_1.scaleSetBtn.anchoredPosition = Vector2(slot0_1.scaleSetBtn.anchoredPosition.x, slot0)
	end))
end

slot0_0.Hide = function(slot0_1)
	slot0_1:DoBottomAnimation(100, 0)
	slot0_1:DoLeftAnimation(-150, 0, function ()
		slot0_0.super.Hide(slot0_1)
	end)
end

slot0_0.Reset = function(slot0)
	slot0_0.super.Reset(slot0)

	slot0.exited = false
end

slot0_0.OnDestroy = function(slot0)
	slot0.exited = true
	slot0.bgName = nil
end

return slot0_0
