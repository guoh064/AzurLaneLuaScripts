local slot0_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleSkillDamage = class("BattleSkillDamage", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillDamage.__name = "BattleSkillDamage"

slot0_0.Battle.BattleSkillDamage.Ctor = function(slot0, slot1)
	slot0_0.Battle.BattleSkillDamage.super.Ctor(slot0, slot1, lv)

	slot0._number = slot0._tempData.arg_list.number or 0
	slot0._currentHPRate = slot0._tempData.arg_list.current_hp_rate or 0
	slot0._maxHPRate = slot0._tempData.arg_list.rate or 0
	slot0._ignoreInvincible = slot0._tempData.arg_list.ignoreInvincible or false
	slot0._proxy = slot0_0.Battle.BattleDataProxy.GetInstance()
end

slot0_0.Battle.BattleSkillDamage.DoDataEffect = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3, slot4 = slot2:GetHP()

	slot0._proxy:HandleDirectDamage(slot2, math.floor(slot4 * slot0._maxHPRate) + math.floor(slot3 * slot0._currentHPRate) + slot0._number, slot1, slot0._ignoreInvincible or nil, false, slot0._ignoreInvincible)

	if not slot2:IsAlive() then
		slot0_0.Battle.BattleAttr.Spirit(slot2)
		slot0_0.Battle.BattleAttr.AppendInvincible(slot2)
	end
end
