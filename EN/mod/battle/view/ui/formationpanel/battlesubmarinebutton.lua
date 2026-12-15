local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleSubmarineButton", slot0.Battle.BattleWeaponButton)
slot0.Battle.BattleSubmarineButton = slot1_0
slot1_0.__name = "BattleSubmarineButton"

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.OnCountChange = function(slot0)
	slot2 = slot0._progressInfo:GetTotal()
	slot0._countTxt.text = string.format("%d", slot0._progressInfo:GetCount())
end

slot1_0.ConfigSkin = function(slot0, slot1)
	slot1_0.super.ConfigSkin(slot0, slot1)
	slot0._progress.gameObject:SetActive(false)
	slot0._filledEffect.gameObject:SetActive(false)
end

slot1_0.ConfigCallback = function(slot0, slot1, slot2_1, slot3, slot4)
	slot1_0.super.ConfigCallback(slot0, slot1, function ()
		slot2_1()
	end, slot3, slot4)
end

slot1_0.OnOverLoadChange = function(slot0, slot1)
	slot1_0.super.OnOverLoadChange(slot0, slot1)

	if slot0._progressInfo:GetTotal() == slot0._progressInfo:GetCount() then
		quickCheckAndPlayAnimator(slot0._skin, "weapon_button_into")
	elseif slot0._progressInfo:GetCount() == 0 then
		quickCheckAndPlayAnimator(slot0._skin, "weapon_button_use")
	end
end

slot1_0.Update = function(slot0)
end

slot1_0.updateProgressBar = function(slot0)
end

slot1_0.OnfilledEffect = function(slot0)
end
