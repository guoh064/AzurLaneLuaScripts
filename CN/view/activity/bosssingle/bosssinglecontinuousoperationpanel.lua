slot0 = class("BossSingleContinuousOperationPanel", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "BossSingleContinuousOperationUI"
end

slot0.init = function(slot0)
	slot0.btnOn = slot0._tf:Find("Panel/On")
	slot0.btnOff = slot0._tf:Find("Panel/Off")
	slot0.slider = slot0._tf:Find("Panel/Slider")
	slot0._ratioFitter = GetComponent(slot0._tf, typeof(AspectRatioFitter))

	setText(slot0.btnOff:Find("common/Text"), i18n("multiple_sorties_stopped"))
end

slot0.UpdateAutoFightMark = function(slot0)
	slot1 = slot0.contextData.autoFlag

	setActive(slot0.btnOn, slot1)
	setActive(slot0.btnOff, not slot1)
end

slot0.didEnter = function(slot0_1)
	slot0_1.contextData.autoFlag = defaultValue(slot0_1.contextData.autoFlag, true)

	onButton(slot0_1, slot0_1.btnOn, function ()
		slot0_1.contextData.autoFlag = false

		slot0_1:UpdateAutoFightMark()
		pg.TipsMgr.GetInstance():ShowTips(i18n("multiple_sorties_stop_tip"))
		slot0_1:emit(BattleMediator.HIDE_ALL_BUTTONS, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnOff, function ()
		slot0_1.contextData.autoFlag = true

		slot0_1:UpdateAutoFightMark()
		pg.TipsMgr.GetInstance():ShowTips(i18n("multiple_sorties_resume_tip"))
		slot0_1:emit(BattleMediator.HIDE_ALL_BUTTONS, false)
	end, SFX_PANEL)

	slot0_1._ratioFitter.aspectRatio = pg.CameraFixMgr.GetInstance():GetBattleUIRatio()

	slot0_1:UpdateAutoFightMark()
	slot0_1:UpdateBattleTimes()
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)
end

slot0.UpdateBattleTimes = function(slot0)
	slot2 = slot0.contextData.totalBattleTimes

	setText(slot0.btnOn:Find("Text"), slot2 - slot0.contextData.continuousBattleTimes + 1 .. "/" .. slot2)
	setActive(slot0.slider, false)
	setActive(slot0.btnOff:Find("small"), true)
	setActive(slot0.btnOff:Find("common"), false)
end

slot0.OnEnterBattleResult = function(slot0)
	setActive(slot0.btnOff:Find("small"), false)
	setActive(slot0.btnOff:Find("common"), true)
end

slot0.AnimatingSlider = function(slot0_1)
	local slot1
	setActive(slot0_1.slider, true)

	slot1 = slot0_1:managedTween(LeanTween.value, function ()
		slot0_1:emit(BossSingleContinuousOperationMediator.ON_REENTER)
	end, go(slot0_1.slider), 1, 0, 5)

	slot1:setOnUpdate(System.Action_float(function (slot0)
		setSlider(slot0_1.slider, 0, 1, slot0)
	end))
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0.onBackPressed = function(slot0)
	slot0:emit(GAME.PAUSE_BATTLE)
end

return slot0
