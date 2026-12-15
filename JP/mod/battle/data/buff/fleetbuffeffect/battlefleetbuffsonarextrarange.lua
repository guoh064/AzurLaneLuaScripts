local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleFleetBuffSonarExtraRange = class("BattleFleetBuffSonarExtraRange", slot0.Battle.BattleFleetBuffEffect)
slot0.Battle.BattleFleetBuffSonarExtraRange.__name = "BattleFleetBuffSonarExtraRange"
slot1_0 = slot0.Battle.BattleFleetBuffSonarExtraRange

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._extraRange = slot0._tempData.arg_list.range
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot0:appendRange(slot1)
end

slot1_0.onStack = function(slot0, slot1, slot2)
	slot0:appendRange(slot1)
end

slot1_0.appendRange = function(slot0, slot1)
	slot1:GetFleetSonar():AppendExtraSkillRange(slot0._extraRange)
end
