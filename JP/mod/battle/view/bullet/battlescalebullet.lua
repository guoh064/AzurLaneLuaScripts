local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleScaleBullet = class("BattleScaleBullet", slot0.Battle.BattleBullet)
slot0.Battle.BattleScaleBullet.__name = "BattleScaleBullet"
slot1_0 = slot0.Battle.BattleScaleBullet

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.Update = function(slot0, slot1)
	slot1_0.super.Update(slot0, slot1)
	slot0:updateModelScale()
end

slot1_0.updateModelScale = function(slot0)
	slot2 = slot0._tf.localScale
	slot2.x = slot0._bulletData:GetBoxSize().x * 2
	slot0._tf.localScale = slot2
end
