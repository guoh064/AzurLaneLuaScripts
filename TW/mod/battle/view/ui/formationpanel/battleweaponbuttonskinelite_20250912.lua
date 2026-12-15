ys = ys or {}
slot0 = ys
slot1 = class("BattleWeaponButtonSkinElite_20250912", slot0.Battle.BattleWeaponButtonSkinElite_20250520)
slot0.Battle.BattleWeaponButtonSkinElite_20250912 = slot1
slot1.__name = "BattleWeaponButtonSkinElite_20250912"

slot1.SetToCombatUIPreview = function(slot0_1, slot1)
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
