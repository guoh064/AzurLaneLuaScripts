local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleSkillSetCloak = class("BattleSkillSetCloak", slot0.Battle.BattleSkillEffect)
slot0.Battle.BattleSkillSetCloak.__name = "BattleSkillSetCloak"
slot1_0 = slot0.Battle.BattleSkillSetCloak

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1, lv)

	slot0._rate = slot0._tempData.arg_list.cloak_rate or 0
end

slot1_0.DoDataEffect = function(slot0, slot1, slot2)
	slot0:doSetCloakValue(slot2)
end

slot1_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:doSetCloakValue(slot1)
end

slot1_0.doSetCloakValue = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetCloak()

	if slot2 then
		slot2:ForceToRate(slot0._rate)
	end
end
