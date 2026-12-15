local slot0, slot2, slot1_0, slot3_0, slot4_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleBulletEvent
slot2 = slot0.Battle.BattleResourceManager
slot3_0 = slot0.Battle.BattleConfig
slot4_0 = class("BattleBombBullet", slot0.Battle.BattleBullet)
slot0.Battle.BattleBombBullet = slot4_0
slot4_0.__name = "BattleBombBullet"

slot4_0.Ctor = function(slot0)
	slot4_0.super.Ctor(slot0)
end

slot4_0.Dispose = function(slot0)
	if slot0._alert then
		slot0._alert:Dispose()
	end

	slot4_0.super.Dispose(slot0)
end

slot4_0.AddBulletEvent = function(slot0)
	slot0._bulletData:RegisterEventListener(slot0, slot1_0.EXPLODE, slot0.onBulletExplode)
end

slot4_0.RemoveBulletEvent = function(slot0)
	slot0._bulletData:UnregisterEventListener(slot0, slot1_0.EXPLODE)
end

slot4_0.onBulletExplode = function(slot0, slot1)
	slot0:_bulletHitFunc()
end

slot4_0.UpdatePosition = function(slot0)
	local slot1
	slot1 = Vector3.Lerp(slot0._tf.localPosition, slot0:GetPosition(), slot3_0.BulletMotionRate)
	slot0._tf.localPosition = slot1

	slot0._cacheTFPos:Set(slot1.x, slot1.y, slot1.z)
end
