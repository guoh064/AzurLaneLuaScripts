local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleSkillRemoveAllWeapon", slot0.Battle.BattleSkillEffect)
slot0.Battle.BattleSkillRemoveAllWeapon = slot1_0
slot1_0.__name = "BattleSkillRemoveAllWeapon"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1, lv)
end

slot1_0.DoDataEffect = function(slot0, slot1)
	slot0:doRemove(slot1)
end

slot1_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:doRemove(slot1)
end

slot1_0.doRemove = function(slot0, slot1)
	slot1:RemoveAllAutoWeapon()
end
