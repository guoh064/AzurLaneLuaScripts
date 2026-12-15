local slot0, slot1, slot2, slot3_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleBuffEvent
slot2 = slot0.Battle.BattleConst.BuffEffectType
slot3_0 = class("BattleBuffSelfModifyUnit", slot0.Battle.BattleBuffUnit)
slot0.Battle.BattleBuffSelfModifyUnit = slot3_0
slot3_0.__name = "BattleBuffSelfModifyUnit"

slot3_0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	slot0._selfModifyTempData = slot4

	slot3_0.super.Ctor(slot0, slot1, slot2, slot3, slot4)
end

slot3_0.SetTemplate = function(slot0)
	slot0._tempData = slot0._selfModifyTempData
end
