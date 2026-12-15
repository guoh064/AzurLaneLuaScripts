local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleWeaponButton")
slot0_0.Battle.BattleWeaponButton = slot1_0
slot1_0.__name = "BattleWeaponButton"
slot1_0.ICON_BY_INDEX = {
	"cannon",
	"torpedo",
	"aircraft",
	"submarine",
	"dive",
	"rise",
	"boost",
	"switch",
	"special",
	"aamissile",
	"meteor",
	"pointairstrike"
}

slot1_0.Ctor = function(slot0)
	slot0_0.EventListener.AttachEventListener(slot0)

	slot0.eventTriggers = {}
end

slot1_0.ConfigCallback = function(slot0, slot1, slot2, slot3, slot4)
	slot0._downFunc = slot1
	slot0._upFunc = slot2
	slot0._cancelFunc = slot3
	slot0._emptyFunc = slot4
end

slot1_0.SetActive = function(slot0, slot1)
	SetActive(slot0._skin, slot1)
end

slot1_0.SetJam = function(slot0, slot1)
	SetActive(slot0._jam, slot1)
	SetActive(slot0._icon, not slot1)
	SetActive(slot0._progress, not slot1)
end

slot1_0.SwitchIcon = function(slot0, slot1, slot2)
	local slot3, slot4
	slot0._iconIndex = slot1
	slot3 = slot1_0.ICON_BY_INDEX[slot1]
	slot4 = slot2 or slot0_0.Battle.BattleState.GetCombatSkinKey()

	if slot4 ~= "Standard" then
		slot4 = ""
	end

	setImageSprite(slot0._unfill, LoadSprite("ui/CombatUI" .. slot4 .. "_atlas", "weapon_unfill_" .. slot3))
	setImageSprite(slot0._filled, LoadSprite("ui/CombatUI" .. slot4 .. "_atlas", "filled_combined_" .. slot3))

	return slot4, slot3
end

slot1_0.SwitchIconEffect = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1_0.ICON_BY_INDEX[slot1]
	slot4 = slot2 or slot0_0.Battle.BattleState.GetCombatSkinKey()

	if slot4 ~= "Standard" then
		slot4 = ""
	end

	setImageSprite(slot0._filledEffect, LoadSprite("ui/CombatUI" .. slot4 .. "_atlas", "filled_effect_" .. slot3), true)
	setImageSprite(slot0._jam, LoadSprite("ui/CombatUI" .. slot4 .. "_atlas", "skill_jam_" .. slot3), true)
end

slot1_0.ConfigSkin = function(slot0_1, slot1)
	local slot2
	slot0_1._skin = slot1
	slot0_1._btn = slot1:Find("ActCtl")
	slot0_1._block = slot1:Find("ActCtl/block").gameObject
	slot0_1._progress = slot1:Find("ActCtl/skill_progress")
	slot0_1._progressBar = slot0_1._progress:GetComponent(typeof(Image))
	slot0_1._icon = slot1:Find("ActCtl/skill_icon")
	slot0_1._filled = slot0_1._icon:Find("filled")
	slot0_1._unfill = slot0_1._icon:Find("unfill")
	slot0_1._count = slot1:Find("ActCtl/Count")
	slot0_1._text = slot0_1._count:Find("CountText")
	slot0_1._selected = slot1:Find("ActCtl/selected")
	slot0_1._unSelect = slot1:Find("ActCtl/unselect")
	slot0_1._filledEffect = slot1:Find("ActCtl/filledEffect")
	slot0_1._jam = slot1:Find("ActCtl/jam")
	slot0_1._countTxt = slot0_1._text:GetComponent(typeof(Text))

	slot1.gameObject:SetActive(true)
	slot0_1._block:SetActive(false)
	slot0_1._progress.gameObject:SetActive(true)

	slot2 = slot0_1._filledEffect.gameObject

	slot2:SetActive(false)
	slot2:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
		SetActive(slot0_1._filledEffect, false)
	end)

	slot0_1._animtor = slot1:GetComponent(typeof(Animator))
	slot0_1._bgEff = slot1:Find("ActCtl/bg_eff")
	slot0_1._gizmos1 = slot1:Find("ActCtl/gizmos_1")
	slot0_1._gizmosXue = slot1:Find("ActCtl/gizmos_xue")
end

slot1_0.GetSkin = function(slot0)
	return slot0._skin
end

slot1_0.Enabled = function(slot0, slot1)
	slot2 = GetComponent(slot0._btn, "EventTriggerListener")
	slot3 = GetComponent(slot0._block, "EventTriggerListener")
	slot0.eventTriggers[slot2] = true
	slot0.eventTriggers[slot3] = true
	slot2.enabled = slot1
	slot3.enabled = slot1
end

slot1_0.Disable = function(slot0)
	local slot2
	if slot0._cancelFunc then
		slot0._cancelFunc()
	end

	slot0:OnUnSelect()

	slot2 = GetComponent(slot0._block, "EventTriggerListener")
	GetComponent(slot0._btn, "EventTriggerListener").enabled = false
	slot2.enabled = false
end

slot1_0.OnSelected = function(slot0)
	SetActive(slot0._unSelect, false)
	SetActive(slot0._selected, true)
end

slot1_0.OnUnSelect = function(slot0)
	SetActive(slot0._selected, false)
	SetActive(slot0._unSelect, true)
end

slot1_0.OnFilled = function(slot0)
	SetActive(slot0._filled, true)
	SetActive(slot0._unfill, false)
end

slot1_0.OnUnfill = function(slot0)
	SetActive(slot0._filled, false)
	SetActive(slot0._unfill, true)
end

slot1_0.OnfilledEffect = function(slot0)
	SetActive(slot0._filledEffect, true)
end

slot1_0.OnOverLoadChange = function(slot0, slot1)
	local slot2
	if slot0._progressInfo:IsOverLoad() then
		slot0._block:SetActive(true)
		slot0:OnUnfill()
	else
		slot0._block:SetActive(false)
		slot0:OnFilled()

		if slot1 and slot1.Data then
			slot2 = slot1.Data.preCast

			if slot2 then
				if slot2 == 0 then
					quickCheckAndPlayAnimator(slot0._skin, "weapon_button_progress_filled")
				elseif slot2 > 0 then
					quickCheckAndPlayAnimator(slot0._skin, "weapon_button_progress_charge")
				end
			end
		end
	end

	if slot1 and slot1.Data and slot1.Data.postCast then
		quickCheckAndPlayAnimator(slot0._skin, "weapon_button_progress_use")
	end

	if slot0._progressInfo:GetTotal() > 0 then
		slot0:updateProgressBar()
	end
end

slot1_0.SetProgressActive = function(slot0, slot1)
	slot0._progress.gameObject:SetActive(slot1)
end

slot1_0.SetTextActive = function(slot0, slot1)
	SetActive(slot0._count, slot1)
end

slot1_0.SetProgressInfo = function(slot0, slot1)
	slot0._progressInfo = slot1

	slot0._progressInfo:RegisterEventListener(slot0, slot0_0.Battle.BattleEvent.WEAPON_TOTAL_CHANGE, slot0.OnTotalChange)
	slot0._progressInfo:RegisterEventListener(slot0, slot0_0.Battle.BattleEvent.WEAPON_COUNT_PLUS, slot0.OnfilledEffect)
	slot0._progressInfo:RegisterEventListener(slot0, slot0_0.Battle.BattleEvent.OVER_LOAD_CHANGE, slot0.OnOverLoadChange)
	slot0._progressInfo:RegisterEventListener(slot0, slot0_0.Battle.BattleEvent.COUNT_CHANGE, slot0.OnCountChange)
	slot0:OnTotalChange()
	slot0:OnOverLoadChange()
end

slot1_0.OnCountChange = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0._progressInfo:GetCount()
	slot2 = slot0._progressInfo:GetTotal()
	slot0._countTxt.text = string.format("%d/%d", slot1, slot2)
	slot3 = slot0._progressInfo:GetCurrentWeaponIconIndex()

	if slot3 ~= slot0._iconIndex then
		slot0:SwitchIcon(slot3)
		slot0:SwitchIconEffect(slot3)
	end

	if slot0._gizmos1 then
		SetActive(slot0._gizmos1, slot1 > 0)
		SetActive(slot0._gizmosXue, slot1 == slot2)
	end
end

slot1_0.OnTotalChange = function(slot0, slot1)
	local slot2
	if slot0._progressInfo:GetTotal() <= 0 then
		slot0._block:SetActive(true)

		slot0._progressBar.fillAmount = 0

		if slot0._bgEff then
			slot0._skin:Find("ActCtl/bg_eff"):GetComponent(typeof(CanvasGroup)).alpha = 0
		end

		slot0._text:GetComponent(typeof(Text)).text = "0/0"

		slot0:SetControllerActive(false)
		slot0:OnUnfill()
		slot0:OnUnSelect()
	else
		slot0:OnCountChange()
		slot0:SetControllerActive(true)

		if slot1 then
			slot2 = slot1.Data.index

			if slot2 and slot2 == 1 then
				slot0:OnUnSelect()
			end
		end
	end
end

slot1_0.SetControllerActive = function(slot0_1, slot1)
	local slot2, slot3
	if slot0_1._isActive == slot1 then
		return
	end

	slot0_1._isActive = slot1
	slot2 = GetComponent(slot0_1._btn, "EventTriggerListener")
	slot3 = GetComponent(slot0_1._block, "EventTriggerListener")

	if slot1 then
		local slot4_1
		slot4_1 = nil

		if slot0_1._downFunc ~= nil then
			slot2:AddPointDownFunc(function ()
				slot4_1 = true

				slot0_1._downFunc()
				slot0_1:OnSelected()
			end)
		end

		if slot0_1._upFunc ~= nil then
			slot2:AddPointUpFunc(function ()
				if slot4_1 then
					slot4_1 = false

					slot0_1._upFunc()
					slot0_1:OnUnSelect()
				end
			end)
		end

		if slot0_1._cancelFunc ~= nil then
			slot2:AddPointExitFunc(function ()
				if slot4_1 then
					slot4_1 = false

					slot0_1._cancelFunc()
					slot0_1:OnUnSelect()
				end
			end)
		end

		slot3:RemovePointDownFunc()

		return
	end

	slot3:AddPointDownFunc(slot0_1._emptyFunc)
	slot2:RemovePointDownFunc()
	slot2:RemovePointUpFunc()
	slot2:RemovePointExitFunc()
end

slot1_0.InitialAnima = function(slot0_1, slot1)
	SetActive(slot0_1._btn, false)

	slot0_1._leanID = LeanTween.delayedCall(slot1, System.Action(function ()
		slot0_1._skin:GetComponent("Animator").enabled = true
		slot0_1._leanID = nil
	end))
end

slot1_0.Update = function(slot0)
	slot1 = slot0._progressInfo:GetCurrent()
	slot2 = slot0._progressInfo:GetMax()

	if slot0._progressInfo:GetTotal() > 0 and slot1 < slot2 then
		slot0:updateProgressBar()
	end
end

slot1_0.SetToCombatUIPreview = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = CombatUIPreviewer.WeaponButtonPreviewMode

	switch(slot1, {
		[slot2_1.UNFILLED] = function ()
			SetActive(slot0_1._unfill, true)
			SetActive(slot0_1._filled, false)

			slot0_1._progressBar.fillAmount = 0

			if slot0_1._bgEff then
				slot0_1._skin:Find("ActCtl/bg_eff"):GetComponent(typeof(CanvasGroup)).alpha = 0
			end

			slot0_1._countTxt.text = "0/0"

			if slot0_1._gizmos1 then
				SetActive(slot0_1._gizmos1, false)
				SetActive(slot0_1._gizmosXue, false)
			end
		end,
		[slot2_1.FILLED] = function ()
			SetActive(slot0_1._filled, true)
			SetActive(slot0_1._unfill, false)

			slot0_1._progressBar.fillAmount = 1

			if slot0_1._bgEff then
				slot0_1._skin:Find("ActCtl/bg_eff"):GetComponent(typeof(CanvasGroup)).alpha = 1
			end

			slot0_1._countTxt.text = "1/1"

			if slot0_1._gizmos1 then
				SetActive(slot0_1._gizmos1, true)
				SetActive(slot0_1._gizmosXue, true)
			end
		end,
		[slot2_1.LOOP] = function ()
			slot0_1:SetToCombatUIPreview(slot2_1.FILLED)
		end,
		[slot2_1.USABLE] = function ()
			local slot0
			slot0 = slot0_1:GetProgressFaker(1)
			slot0.current = slot0.max
			slot0.count = 1
			slot0_1._progressInfo = slot0

			slot0_1:OnCountChange()
			slot0_1:OnOverLoadChange()
		end
	})
end

slot1_0.PREVIEW_LOOP_CONFIG = {
	usableDuration = 2,
	useInterval = 1.5,
	restartDelay = 1.5,
	chargeDurations = {
		4,
		2
	}
}
slot2_0 = 0.033
slot3_0 = {
	CHARGE = 1,
	USE = 3,
	USABLE = 2
}

slot1_0.getPreviewGCD = function(slot0)
	local slot1, slot2
	slot1 = slot0.PREVIEW_LOOP_CONFIG

	if slot1.gcd then
		return slot1.gcd
	end

	slot2 = slot0_0.Battle.BattleConfig

	return ({
		slot2.ChargeWeaponConfig.GCD,
		slot2.TorpedoCFG.GCD,
		slot2.AirAssistCFG.GCD
	})[slot0._iconIndex] or slot2.TorpedoCFG.GCD
end

slot1_0.GetProgressFaker = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = {
		current = 0,
		count = 0,
		max = 1,
		total = slot1 or 1
	}

	slot2_1.GetCurrent = function()
		return slot2_1.current
	end

	slot2_1.GetMax = function()
		return slot2_1.max
	end

	slot2_1.GetCount = function()
		return slot2_1.count
	end

	slot2_1.GetTotal = function()
		return slot2_1.total
	end

	slot2_1.IsOverLoad = function()
		return slot2_1.current < slot2_1.max or slot2_1.count < 1
	end

	slot2_1.GetCurrentWeaponIconIndex = function()
		return slot0_1._iconIndex
	end

	slot2_1.RegisterEventListener = function()
	end

	slot2_1.UnregisterEventListener = function()
	end

	return slot2_1
end

slot1_0.StartCombatUIPreviewLoop = function(slot0)
	local slot2
	slot2 = slot0:GetProgressFaker(#slot0.PREVIEW_LOOP_CONFIG.chargeDurations)
	slot0._progressInfo = slot2
	slot0._previewProgress = slot2

	slot0:enterCombatUIPreviewStep(slot3_0.CHARGE)
end

slot1_0.StopCombatUIPreviewLoop = function(slot0)
	slot0._previewStep = nil
	slot0._previewElapsed = nil
	slot0._previewProgress = nil
end

slot1_0.previewPlus = function(slot0)
	local slot2
	slot1 = slot0._previewProgress
	slot2 = slot1.count
	slot1.count = slot1.count + 1
	slot1.current = 1
	slot1.max = 1

	slot0:OnCountChange()
	slot0:OnfilledEffect()
	slot0:OnOverLoadChange({
		Data = {
			preCast = slot2
		}
	})
end

slot1_0.previewDeduct = function(slot0)
	local slot1
	slot1 = slot0._previewProgress
	slot1.count = math.max(slot1.count - 1, 0)

	if slot1.count > 0 then
		slot1.max = slot0:getPreviewGCD()
	end

	slot1.current = 0

	slot0:OnCountChange()
	slot0:OnOverLoadChange({
		Data = {
			postCast = true
		}
	})
end

slot1_0.updatePreviewGCD = function(slot0, slot1)
	local slot2
	slot2 = slot0._previewProgress

	if slot2.count <= 0 or slot2.max <= slot2.current then
		return
	end

	slot2.current = slot2.current + slot1

	if slot2.max <= slot2.current then
		slot2.current = slot2.max

		slot0:OnOverLoadChange()
	else
		slot0:updateProgressBar()
	end
end

slot1_0.enterCombatUIPreviewStep = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1._previewProgress
	slot0_1._previewStep = slot1
	slot0_1._previewElapsed = 0

	switch(slot1, {
		[slot3_0.CHARGE] = function ()
			slot2_1.count = 0
			slot2_1.current = 0
			slot2_1.max = slot0_1.PREVIEW_LOOP_CONFIG.chargeDurations[1]
			slot0_1._previewLayer = 1

			slot0_1:OnCountChange()
			slot0_1:OnOverLoadChange()
		end,
		[slot3_0.USABLE] = function ()
		end,
		[slot3_0.USE] = function ()
			slot0_1._previewUseTimes = 1

			slot0_1:previewDeduct()
		end
	})
end

slot1_0.UpdateCombatUIPreviewLoop = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	if not slot0_1._previewStep then
		return
	end

	slot1_1 = slot1_1 or slot2_0
	slot2_1 = slot0_1.PREVIEW_LOOP_CONFIG
	slot3_1 = slot0_1._previewProgress
	slot0_1._previewElapsed = slot0_1._previewElapsed + slot1_1

	switch(slot0_1._previewStep, {
		[slot3_0.CHARGE] = function ()
			local slot0
			slot0 = slot2_1.chargeDurations[slot0_1._previewLayer]

			if slot3_1.count == 0 then
				slot3_1.current = math.min(slot0_1._previewElapsed, slot3_1.max)

				slot0_1:updateProgressBar()
			end

			if slot0 <= slot0_1._previewElapsed then
				slot0_1._previewElapsed = slot0_1._previewElapsed - slot0
				slot0_1._previewLayer = slot0_1._previewLayer + 1

				slot0_1:previewPlus()

				if slot3_1.total <= slot3_1.count then
					slot0_1:enterCombatUIPreviewStep(slot3_0.USABLE)
				end
			end
		end,
		[slot3_0.USABLE] = function ()
			if slot2_1.usableDuration <= slot0_1._previewElapsed then
				slot0_1:enterCombatUIPreviewStep(slot3_0.USE)
			end
		end,
		[slot3_0.USE] = function ()
			slot0_1:updatePreviewGCD(slot1_1)

			if slot0_1._previewUseTimes < slot3_1.total then
				if slot2_1.useInterval <= slot0_1._previewElapsed then
					slot0_1._previewElapsed = slot0_1._previewElapsed - slot2_1.useInterval
					slot0_1._previewUseTimes = slot0_1._previewUseTimes + 1

					slot0_1:previewDeduct()
				end
			elseif slot2_1.restartDelay <= slot0_1._previewElapsed then
				slot0_1:enterCombatUIPreviewStep(slot3_0.CHARGE)
			end
		end
	})
end

slot1_0.updateProgressBar = function(slot0)
	local slot1
	slot1 = slot0._progressInfo:GetCurrent() / slot0._progressInfo:GetMax()
	slot0._progressBar.fillAmount = slot1

	if slot0._bgEff then
		if slot0._progressInfo.GetCount and slot0._progressInfo:GetCount() > 0 then
			slot0._bgEff:GetComponent(typeof(CanvasGroup)).alpha = 1
		else
			slot0._bgEff:GetComponent(typeof(CanvasGroup)).alpha = slot1
		end
	end
end

slot1_0.Dispose = function(slot0)
	if slot0.eventTriggers then
		for slot4, slot5 in pairs(slot0.eventTriggers) do
			ClearEventTrigger(slot4)
		end

		slot0.eventTriggers = nil
	end

	slot0._progress = nil
	slot0._progressBar = nil

	slot0._progressInfo:UnregisterEventListener(slot0, slot0_0.Battle.BattleEvent.OVER_LOAD_CHANGE)
	slot0._progressInfo:UnregisterEventListener(slot0, slot0_0.Battle.BattleEvent.WEAPON_TOTAL_CHANGE)
	slot0._progressInfo:UnregisterEventListener(slot0, slot0_0.Battle.BattleEvent.WEAPON_COUNT_PLUS)
	slot0._progressInfo:UnregisterEventListener(slot0, slot0_0.Battle.BattleEvent.COUNT_CHANGE)
	slot0_0.EventListener.DetachEventListener(slot0)
end
