local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleWeaponButtonSkinElite_20250520", slot0.Battle.BattleWeaponButtonSkinNormal_20250227)
slot0.Battle.BattleWeaponButtonSkinElite_20250520 = slot1_0
slot1_0.__name = "BattleWeaponButtonSkinElite_20250520"

slot1_0.OnTotalChange = function(slot0, slot1)
	local slot2
	if slot0._progressInfo:GetTotal() <= 0 then
		slot0._block:SetActive(true)

		slot0._progressBar.fillAmount = 0
		slot0._bgEff:GetComponent(typeof(CanvasGroup)).alpha = 1
		slot0._text:GetComponent(typeof(Text)).text = "0/0"

		slot0:SetControllerActive(false)
		SetActive(slot0._glowEff, false)
		slot0:OnUnfill()
		slot0:OnUnSelect()
	else
		if slot0._progressInfo:GetTotal() == slot0._progressInfo:GetCount() then
			SetActive(slot0._glowEff, true)
		end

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

slot1_0.OnCountChange = function(slot0)
	slot1_0.super.OnCountChange(slot0)
	SetActive(slot0._gizmos1, slot0._progressInfo:GetCount() > 0)
end

slot1_0.OnOverLoadChange = function(slot0, slot1)
	local slot2
	if slot0._progressInfo:IsOverLoad() then
		slot0._block:SetActive(true)
		slot0:OnUnfill()
	else
		slot0._block:SetActive(false)
		slot0:OnFilled()
	end

	if slot0._progressInfo:GetCount() >= 1 and slot1 and slot1.Data then
		slot2 = slot1.Data.preCast

		if slot2 then
			if slot2 == 0 then
				quickCheckAndPlayAnimator(slot0._skin, "weapon_button_progress_filled")
			elseif slot2 > 0 then
				quickCheckAndPlayAnimator(slot0._skin, "weapon_button_progress_charge")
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

slot1_0.SetToCombatUIPreview = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = CombatUIPreviewer.WeaponButtonPreviewMode

	switch(slot1, {
		[slot2_1.UNFILLED] = function ()
			SetActive(slot0_1._unfill, true)
			SetActive(slot0_1._filled, false)

			slot0_1._progressBar.fillAmount = 0

			if slot0_1._bgEff then
				slot0_1._skin:Find("ActCtl/bg_eff"):GetComponent(typeof(CanvasGroup)).alpha = 1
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
				slot0_1._skin:Find("ActCtl/bg_eff"):GetComponent(typeof(CanvasGroup)).alpha = 0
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
