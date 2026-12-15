local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffGuarded", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffGuarded = slot1_0
slot1_0.__name = "BattleBuffGuarded"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._casterUID = slot2:GetCaster():GetUniqueID()
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot0_0.Battle.BattleAttr.AddGuardianID(slot1, slot0._casterUID)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot0_0.Battle.BattleAttr.RemoveGuardianID(slot1, slot0._casterUID)
end
