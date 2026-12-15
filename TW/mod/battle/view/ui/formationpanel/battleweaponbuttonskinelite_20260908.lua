ys = ys or {}
slot0 = ys
slot1 = class("BattleWeaponButtonSkinElite_20260908", slot0.Battle.BattleWeaponButtonSkinElite_20251218)
slot0.Battle.BattleWeaponButtonSkinElite_20260908 = slot1
slot1.__name = "BattleWeaponButtonSkinElite_20260908"

slot1.ConfigSkin = function(slot0_1, slot1)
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

slot1.OnTotalChange = function(slot0, slot1)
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

slot1.updateProgressBar = function(slot0)
	local slot1
	slot1 = slot0._progressInfo:GetCurrent() / slot0._progressInfo:GetMax()
	slot0._progressBar.fillAmount = slot1

	if slot0._progressInfo.GetCount and slot0._progressInfo:GetCount() > 0 then
		slot0._bgEff:GetComponent(typeof(CanvasGroup)).alpha = 1
	else
		slot0._bgEff:GetComponent(typeof(CanvasGroup)).alpha = slot1
	end
end

return slot1
