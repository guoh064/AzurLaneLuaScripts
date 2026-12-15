local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleAntiSeaBulletUnit = class("BattleAntiSeaBulletUnit", slot0.Battle.BattleBulletUnit)
slot0.Battle.BattleAntiSeaBulletUnit.__name = "BattleAntiSeaBulletUnit"
slot1_0 = slot0.Battle.BattleAntiSeaBulletUnit

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)
end

slot1_0.Update = function(slot0, slot1)
end

slot1_0.IsOutRange = function(slot0)
	return false
end

slot1_0.SetDirectHitUnit = function(slot0, slot1)
	slot0._directHitUnit = slot1
end

slot1_0.GetDirectHitUnit = function(slot0)
	return slot0._directHitUnit
end

slot1_0.Dispose = function(slot0)
	slot0._directHitUnit = nil

	slot1_0.super.Dispose(slot0)
end
