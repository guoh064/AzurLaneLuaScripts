local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleWeaponButtonSkinNormal_20250227", slot0.Battle.BattleWeaponButton)
slot0.Battle.BattleWeaponButtonSkinNormal_20250227 = slot1_0
slot1_0.__name = "BattleWeaponButtonSkinNormal_20250227"

slot1_0.OnTotalChange = function(slot0, slot1)
	local slot2
	if slot0._progressInfo:GetTotal() <= 0 then
		slot0._block:SetActive(true)

		slot0._progressBar.fillAmount = 0
		slot0._bgEff:GetComponent(typeof(CanvasGroup)).alpha = 1
		slot0._text:GetComponent(typeof(Text)).text = "0/0"

		slot0:SetControllerActive(false)
		slot0:OnUnfill()
		slot0:OnUnSelect()
	else
		if slot0._progressInfo:GetTotal() == slot0._progressInfo:GetCount() then
			SetActive(slot0._filled:Find("gizmos"))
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

slot1_0.ConfigSkin = function(slot0, slot1)
	slot1_0.super.ConfigSkin(slot0, slot1)

	slot0._glowEff = slot0._filled:Find("gizmos")
end

slot1_0.OnCountChange = function(slot0)
	slot1_0.super.OnCountChange(slot0)
	SetActive(slot0._glowEff, slot0._progressInfo:GetTotal() == slot0._progressInfo:GetCount())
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

slot1_0.updateProgressBar = function(slot0)
	local slot1
	slot1 = slot0._progressInfo:GetCurrent() / slot0._progressInfo:GetMax()
	slot0._progressBar.fillAmount = slot1

	if slot0._progressInfo.GetCount and slot0._progressInfo:GetCount() > 0 then
		slot0._bgEff:GetComponent(typeof(CanvasGroup)).alpha = 0
	else
		slot0._bgEff:GetComponent(typeof(CanvasGroup)).alpha = 1 - slot1
	end
end
