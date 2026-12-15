local slot0, slot1, slot2_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleDataFunction
slot2_0 = class("BattleSkillSonar", slot0.Battle.BattleSkillEffect)
slot0.Battle.BattleSkillSonar = slot2_0
slot2_0.__name = "BattleSkillSonar"

slot2_0.Ctor = function(slot0, slot1)
	slot2_0.super.Ctor(slot0, slot1, lv)

	slot0._range = slot0._tempData.arg_list.range
	slot0._duration = slot0._tempData.arg_list.duration
end

slot2_0.DoDataEffect = function(slot0, slot1)
	slot1:GetFleetVO():AppendIndieSonar(slot0._range, slot0._duration)
end

slot2_0.DataEffectWithoutTarget = function(slot0, slot1)
	slot1:GetFleetVO():AppendIndieSonar(slot0._range, slot0._duration)
end
