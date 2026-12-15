local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffHPLink = class("BattleBuffHPLink", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffHPLink.__name = "BattleBuffHPLink"
slot1_0 = slot0_0.Battle.BattleBuffHPLink
slot1_0.FX_TYPE = slot0_0.Battle.BattleBuffEffect.FX_TYPE_LINK

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0._tempData.arg_list
	slot0._number = slot3.number or 0
	slot0._absorbRate = slot3.absorb or 0
	slot0._restoreRate = 0
	slot0._sumDMG = 0

	if slot3.restoreRatio then
		slot0._restoreRate = slot3.restoreRatio * 0.0001
	end
end

slot1_0.onTakeDamage = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot7
	if slot3.isShare then
		return
	end

	slot4 = slot3.damage
	slot5 = slot2:GetCaster()

	if slot5 and slot5:IsAlive() and slot5 ~= slot1 then
		slot3.damage = math.ceil(slot4 * slot0._number)
		slot4 = math.ceil((slot4 - slot3.damage) * (1 - slot0._absorbRate))

		if slot4 > 0 then
			slot0._sumDMG = slot0._sumDMG + slot4

			slot5:UpdateHP(-slot4, {
				isMiss = false,
				isCri = false,
				isShare = true,
				isHeal = false
			})

			if slot3.damageSrc then
				slot7 = slot3.damageSrc

				slot0_0.Battle.BattleDataProxy.GetInstance():DamageStatistics(slot7, slot1:GetAttrByName("id"), -slot4)
				slot0_0.Battle.BattleDataProxy.GetInstance():DamageStatistics(slot7, slot5:GetAttrByName("id"), slot4)
			end
		end
	end
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	local slot3, slot5
	slot3 = slot2:GetCaster()

	if slot3 and slot3:IsAlive() and slot0._restoreRate > 0 and slot3 ~= slot1 then
		slot5 = math.floor(slot0._sumDMG * slot0._restoreRate * slot3:GetAttrByName("healingRate"))

		if slot5 ~= 0 then
			slot3:UpdateHP(slot5, {
				isMiss = false,
				isCri = false,
				isHeal = true
			})
		end
	end
end
