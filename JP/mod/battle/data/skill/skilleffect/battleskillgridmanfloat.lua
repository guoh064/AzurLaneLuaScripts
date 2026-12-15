local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleSkillGridmanFloat = class("BattleSkillGridmanFloat", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillGridmanFloat.__name = "BattleSkillGridmanFloat"
slot1_0 = slot0_0.Battle.BattleSkillGridmanFloat

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)

	slot0._iconType = slot0._tempData.arg_list.icon_type
end

slot1_0.DoDataEffect = function(slot0, slot1)
	slot0:doGridmanSkillFloat(slot1)
end

slot1_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:doGridmanSkillFloat(slot1)
end

slot1_0.doGridmanSkillFloat = function(slot0, slot1)
	slot0_0.Battle.BattleDataProxy.GetInstance():DispatchGridmanSkill(slot0._iconType, slot1:GetIFF())
end
