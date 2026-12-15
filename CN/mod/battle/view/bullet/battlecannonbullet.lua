local slot1, slot0_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleResourceManager
slot0_0.Battle.BattleCannonBullet = class("BattleCannonBullet", slot0_0.Battle.BattleBullet)
slot0_0.Battle.BattleCannonBullet.__name = "BattleCannonBullet"

slot0_0.Battle.BattleCannonBullet.Ctor = function(slot0, slot1, slot2)
	slot0_0.Battle.BattleCannonBullet.super.Ctor(slot0, slot1, slot2)
end
