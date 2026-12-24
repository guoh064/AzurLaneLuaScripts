local slot4, slot0_0, slot1_0, slot2_0, slot3_0, slot5_0, slot7_0, slot8_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot2_0 = slot0_0.Battle.BattleConst
slot3_0 = slot0_0.Battle.BattleBulletEvent
slot4 = pg.bfConsts
slot5_0 = slot0_0.Battle.BattleFormulas
slot7_0 = class("BattleMissileUnit", slot0_0.Battle.BattleBulletUnit)
slot7_0.__name = "BattleMissileUnit"
slot0_0.Battle.BattleMissileUnit = slot7_0
slot7_0.STATE_LAUNCH = "Launch"
slot7_0.STATE_ATTACK = "Attack"
slot7_0.TYPE_COORD = 1
slot7_0.TYPE_RANGE = 2
slot7_0.TYPE_TARGET = 3

slot7_0.Ctor = function(slot0, ...)
	slot7_0.super.Ctor(slot0, ...)

	slot0._state = slot0.STATE_LAUNCH
end

slot7_0.SetTemplateData = function(slot0, slot1)
	local slot2
	slot7_0.super.SetTemplateData(slot0, slot1)
	slot0:ResetVelocity(0)

	slot2 = slot0:GetTemplate().extra_param
	slot0._gravity = slot2.gravity or slot0_0.Battle.BattleConfig.GRAVITY
	slot0._targetType = slot2.aimType or slot7_0.TYPE_TARGET
end

slot7_0.GetPierceCount = function(slot0)
	return 1
end

slot7_0.RegisterOnTheAir = function(slot0, slot1)
	slot0._onTheHighest = slot1
end

slot7_0.SetExplodePosition = function(slot0, slot1)
	slot0._explodePos = slot1:Clone()
	slot0._explodePos.y = slot1_0.BombDetonateHeight
end

slot7_0.GetExplodePostion = function(slot0)
	return slot0._explodePos
end

slot8_0 = 1 / slot0_0.Battle.BattleConfig.viewFPS

slot7_0.SetSpawnPosition = function(slot0, slot1)
	slot7_0.super.SetSpawnPosition(slot0, slot1)

	slot0._verticalSpeed = slot0:GetTemplate().extra_param.launchVrtSpeed
end

slot7_0.Update = function(slot0, slot1)
	slot7_0.super.Update(slot0, slot1)

	if slot0._state == slot0.STATE_LAUNCH and slot1 > slot0:GetTemplate().extra_param.launchRiseTime + slot0._timeStamp then
		slot0:CompleteRise()
	end
end

slot7_0.CompleteRise = function(slot0)
	local slot1
	slot0._state = slot0.STATE_ATTACK
	slot0._gravity = 0

	if slot0._onTheHighest then
		slot0._onTheHighest()
	end

	slot1 = slot0:GetTemplate().extra_param.fallTime
	slot0._targetPos = slot0._explodePos
	slot0._yAngle = math.rad2Deg * math.atan2(slot0._explodePos.z - slot0._spawnPos.z, slot0._explodePos.x - slot0._spawnPos.x)
	slot0._verticalSpeed = -(slot0._position.y / slot1) * slot8_0

	slot0:ResetVelocity(slot5_0.ConvertBulletDataSpeed(pg.Tool.FilterY(slot0._explodePos - slot0._position):Magnitude() / slot1 * slot8_0))
	slot0:calcSpeed()
end

slot7_0.IsOutRange = function(slot0)
	return slot0._state == slot0.STATE_ATTACK and slot0._position.y <= slot1_0.BombDetonateHeight
end

slot7_0.OutRange = function(slot0, slot1)
	if slot0._disposed then
		return
	end

	slot0:DispatchEvent(slot0_0.Event.New(slot3_0.EXPLODE, {
		UID = slot1
	}))
	slot7_0.super.OutRange(slot0)
end

slot7_0.GetMissileTargetPosition = function(slot0)
	if slot0._targetType == slot7_0.TYPE_RANGE then
		return slot0:aimRange()
	elseif slot0._targetType == slot7_0.TYPE_COORD then
		return slot0:aimCoord()
	elseif slot0._targetType == slot7_0.TYPE_TARGET then
		return slot0:aimTarget()
	end
end

slot7_0.aimRange = function(slot0)
	slot1 = slot0._range

	return Vector3(slot0._spawnPos.x + slot0._range * slot0:GetIFF(), 0, 0)
end

slot7_0.aimCoord = function(slot0)
	local slot2, slot3
	slot1 = slot0:GetTemplate().extra_param
	slot2 = slot1.missileX
	slot3 = slot1.missileZ

	if not slot2 or not slot3 then
		return slot0:aimRange()
	end

	return Vector3(slot2, 0, slot3)
end

slot7_0.aimTarget = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:GetWeapon()
	slot2 = slot1:GetHost()

	if not slot2 or not slot2:IsAlive() then
		return slot0:aimCoord()
	end

	slot3 = slot1:Tracking()

	return slot1:GetTemplateData().aim_type == slot2_0.WeaponAimType.AIM and slot3 and slot1:CalculateRandTargetPosition(slot0, slot3) or slot1:CalculateFixedExplodePosition(slot0)
end
