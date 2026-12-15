local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleSkillTeleport", slot0.Battle.BattleSkillEffect)
slot0.Battle.BattleSkillTeleport = slot1_0
slot1_0.__name = "BattleSkillTeleport"

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)
end

slot1_0.DoDataEffect = function(slot0, slot1, slot2)
	slot1:SetPosition(slot0.calcCorrdinate(slot0._tempData.arg_list, slot1, slot2))
end

slot1_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot1:SetPosition(slot0.calcCorrdinate(slot0._tempData.arg_list, slot1))
end
