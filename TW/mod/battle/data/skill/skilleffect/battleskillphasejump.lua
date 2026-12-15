local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleSkillPhaseJump", slot0.Battle.BattleSkillEffect)
slot0.Battle.BattleSkillPhaseJump = slot1_0
slot1_0.__name = "BattleSkillPhaseJump"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1, lv)

	slot0._phaseIndex = slot0._tempData.arg_list.index or 0
end

slot1_0.DoDataEffect = function(slot0, slot1)
	slot0:doJump(slot1)
end

slot1_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:doJump(slot1)
end

slot1_0.doJump = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetPhaseSwitcher()

	if slot2 then
		slot2:ForceSwitch(slot0._phaseIndex)
	end
end
