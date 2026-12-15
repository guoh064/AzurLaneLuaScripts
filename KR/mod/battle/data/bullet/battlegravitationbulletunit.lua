local slot0, slot1, slot2_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleFormulas
slot2_0 = class("BattleGravitationBulletUnit", slot0.Battle.BattleBulletUnit)
slot0.Battle.BattleGravitationBulletUnit = slot2_0
slot2_0.__name = "BattleGravitationBulletUnit"

slot2_0.Ctor = function(slot0, slot1, slot2)
	slot2_0.super.Ctor(slot0, slot1, slot2)
end

slot2_0.Update = function(slot0, slot1)
	if slot0._pierceCount > 0 then
		slot2_0.super.Update(slot0, slot1)
	end
end

slot2_0.SetTemplateData = function(slot0, slot1)
	slot2_0.super.SetTemplateData(slot0, slot1)

	slot0._hitInterval = slot1.hit_type.interval or 0.2
end

slot2_0.GetExplodePostion = function(slot0)
	return slot0._explodePos
end

slot2_0.SetExplodePosition = function(slot0, slot1)
	slot0._explodePos = slot1
end

slot2_0.DealDamage = function(slot0)
	slot0._nextDamageTime = pg.TimeMgr.GetInstance():GetCombatTime() + slot0._hitInterval
end

slot2_0.CanDealDamage = function(slot0)
	if not slot0._nextDamageTime then
		slot0._nextDamageTime = pg.TimeMgr.GetInstance():GetCombatTime() + slot0._tempData.extra_param.alert_duration

		return false
	else
		return slot0._nextDamageTime < pg.TimeMgr.GetInstance():GetCombatTime()
	end
end

slot2_0.Hit = function(slot0, slot1, slot2)
	slot2_0.super.Hit(slot0, slot1, slot2)

	slot0._pierceCount = slot0._pierceCount - 1
	slot0._position.y = 100
end
