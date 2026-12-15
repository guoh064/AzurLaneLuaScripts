local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst.UnitType
slot0_0.Battle.BattleScaleBulletFactory = singletonClass("BattleScaleBulletFactory", slot0_0.Battle.BattleCannonBulletFactory)
slot0_0.Battle.BattleScaleBulletFactory.__name = "BattleScaleBulletFactory"
slot2_0 = slot0_0.Battle.BattleScaleBulletFactory

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0)
end

slot2_0.MakeBullet = function(slot0)
	return slot0_0.Battle.BattleScaleBullet.New()
end
