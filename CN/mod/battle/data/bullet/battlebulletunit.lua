local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot8_0, slot9_0, slot10_0, slot11_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleBulletEvent
slot2_0 = slot0_0.Battle.BattleFormulas
slot3_0 = Vector3.up
slot4_0 = slot0_0.Battle.BattleVariable
slot5_0 = slot0_0.Battle.BattleConfig
slot6_0 = slot0_0.Battle.BattleTargetChoise
slot8_0 = 1 / slot0_0.Battle.BattleConfig.viewFPS
slot9_0 = slot0_0.Battle.BattleConst
slot10_0 = slot0_0.Battle.BattleConst.AircraftUnitType
slot0_0.Battle.BattleBulletUnit = class("BattleBulletUnit")
slot0_0.Battle.BattleBulletUnit.__name = "BattleBulletUnit"
slot11_0 = slot0_0.Battle.BattleBulletUnit
slot11_0.ACC_INTERVAL = slot5_0.calcInterval
slot11_0.TRACKER_ANGLE = math.cos(math.deg2Rad * 10)
slot11_0.MIRROR_RES = "_mirror"

slot11_0.doAccelerate = function(slot0, slot1)
	local slot2, slot3
	slot2, slot3 = slot0:GetAcceleration(slot1)

	if slot2 == 0 and slot3 == 0 then
		return
	end

	if slot2 < 0 and slot0._speedLength + slot2 < 0 then
		slot0:reverseAcceleration()
	end

	slot0._speed:Set(slot0._speed.x + slot0._speedNormal.x * slot2 + slot0._speedCross.x * slot3, slot0._speed.y + slot0._speedNormal.y * slot2 + slot0._speedCross.y * slot3, slot0._speed.z + slot0._speedNormal.z * slot2 + slot0._speedCross.z * slot3)

	slot0._speedLength = slot0._speed:Magnitude()

	if slot0._speedLength ~= 0 then
		slot0._speedNormal:Copy(slot0._speed):Div(slot0._speedLength)
	end

	slot0._speedCross:Copy(slot0._speedNormal):Cross2(slot3_0)
end

slot11_0.doTrack = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	if slot0:getTrackingTarget() == nil then
		slot1 = slot6_0.TargetHarmNearest(slot0)[1]

		if slot1 ~= nil and slot0:GetDistance(slot1) <= slot0._trackRange then
			slot0:setTrackingTarget(slot1)
		end
	end

	slot1 = slot0:getTrackingTarget()

	if slot1 == nil or slot1 == -1 then
		return
	elseif not slot1:IsAlive() then
		slot0:setTrackingTarget(-1)

		return
	elseif slot0._trackRange < slot0:GetDistance(slot1) then
		slot0:setTrackingTarget(-1)

		return
	end

	slot2 = slot1:GetBeenAimedPosition()

	if not slot2 then
		return
	end

	slot3 = slot2 - slot0:GetPosition()

	slot3:SetNormalize()

	slot4 = Vector3.Normalize(slot0._speed)
	slot5 = Vector3.Dot(slot4, slot3)
	slot6 = slot4.z * slot3.x - slot4.x * slot3.z

	if slot11_0.TRACKER_ANGLE <= slot5 then
		return
	end

	slot7 = slot0:GetSpeedRatio()
	slot8 = math.cos(slot0._cosAngularSpeed * slot7)
	slot9 = math.sin(slot0._sinAngularSpeed * slot7)
	slot10 = slot5
	slot11 = slot6

	if slot5 < slot8 then
		slot10 = slot8
		slot11 = slot9 * (slot11 >= 0 and 1 or -1)
	end

	slot0._speed:Set(slot0._speed.x * slot10 + slot0._speed.z * slot11, 0, slot0._speed.z * slot10 - slot0._speed.x * slot11)
end

slot11_0.doOrbit = function(slot0)
	local slot4
	slot1 = pg.Tool.FilterY(slot0._weapon:GetPosition())
	slot2 = pg.Tool.FilterY(slot0:GetPosition())
	slot4 = (slot1 - slot2).normalized
	slot5 = nil
	slot0._speed = ((slot2 - slot1).magnitude <= 10 or (slot4 + slot0._speed.normalized).normalized) and (Vector3(-slot4.z, 0, slot4.x) + slot0._speed.normalized).normalized
end

slot11_0.RotateY = function(slot0, slot1)
	slot2 = math.cos(slot1)
	slot3 = math.sin(slot1)

	return Vector3(slot0.x * slot2 + slot0.z * slot3, slot0.y, slot0.z * slot2 - slot0.x * slot3)
end

slot11_0.doCircle = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	if not slot0._originPos then
		return
	end

	slot1 = slot0:GetSpeedRatio() * (1 + slot0_0.Battle.BattleAttr.GetCurrent(slot0, "bulletSpeedRatio"))
	slot2 = pg.Tool.FilterY(slot0._position - slot0._originPos)
	slot3 = slot0._convertedVelocity
	slot4 = slot2:Magnitude()
	slot5 = slot4 - slot0._centripetalSpeed * slot1 * slot0._inverseFlag
	slot0._inverseFlag = slot5 < 0 and -slot0._inverseFlag or slot0._inverseFlag

	if slot4 <= 1e-05 then
		return
	end

	slot0._speed = slot0.RotateY(slot2, slot3 / slot4 * (slot0._circleAntiClockwise and 1 or -1) * slot1):Mul(slot5 / slot4):Sub(slot2)
end

slot11_0.doNothing = function(slot0)
	if slot0._gravity ~= 0 then
		slot0._verticalSpeed = slot0._verticalSpeed + slot0._gravity * slot0:GetSpeedRatio()
	end
end

slot11_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.EventDispatcher.AttachEventDispatcher(slot0)

	slot0._disposed = false
	slot0._battleProxy = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot0._uniqueID = slot1
	slot0._speedExemptKey = "bullet_" .. slot1
	slot0._IFF = slot2
	slot0._collidedList = {}
	slot0._speed = Vector3.zero
	slot0._exist = true
	slot0._timeStamp = 0
	slot0._dmgEnhanceRate = 1
	slot0._frame = 0
	slot0._reachDestFlag = false
	slot0._verticalSpeed = 0
	slot0._damageList = {}
end

slot11_0.Update = function(slot0, slot1)
	local slot2
	if slot0._disposed then
		return
	end

	slot2 = slot0:GetSpeedRatio()

	slot0:updateSpeed(slot1)
	slot0:updateBarrageTransform(slot1)
	slot0._position:Set(slot0._position.x + slot0._speed.x * slot2, slot0._position.y + slot0._speed.y * slot2, slot0._position.z + slot0._speed.z * slot2)

	slot0._position.y = slot0._position.y + slot0._verticalSpeed * slot2

	if slot0._gravity == 0 then
		slot0._reachDestFlag = slot0._sqrRange < Vector3.SqrDistance(slot0._spawnPos, slot0._position)
	else
		if slot0._fieldSwitchHeight ~= 0 and slot0._position.y <= slot0._fieldSwitchHeight then
			slot0._field = slot9_0.BulletField.SURFACE
		end

		slot0._reachDestFlag = slot0._position.y <= slot5_0.BombDetonateHeight
	end
end

slot11_0.ActiveCldBox = function(slot0)
	slot0._cldComponent:SetActive(true)
end

slot11_0.DeactiveCldBox = function(slot0)
	slot0._cldComponent:SetActive(false)
end

slot11_0.SetStartTimeStamp = function(slot0, slot1)
	slot0._timeStamp = slot1
end

slot11_0.Hit = function(slot0, slot1, slot2)
	if slot0._disposed or not slot0._battleProxy:GetBulletList()[slot0._uniqueID] then
		return
	end

	slot0._collidedList[slot1] = true

	slot0:DispatchEvent(slot0_0.Event.New(slot1_0.HIT, {
		UID = slot1,
		type = slot2
	}))
end

slot11_0.Intercepted = function(slot0)
	if slot0._disposed or not slot0._battleProxy:GetBulletList()[slot0._uniqueID] then
		return
	end

	slot0:DispatchEvent(slot0_0.Event.New(slot1_0.INTERCEPTED, {}))
end

slot11_0.Reflected = function(slot0)
	slot0._speed.x = -slot0._speed.x
end

slot11_0.ResetVelocity = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0._tempData
	slot3 = slot0:GetTemplate().extra_param

	if not slot1 then
		slot1 = slot2.velocity

		if slot3.velocity_offset then
			slot1 = math.random(slot1 - slot3.velocity_offset, slot1 + slot3.velocity_offset)
		elseif slot3.velocity_offsetF then
			slot1 = slot1 + math.random() * 2 * slot3.velocity_offsetF - slot3.velocity_offsetF
		end
	end

	slot0._velocity = slot1
	slot0._convertedVelocity = slot2_0.ConvertBulletSpeed(slot0._velocity)
end

slot11_0.SetTemplateData = function(slot0, slot1)
	local slot2
	slot0._tempData = setmetatable({}, {
		__index = slot1
	})
	slot2 = slot0:GetTemplate().extra_param

	slot0:SetModleID(slot1.modle_ID, slot11_0.ORIGNAL_RES)
	slot0:SetSFXID(slot0._tempData.hit_sfx, slot0._tempData.miss_sfx)
	slot0:ResetVelocity()

	slot0._pierceCount = slot1.pierce_count

	slot0:FixRange()
	slot0:InitCldComponent()

	slot0._accTable = Clone(slot0._tempData.acceleration)

	table.sort(slot0._accTable, function (slot0, slot1)
		return slot0.t < slot1.t
	end)

	slot0._field = slot1.effect_type
	slot0._gravity = slot2.gravity or 0
	slot0._fieldSwitchHeight = slot2.effectSwitchHeight or 0
	slot0._ignoreShield = slot0._tempData.extra_param.ignoreShield == true
	slot0._autoRotate = slot0._tempData.extra_param.dontRotate ~= true

	slot0:SetDiverFilter()
end

slot11_0.GetModleID = function(slot0)
	local slot2
	slot2 = nil

	return (slot0._IFF ~= slot5_0.FOE_CODE or slot0._mirrorSkin == slot11_0.MIRROR_SKIN_RES and slot0._modleID .. slot11_0.MIRROR_RES or slot0._mirrorSkin == slot11_0.ORIGNAL_RES and slot0:GetTemplate().extra_param.mirror == true and slot0._modleID .. slot11_0.MIRROR_RES or slot0._modleID) and slot0._modleID
end

slot11_0.ORIGNAL_RES = -1
slot11_0.SKIN_RES = 0
slot11_0.MIRROR_SKIN_RES = 1

slot11_0.SetModleID = function(slot0, slot1, slot2, slot3)
	slot0._modleID = slot1
	slot0._mirrorSkin = slot2

	if slot3 and slot3 ~= "" then
		slot0._tempData.hit_fx = slot3
	end
end

slot11_0.SetSFXID = function(slot0, slot1, slot2)
	if slot1 then
		slot0._hitSFX = slot1
	end

	if slot2 then
		slot0._missSFX = slot2
	end
end

slot11_0.SetShiftInfo = function(slot0, slot1, slot2)
	local slot5
	slot3 = 0
	slot4 = 0
	slot5 = slot0:GetTemplate().extra_param

	if slot5.randomLaunchOffsetX then
		slot3 = math.random() * slot5.randomLaunchOffsetX * 2 - slot5.randomLaunchOffsetX
	end

	if slot5.randomLaunchOffsetZ then
		slot4 = math.random() * slot5.randomLaunchOffsetZ * 2 - slot5.randomLaunchOffsetZ
	end

	slot0._offsetX = slot1 + slot3
	slot0._offsetZ = slot2 + slot4
end

slot11_0.SetRotateInfo = function(slot0, slot1, slot2, slot3)
	local slot4
	slot0._targetPos = slot1
	slot0._baseAngle = slot2
	slot0._barrageAngle = slot3
	slot4 = slot0._barrageAngle % 360

	if slot4 > 0 and slot4 < 180 then
		for slot8, slot9 in ipairs(slot0._accTable) do
			if slot9.flip then
				slot9.v = slot9.v * -1
			end
		end
	end
end

slot11_0.SetBarrageTransformTempate = function(slot0, slot1)
	if #slot1 > 0 then
		slot0._barrageTransData = slot1
	end
end

slot11_0.SetAttr = function(slot0, slot1)
	slot0_0.Battle.BattleAttr.SetAttr(slot0, slot1)
end

slot11_0.GetAttr = function(slot0)
	return slot0_0.Battle.BattleAttr.GetAttr(slot0)
end

slot11_0.SetStandHostAttr = function(slot0, slot1)
	slot0._standUnit = {}

	slot0_0.Battle.BattleAttr.SetAttr(slot0._standUnit, slot1)
end

slot11_0.GetWeaponHostAttr = function(slot0)
	if slot0._standUnit then
		return slot0_0.Battle.BattleAttr.GetAttr(slot0._standUnit)
	else
		return slot0:GetAttr()
	end
end

slot11_0.GetWeaponAtkAttr = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:GetWeaponHostAttr()
	slot2 = nil
	slot3 = slot0._weapon:GetAtkAttrTrasnform(slot1)

	return slot3 and slot3 or slot0_0.Battle.BattleAttr.GetAtkAttrByType(slot1, slot0:GetWeaponTempData().attack_attribute)
end

slot11_0.GetWeaponCardPuzzleEnhance = function(slot0)
	return slot0._weapon:GetCardPuzzleDamageEnhance()
end

slot11_0.SetDamageEnhance = function(slot0, slot1)
	slot0._dmgEnhanceRate = slot1
end

slot11_0.GetDamageEnhance = function(slot0)
	return slot0._dmgEnhanceRate
end

slot11_0.GetAttrByName = function(slot0, slot1)
	return slot0_0.Battle.BattleAttr.GetCurrent(slot0, slot1)
end

slot11_0.GetVerticalSpeed = function(slot0)
	return slot0._verticalSpeed
end

slot11_0.IsGravitate = function(slot0)
	return slot0._gravity ~= 0
end

slot11_0.SetBuffTrigger = function(slot0, slot1)
	slot0._host = slot1
	slot0._buffTriggerFun = {}
end

slot11_0.SetBuffFun = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0._buffTriggerFun[slot1]
	slot3 = slot3 or {}
	slot3[#slot3 + 1] = slot2
	slot0._buffTriggerFun[slot1] = slot3
end

slot11_0.BuffTrigger = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0._host

	if slot3 then
		if table.contains(slot10_0, slot3:GetUnitType()) then
			slot0._host:TriggerBuff(slot1, slot2)
		elseif slot3:IsAlive() then
			slot0._host:TriggerBuff(slot1, slot2)

			slot4 = slot0._buffTriggerFun[slot1]

			if slot4 then
				for slot8, slot9 in ipairs(slot4) do
					slot9(slot0._host, slot2)
				end
			end
		end
	end
end

slot11_0.SetIsCld = function(slot0, slot1)
	slot0._needCld = slot1
end

slot11_0.GetIsCld = function(slot0)
	return slot0._needCld
end

slot11_0.IsIngoreCld = function(slot0)
	return slot0._tempData.extra_param.ingoreCld
end

slot11_0.IsFragile = function(slot0)
	return slot0._tempData.extra_param.fragile
end

slot11_0.IsIndiscriminate = function(slot0)
	return slot0._tempData.extra_param.indiscriminate
end

slot11_0.GetExtraTag = function(slot0)
	return slot0._tempData.extra_param.tag
end

slot11_0.AppendDamageUnit = function(slot0, slot1)
	slot0._damageList[#slot0._damageList + 1] = slot1
end

slot11_0.DamageUnitListWriteback = function(slot0)
	slot0._weapon:UpdateCombo(slot0._damageList)
end

slot11_0.HasAcceleration = function(slot0)
	return #slot0._accTable ~= 0
end

slot11_0.IsTracker = function(slot0)
	return slot0._accTable.tracker
end

slot11_0.IsOrbit = function(slot0)
	return slot0._accTable.orbit
end

slot11_0.IsCircle = function(slot0)
	return slot0._accTable.circle
end

slot11_0.GetAcceleration = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot0._lastAccTime = slot0._lastAccTime or slot0._timeStamp
	slot2 = math.modf((slot1 - slot0._lastAccTime) / slot11_0.ACC_INTERVAL)
	slot0._lastAccTime = slot0._lastAccTime + slot11_0.ACC_INTERVAL * slot2
	slot3 = slot1 - slot0._timeStamp
	slot4 = #slot0._accTable

	while slot4 > 0 do
		slot5 = slot0._accTable[slot4]

		if slot3 + slot11_0.ACC_INTERVAL < slot5.t then
			slot4 = slot4 - 1
		else
			return slot5.u * slot2, slot5.v * slot2
		end
	end

	return 0, 0
end

slot11_0.reverseAcceleration = function(slot0)
	for slot4, slot5 in ipairs(slot0._accTable) do
		slot5.u = slot5.u * -1
	end
end

slot11_0.GetDistance = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0._battleProxy.FrameIndex

	if slot0._frame ~= slot2 then
		slot0._distanceBackup = {}
		slot0._frame = slot2
	end

	slot3 = slot0._distanceBackup[slot1]

	if slot3 == nil then
		slot3 = Vector3.Distance(slot0:GetPosition(), slot1:GetPosition())
		slot0._distanceBackup[slot1] = slot3

		slot1:backupDistance(slot0, slot3)
	end

	return slot3
end

slot11_0.backupDistance = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0._battleProxy.FrameIndex

	if slot0._frame ~= slot3 then
		slot0._distanceBackup = {}
		slot0._frame = slot3
	end

	slot0._distanceBackup[slot1] = slot2
end

slot11_0.getTrackingTarget = function(slot0)
	return slot0._tarckingTarget
end

slot11_0.setTrackingTarget = function(slot0, slot1)
	slot0._tarckingTarget = slot1
end

slot11_0.SetWeapon = function(slot0, slot1)
	slot0._weapon = slot1

	if slot1 then
		slot0._correctedDMG = slot0._weapon:GetCorrectedDMG()
	end
end

slot11_0.GetWeapon = function(slot0)
	return slot0._weapon
end

slot11_0.GetCorrectedDMG = function(slot0)
	return slot0._correctedDMG
end

slot11_0.OverrideCorrectedDMG = function(slot0, slot1)
	slot0._correctedDMG = slot2_0.WeaponDamagePreCorrection(slot0._weapon, slot1)
end

slot11_0.GetWeaponTempData = function(slot0)
	return slot0._weapon:GetTemplateData()
end

slot11_0.GetPosition = function(slot0)
	return slot0._position or Vector3.zero
end

slot11_0.SetSpawnPosition = function(slot0, slot1)
	local slot2
	slot0._spawnPos = slot1
	slot0._position = slot1:Clone()

	if slot0._gravity ~= 0 then
		slot2 = math.atan2(slot0._speed.x, slot0._speed.z)

		if slot2 == 0 then
			slot0._verticalSpeed = 0
		else
			slot3 = Vector3(math.cos(slot2) * 60, math.sin(slot2) * 60)
			slot0._verticalSpeed = -0.5 * slot0._gravity * 60 / slot0._convertedVelocity
		end
	end
end

slot11_0.GetSpawnPosition = function(slot0)
	return slot0._spawnPos
end

slot11_0.GetTemplate = function(slot0)
	return slot0._tempData
end

slot11_0.GetType = function(slot0)
	return slot0._tempData.type
end

slot11_0.GetHitSFX = function(slot0)
	return slot0._hitSFX
end

slot11_0.GetMissSFX = function(slot0)
	return slot0._missSFX
end

slot11_0.GetOutBound = function(slot0)
	return slot0._tempData.out_bound
end

slot11_0.GetUniqueID = function(slot0)
	return slot0._uniqueID
end

slot11_0.GetOffset = function(slot0)
	return slot0._offsetX, slot0._offsetZ, slot0._isOffsetPriority
end

slot11_0.GetRotateInfo = function(slot0)
	return slot0._targetPos, slot0._baseAngle, slot0._barrageAngle
end

slot11_0.IsOutRange = function(slot0)
	return slot0._reachDestFlag
end

slot11_0.SetYAngle = function(slot0, slot1)
	slot0._yAngle = slot1
end

slot11_0.SetOffsetPriority = function(slot0, slot1)
	slot0._isOffsetPriority = slot1 or false
end

slot11_0.GetOffsetPriority = function(slot0)
	return slot0._isOffsetPriority
end

slot11_0.GetYAngle = function(slot0)
	return slot0._yAngle
end

slot11_0.GetCurrentYAngle = function(slot0)
	local slot2
	slot1 = Vector3.Normalize(slot0._speed)
	slot2 = math.acos(slot1.x) / math.deg2Rad

	if slot1.z < 0 then
		slot2 = 360 - slot2
	end

	return slot2
end

slot11_0.GetIFF = function(slot0)
	return slot0._IFF
end

slot11_0.GetHost = function(slot0)
	return slot0._host
end

slot11_0.GetPierceCount = function(slot0)
	return slot0._pierceCount
end

slot11_0.AppendAttachBuff = function(slot0, slot1)
	slot0._attachBuffList = slot0._attachBuffList or slot0:generateAttachBuffList()

	table.insert(slot0._attachBuffList, slot1)
end

slot11_0.GetAttachBuff = function(slot0)
	slot0._attachBuffList = slot0._attachBuffList or slot0:generateAttachBuffList()

	return slot0._attachBuffList
end

slot11_0.generateAttachBuffList = function(slot0)
	local slot1
	slot1 = {}
	slot2 = slot0:GetTemplate().attach_buff or {}

	for slot6, slot7 in ipairs(slot0:GetTemplate().attach_buff) do
		table.insert(slot1, {
			buff_id = slot7.buff_id,
			level = slot7.buff_level,
			rant = slot7.rant,
			hit_ignore = slot7.hit_ignore,
			group_level = slot7.group_level
		})
	end

	return slot1
end

slot11_0.GetEffectField = function(slot0)
	return slot0._field
end

slot11_0.SetDiverFilter = function(slot0, slot1)
	if slot1 == nil then
		slot0._diveFilter = slot0._tempData.extra_param.diveFilter or {
			2
		}
	else
		slot0._diveFilter = slot1
	end
end

slot11_0.GetDiveFilter = function(slot0)
	return slot0._diveFilter
end

slot11_0.GetVelocity = function(slot0)
	return slot0._velocity
end

slot11_0.GetConvertedVelocity = function(slot0)
	return slot0._convertedVelocity
end

slot11_0.GetSpeedExemptKey = function(slot0)
	return slot0._speedExemptKey
end

slot11_0.IsCollided = function(slot0, slot1)
	return slot0._collidedList[slot1]
end

slot11_0.GetExist = function(slot0)
	return slot0._exist
end

slot11_0.SetExist = function(slot0, slot1)
	slot0._exist = slot1
end

slot11_0.GetIgnoreShield = function(slot0)
	return slot0._ignoreShield
end

slot11_0.SetIgnoreShield = function(slot0, slot1)
	slot0._ignoreShield = slot1
end

slot11_0.IsAutoRotate = function(slot0)
	return slot0._autoRotate
end

slot11_0.Dispose = function(slot0)
	slot0._disposed = true
	slot0._dataProxy = nil

	slot0_0.EventDispatcher.DetachEventDispatcher(slot0)
end

slot11_0.InitCldComponent = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:GetTemplate().cld_box
	slot2 = slot0:GetTemplate().cld_offset
	slot3 = slot2[1]

	if slot0:GetIFF() == slot5_0.FOE_CODE then
		slot3 = slot3 * -1
	end

	slot0._cldComponent = slot0_0.Battle.BattleCubeCldComponent.New(slot1[1], slot1[2], slot1[3], slot3, slot2[3])

	slot0._cldComponent:SetCldData({
		type = slot9_0.CldType.BULLET,
		IFF = slot0:GetIFF(),
		UID = slot0:GetUniqueID()
	})
end

slot11_0.ResetCldSurface = function(slot0)
	local slot1
	slot1 = slot0:GetDiveFilter()

	if slot1 and #slot1 == 0 then
		slot0:GetCldData().Surface = slot9_0.OXY_STATE.DIVE
	else
		slot0:GetCldData().Surface = slot9_0.OXY_STATE.FLOAT
	end
end

slot11_0.GetBoxSize = function(slot0)
	return slot0._cldComponent:GetCldBoxSize()
end

slot11_0.GetCldBox = function(slot0)
	return slot0._cldComponent:GetCldBox(slot0:GetPosition())
end

slot11_0.GetCldData = function(slot0)
	return slot0._cldComponent:GetCldData()
end

slot11_0.GetSpeed = function(slot0)
	return slot0._speed
end

slot11_0.GetSpeedRatio = function(slot0)
	return slot4_0.GetSpeedRatio(slot0._speedExemptKey, slot0._IFF)
end

slot11_0.InitSpeed = function(slot0, slot1)
	local slot2
	if slot0._yAngle == nil then
		slot0._yAngle = (slot1 or slot0._baseAngle) + slot0._barrageAngle
	end

	slot0:calcSpeed()

	if slot0:HasAcceleration() then
		slot0._speedLength = slot0._speed:Magnitude()
		slot2 = math.deg2Rad * slot0._yAngle
		slot0._speedNormal = Vector3(math.cos(slot2), 0, math.sin(slot2))
		slot0._speedCross = Vector3.Cross(slot0._speedNormal, slot3_0)
		slot0.updateSpeed = slot11_0.doAccelerate
	elseif slot0:IsTracker() then
		slot2 = slot0._accTable.tracker
		slot0._trackRange = slot2.range
		slot0._cosAngularSpeed = math.deg2Rad * slot2.angular
		slot0._sinAngularSpeed = math.deg2Rad * slot2.angular
		slot0._negativeCosAngularSpeed = math.deg2Rad * slot2.angular * -1
		slot0._negativeSinAngularSpeed = math.deg2Rad * slot2.angular * -1
		slot0.updateSpeed = slot11_0.doTrack
	elseif slot0:IsCircle() then
		slot2 = slot0._accTable.circle
		slot0._originPos = slot2.center or slot0._targetPos
		slot0._circleAntiClockwise = tobool(slot2.antiClockWise)
		slot0._centripetalSpeed = (slot2.centripetalSpeed or 0) * slot8_0
		slot0._inverseFlag = 1
		slot0.updateSpeed = slot11_0.doCircle
	else
		slot0.updateSpeed = slot11_0.doNothing
	end
end

slot11_0.InheritSpeed = function(slot0, slot1)
	slot0._speed = Vector3(slot1.x, slot1.y, slot1.z)
	slot0._speedInited = true
end

slot11_0.calcSpeed = function(slot0)
	local slot2, slot3
	if slot0._speedInited then
		return
	end

	slot2 = slot2_0.ConvertBulletSpeed(slot0._velocity * (1 + slot0_0.Battle.BattleAttr.GetCurrent(slot0, "bulletSpeedRatio")))
	slot3 = math.deg2Rad * slot0._yAngle
	slot0._speed = Vector3(slot2 * math.cos(slot3), 0, slot2 * math.sin(slot3))
end

slot11_0.updateBarrageTransform = function(slot0, slot1)
	local slot3, slot4
	if not slot0._barrageTransData or #slot0._barrageTransData == 0 then
		return
	end

	slot3 = slot0._barrageTransData[1]

	if slot3.transStartDelay <= slot1 - slot0._timeStamp then
		if slot3.transAimAngle then
			slot0._yAngle = slot3.transAimAngle
		else
			slot0._yAngle = math.rad2Deg * math.atan2(slot3.transAimPosZ - slot0._position.z, slot3.transAimPosX - slot0._position.x)
		end

		slot0:calcSpeed()
		table.remove(slot0._barrageTransData, 1)

		slot4 = slot0._barrageTransData[1]

		if slot4 then
			slot4.transStartDelay = slot4.transStartDelay + slot3.transStartDelay
		end
	end
end

slot11_0.GetCurrentDistance = function(slot0)
	return Vector3.Distance(slot0._spawnPos, slot0._position)
end

slot11_0.SetOutRangeCallback = function(slot0, slot1)
	slot0._outRangeFunc = slot1
end

slot11_0.OutRange = function(slot0)
	if slot0._disposed or not slot0._battleProxy:GetBulletList()[slot0._uniqueID] then
		return
	end

	slot0:DispatchEvent(slot0_0.Event.New(slot1_0.OUT_RANGE, {}))
	slot0:_outRangeFunc()
end

slot11_0.FixRange = function(slot0, slot1, slot2)
	local slot3
	slot1 = slot1 or slot0._tempData.range
	slot2 = slot2 or 0
	slot3 = slot0._tempData.range_offset

	if slot3 == 0 then
		slot0._range = slot1
	else
		slot0._range = slot1 + slot3 * (math.random() - 0.5)
	end

	slot0._range = math.max(0, slot0._range + slot2)
	slot0._sqrRange = slot0._range * slot0._range
end

slot11_0.ImmuneBombCLS = function(slot0)
	return slot0:GetTemplate().extra_param.ignoreB
end

slot11_0.ImmuneCLS = function(slot0)
	return slot0._immuneCLS
end

slot11_0.SetImmuneCLS = function(slot0, slot1)
	slot0._immuneCLS = slot1
end

slot11_0.IsSpectreBullet = function(slot0)
	return slot0:GetTemplate().extra_param.spectre
end
