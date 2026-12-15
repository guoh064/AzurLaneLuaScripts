local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleWeaponButtonSkinElite_20260715", slot0.Battle.BattleWeaponButtonSkinElite_20250327)
slot0.Battle.BattleWeaponButtonSkinElite_20260715 = slot1_0
slot1_0.__name = "BattleWeaponButtonSkinElite_20260715"

slot1_0.OnTotalChange = function(slot0, slot1)
	slot1_0.super.OnTotalChange(slot0, slot1)
	SetActive(slot0._glowEff, slot0._progressInfo:GetTotal() > 0)
	SetActive(slot0._gizmosXue, slot0._progressInfo:GetTotal() > 0)
end

slot1_0.ConfigSkin = function(slot0, slot1)
	slot1_0.super.ConfigSkin(slot0, slot1)

	slot0._glowEff = slot0._btn:Find("gizmos_1")
end

slot1_0.OnCountChange = function(slot0)
	slot1_0.super.OnCountChange(slot0)
	SetActive(slot0._glowEff, slot0._progressInfo:GetCount() > 0)
	SetActive(slot0._gizmosXue, slot0._progressInfo:GetCount() > 0)
end

slot1_0.updateProgressBar = function(slot0)
	local slot1
	slot1 = slot0._progressInfo:GetCurrent() / slot0._progressInfo:GetMax()
	slot0._progressBar.fillAmount = slot1

	if slot0._progressInfo.GetCount and slot0._progressInfo:GetCount() > 0 then
		slot0._bgEff:GetComponent(typeof(CanvasGroup)).alpha = 1
	else
		slot0._bgEff:GetComponent(typeof(CanvasGroup)).alpha = slot1
	end
end
