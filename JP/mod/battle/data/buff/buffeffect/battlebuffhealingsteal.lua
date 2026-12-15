local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleBuffHealingSteal = class("BattleBuffHealingSteal", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffHealingSteal.__name = "BattleBuffHealingSteal"
slot1_0 = slot0.Battle.BattleBuffHealingSteal
slot1_0.FX_TYPE = slot0.Battle.BattleBuffEffect.FX_TYPE_LINK

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0._tempData.arg_list
	slot0._stealRate = slot3.stealingRate or 1
	slot0._absorbRate = slot3.arsorbRate or 1
end

slot1_0.onTakeHealing = function(slot0, slot1, slot2, slot3)
	local slot5
	slot4 = slot3.damage
	slot5 = slot2:GetCaster()

	if slot5 and slot5:IsAlive() and slot5 ~= slot1 then
		slot6 = math.ceil(slot4 * slot0._stealRate)
		slot3.damage = slot4 - slot6

		slot5:UpdateHP(math.ceil(slot5:GetAttrByName("healingRate") * slot6 * slot0._absorbRate), {
			isMiss = false,
			isCri = false,
			isShare = false,
			isHeal = true
		})
	end
end
