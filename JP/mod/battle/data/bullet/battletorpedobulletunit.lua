local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleFormulas
slot2_0 = class("BattleTorpedoBulletUnit", slot0_0.Battle.BattleBulletUnit)
slot0_0.Battle.BattleTorpedoBulletUnit = slot2_0
slot2_0.__name = "BattleTorpedoBulletUnit"

slot2_0.Ctor = function(slot0, slot1, slot2)
	slot2_0.super.Ctor(slot0, slot1, slot2)
end

slot2_0.calcSpeed = function(slot0)
	local slot3, slot4
	slot3 = slot1_0.ConvertBulletSpeed(math.max(0, slot0._velocity + slot0_0.Battle.BattleAttr.GetCurrent(slot0, "torpedoSpeedExtra")) * (1 + slot0_0.Battle.BattleAttr.GetCurrent(slot0, "bulletSpeedRatio")))
	slot4 = math.deg2Rad * slot0._yAngle
	slot0._speed = Vector3(slot3 * math.cos(slot4), 0, slot3 * math.sin(slot4))
end

slot2_0.GetExplodePostion = function(slot0)
	return slot0._explodePos
end

slot2_0.SetExplodePosition = function(slot0, slot1)
	slot0._explodePos = slot1
end

slot2_0.InitCldComponent = function(slot0)
	slot2_0.super.InitCldComponent(slot0)
	slot0:ResetCldSurface()
end

slot2_0.Hit = function(slot0, slot1, slot2)
	slot2_0.super.Hit(slot0, slot1, slot2)

	slot0._pierceCount = slot0._pierceCount - 1
end
