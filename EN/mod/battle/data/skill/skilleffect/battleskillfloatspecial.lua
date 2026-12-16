local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleSkillFloatSpecial = class("BattleSkillFloatSpecial", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillFloatSpecial.__name = "BattleSkillFloatSpecial"
slot1_0 = slot0_0.Battle.BattleSkillFloatSpecial

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)

	slot0._prefabName = slot0._tempData.arg_list.prefabName
end

slot1_0.DoDataEffect = function(slot0, slot1)
	slot0:doSkillFloatSpecial(slot1)
end

slot1_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:doSkillFloatSpecial(slot1)
end

slot1_0.doSkillFloatSpecial = function(slot0, slot1)
	slot0_0.Battle.BattleDataProxy.GetInstance():DispatchSkillFloatSpecial(slot0._prefabName, slot1:GetIFF())
end
