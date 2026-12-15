local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleCannonBulletUnit = class("BattleCannonBulletUnit", slot0.Battle.BattleBulletUnit)
slot0.Battle.BattleCannonBulletUnit.__name = "BattleCannonBulletUnit"
slot1_0 = slot0.Battle.BattleCannonBulletUnit

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)
end

slot1_0.Hit = function(slot0, slot1, slot2)
	slot1_0.super.Hit(slot0, slot1, slot2)

	slot0._pierceCount = slot0._pierceCount - 1
end
