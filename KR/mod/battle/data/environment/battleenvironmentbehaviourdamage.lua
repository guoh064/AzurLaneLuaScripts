local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleConfig
slot3_0 = class("BattleEnvironmentBehaviourDamage", slot0_0.Battle.BattleEnvironmentBehaviour)
slot0_0.Battle.BattleEnvironmentBehaviourDamage = slot3_0
slot3_0.__name = "BattleEnvironmentBehaviourDamage"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.SetTemplate = function(slot0, slot1)
	slot3_0.super.SetTemplate(slot0, slot1)

	slot0._rate = slot0._tmpData.hp_rate or 0
	slot0._damage = slot0._tmpData.damage or 0
	slot0._offset = slot0._tmpData.offset or 0
end

slot3_0.doBehaviour = function(slot0)
	local slot7, slot8
	for slot4, slot5 in ipairs(slot0._cldUnitList) do
		slot7, slot8 = slot5:GetHP()

		slot5:UpdateHP(-math.max(0, math.floor(slot8 * slot0._rate) + slot0._damage + math.random(-slot0._offset, slot0._offset)), {
			isMiss = false,
			isCri = false,
			isHeal = false
		})

		if not slot5:IsAlive() then
			slot0_0.Battle.BattleAttr.Spirit(slot5)
			slot0_0.Battle.BattleAttr.AppendInvincible(slot5)
		end
	end

	slot3_0.super.doBehaviour(slot0)
end
