local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleAntiAirBulletUnit = class("BattleAntiAirBulletUnit", slot0_0.Battle.BattleBulletUnit)
slot0_0.Battle.BattleAntiAirBulletUnit.__name = "BattleAntiAirBulletUnit"
slot1_0 = slot0_0.Battle.BattleAntiAirBulletUnit

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.Battle.BattleAntiAirBulletUnit.super.Ctor(slot0, slot1, slot2)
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
