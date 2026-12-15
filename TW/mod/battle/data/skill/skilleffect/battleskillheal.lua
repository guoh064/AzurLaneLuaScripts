local slot0_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleSkillHeal = class("BattleSkillHeal", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillHeal.__name = "BattleSkillHeal"

slot0_0.Battle.BattleSkillHeal.Ctor = function(slot0, slot1)
	slot0_0.Battle.BattleSkillHeal.super.Ctor(slot0, slot1, lv)

	slot0._number = slot0._tempData.arg_list.number or 0
	slot0._maxHPRatio = slot0._tempData.arg_list.maxHPRatio or 0
	slot0._incorruptible = slot0._tempData.arg_list.incorrupt
end

slot0_0.Battle.BattleSkillHeal.DoDataEffect = function(slot0, slot1, slot2)
	local slot7
	slot7 = math.max(0, math.floor((slot2:GetMaxHP() * slot0._maxHPRatio + math.floor(slot0._number * slot0_0.Battle.BattleFormulas.HealFixer(slot0_0.Battle.BattleDataProxy.GetInstance():GetInitData().battleType, slot2:GetAttr()))) * (slot1:GetAttrByName("healingEnhancement") + 1) * slot1:GetAttrByName("healingRate")))

	slot2:UpdateHP(slot7, {
		isMiss = false,
		isCri = false,
		isHeal = true,
		incorrupt = slot0._incorruptible
	})
end
