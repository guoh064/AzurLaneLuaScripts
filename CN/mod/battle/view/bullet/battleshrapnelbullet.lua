local slot0, slot1_0, slot2_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleBulletEvent
slot2_0 = class("BattleShrapnelBullet", slot0.Battle.BattleBullet)
slot0.Battle.BattleShrapnelBullet = slot2_0
slot2_0.__name = "BattleShrapnelBullet"

slot2_0.Ctor = function(slot0, slot1, slot2)
	slot2_0.super.Ctor(slot0, slot1, slot2)
end

slot2_0.AddBulletEvent = function(slot0)
	slot2_0.super.AddBulletEvent(slot0)
	slot0._bulletData:RegisterEventListener(slot0, slot1_0.SPLIT, slot0.onBulletSplit)
end

slot2_0.RemoveBulletEvent = function(slot0)
	slot2_0.super.RemoveBulletEvent(slot0)
	slot0._bulletData:UnregisterEventListener(slot0, slot1_0.SPLIT)
end

slot2_0.onBulletSplit = function(slot0, slot1)
	slot0:_bulletHitFunc()
end
