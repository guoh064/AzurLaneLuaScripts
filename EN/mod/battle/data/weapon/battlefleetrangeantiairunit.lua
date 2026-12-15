local slot1, slot6, slot7, slot0_0, slot2_0, slot3_0, slot4_0, slot5_0, slot8_0, slot9_0, slot10_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleEvent
slot2_0 = slot0_0.Battle.BattleFormulas
slot3_0 = slot0_0.Battle.BattleConst
slot4_0 = slot0_0.Battle.BattleConfig
slot5_0 = slot0_0.Battle.BattleDataFunction
slot6 = slot0_0.Battle.BattleAttr
slot7 = slot0_0.Battle.BattleVariable
slot8_0 = slot3_0.WeaponSearchType
slot9_0 = slot3_0.WeaponSuppressType
slot10_0 = class("BattleFleetRangeAntiAirUnit", slot0_0.Battle.BattleWeaponUnit)
slot0_0.Battle.BattleFleetRangeAntiAirUnit = slot10_0
slot10_0.__name = "BattleFleetRangeAntiAirUnit"

slot10_0.Ctor = function(slot0)
	slot10_0.super.Ctor(slot0)

	slot0._currentState = slot10_0.STATE_DISABLE

	slot0:init()
end

slot10_0.init = function(slot0)
	slot0._crewUnitList = {}
	slot0._hitFXResIDList = {}
	slot0._range = 0
	slot0._majorEmitterList = {}
	slot0._GCD = 0.5
	slot0._tmpData = {
		bullet_ID = {
			slot4_0.AntiAirConfig.RangeBulletID
		},
		barrage_ID = {
			slot4_0.AntiAirConfig.RangeBarrageID
		},
		aim_type = slot3_0.WeaponAimType.AIM,
		axis_angle = 0,
		search_type = slot8_0.SECTOR,
		suppress = slot9_0.NONE,
		queue = 0,
		action_index = "",
		fire_sfx = "battle/cannon-air",
		spawn_bound = slot4_0.AntiAirConfig.RangeAntiAirBone,
		shakescreen = 0,
		fire_fx_loop_type = 0,
		attack_attribute = slot3_0.WeaponDamageAttr.AIR,
		attack_attribute_ratio = 100,
		expose = 0
	}
	slot0._fireFXFlag = slot0._tmpData.fire_fx_loop_type
	slot0._preCastInfo = {}
	slot0._convertedBulletVelocity = slot2_0.ConvertBulletSpeed(slot5_0.GetBulletTmpDataFromID(slot0._tmpData.bullet_ID[1]).velocity)
	slot0._bulletList = slot0._tmpData.bullet_ID

	slot0:ShiftBarrage(slot0._tmpData.barrage_ID)
end

slot10_0.AppendCrewUnit = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetFleetRangeAntiAirList()

	if #slot2 > 0 then
		slot0._currentState = slot10_0.STATE_READY
		slot0._crewUnitList[slot1] = slot2

		slot0:flush()
	end
end

slot10_0.RemoveCrewUnit = function(slot0, slot1)
	if slot0._crewUnitList[slot1] then
		if slot1 == slot0._host then
			slot0._host:DetachFleetRangeAAWeapon()
		end

		slot0._crewUnitList[slot1] = nil

		slot0:flush()
	end
end

slot10_0.FlushCrewUnit = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetFleetRangeAntiAirList()

	if #slot2 <= 0 then
		slot0:RemoveCrewUnit(slot1)
	elseif slot0._crewUnitList[slot1] == nil then
		slot0:AppendCrewUnit(slot1)
	else
		slot0._crewUnitList[slot1] = slot2

		slot0:flush()
	end
end

slot10_0.Spawn = function(slot0, slot1, slot2)
	slot3 = nil
	slot5 = slot0._dataProxy:CreateBulletUnit(slot1, slot0._host, slot0, slot0:getAimPoint(slot2))

	slot0:setBulletSkin(slot5, slot1)
	slot0:TriggerBuffWhenSpawn(slot5)

	return slot5
end

slot10_0.getAimPoint = function(slot0, slot1)
	slot2 = nil

	if target then
		slot3 = slot1:GetPosition()
		slot2 = Vector3(slot3.x + slot0._aimOffset, 0, slot3.z)
	else
		slot3 = slot0:GetHost():GetPosition()
		slot2 = Vector3(slot3.x + slot0._maxRangeSqr * slot0._hostIFF + slot0._aimOffset, 0, slot3.z)
	end

	return slot2
end

slot10_0.GetCrewUnitList = function(slot0)
	return slot0._crewUnitList
end

slot10_0.GetRange = function(slot0)
	return slot0._range
end

slot10_0.GetAttackAngle = function(slot0)
	return slot0._aimAngle
end

slot10_0.GetReloadTime = function(slot0)
	return slot0._interval
end

slot10_0.flush = function(slot0)
	local slot1, slot2, slot13, slot14
	slot0._range = 0
	slot0._interval = 0
	slot0._aimAngle = 0
	slot0._aimOffset = 0
	slot0._maxRangeSqr = 0
	slot0._minRangeSqr = 0
	slot0._hitFXResIDList = {}
	slot0._SFXID = nil
	slot0._exploRange = 0
	slot1 = {}
	slot2 = 0

	for slot6, slot7 in pairs(slot0._crewUnitList) do
		for slot11, slot12 in ipairs(slot7) do
			slot2 = slot2 + 1
			slot0._interval = slot0._interval + slot12:GetReloadTime()
			slot13 = slot12:GetTemplateData()
			slot0._range = slot0._range + slot13.range
			slot0._SFXID = slot13.fire_sfx
			slot0._aimAngle = slot0._aimAngle + slot12:GetAttackAngle()
			slot0._maxRangeSqr = slot0._maxRangeSqr + slot12:GetWeaponMaxRange()
			slot0._minRangeSqr = slot0._minRangeSqr + slot12:GetWeaponMinRange()
			slot14 = slot5_0.GetBulletTmpDataFromID(slot12:GetTemplateData().bullet_ID[1])
			slot0._hitFXResIDList[slot12] = slot14.hit_fx
			slot0._exploRange = slot0._exploRange + slot14.hit_type.range
			slot0._aimOffset = slot0._aimOffset + (slot14.extra_param.aim_offset or 0)
		end

		slot1[#slot1 + 1] = {
			weight = slot2_0.AntiAirPowerWeight(slot6:GetAttrByName("antiAirPower")),
			rst = slot6
		}
	end

	if slot2 == 0 then
		slot0._currentState = slot10_0.STATE_DISABLE
	else
		slot0:SwitchHost()

		slot0._maxRangeSqr = slot0._maxRangeSqr / slot2
		slot0._minRangeSqr = slot0._minRangeSqr / slot2
		slot0._exploRange = slot0._exploRange / slot2
		slot0._aimAngle = slot0._aimAngle / slot2
		slot0._aimOffset = slot0._aimOffset / slot2 * slot0._host:GetIFF()
		slot0._interval = slot0._interval / slot2 + 0.5
		slot0._weightList, slot0._totalWeight = slot2_0.GenerateWeightList(slot1)
	end
end

slot10_0.DoAreaSplit = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = function(slot0)
		local slot1, slot2, slot3, slot4, slot8
		slot1 = {}
		slot2 = slot0_1._dataProxy:GetAircraftList()

		for slot6, slot7 in ipairs(slot0) do
			if slot7.Active then
				slot8 = slot2[slot7.UID]

				if slot8 and slot8:IsVisitable() then
					slot1[#slot1 + 1] = slot8
				end
			end
		end

		slot3 = slot2_0.CalculateFleetAntiAirTotalDamage(slot0_1)
		slot4 = slot2_0.GetMeteoDamageRatio(#slot1)

		for slot8, slot9 in ipairs(slot1) do
			slot0_1._dataProxy:HandleDirectDamage(slot9, math.max(1, math.floor(slot3 * slot4[slot8])), slot2_0.WeightListRandom(slot0_1._weightList, slot0_1._totalWeight))
		end
	end

	for slot6, slot7 in pairs(slot0_1._crewUnitList) do
		slot6:TriggerBuff(slot3_0.BuffEffectType.ON_ANTIAIR_FIRE_FAR, {})
		slot6:PlayFX(slot7[1]:GetTemplateData().fire_fx, true)
	end

	for slot6, slot7 in pairs(slot0_1._hitFXResIDList) do
		pg.EffectMgr.GetInstance():PlayBattleEffect(slot0_0.Battle.BattleFXPool.GetInstance():GetFX(slot7), slot1:GetPosition() + Vector3((math.random() * 2 - 1) * slot0_1._exploRange, 10, (math.random() * 2 - 1) * slot0_1._exploRange), true)
	end

	slot0_1._dataProxy:SpawnColumnArea(slot3_0.BulletField.AIR, slot1:GetIFF(), slot1:GetPosition(), slot0_1._exploRange, -1, slot2)

	if RANGE_ANTI_AREA then
		slot3 = slot0_0.Battle.BattleFXPool.GetInstance():GetFX("AlertArea")
		slot3.transform.localScale = Vector3(slot0_1._exploRange, 1, slot0_1._exploRange)

		pg.EffectMgr.GetInstance():PlayBattleEffect(slot3, slot1:GetPosition())
	end

	slot0_1._dataProxy:RemoveBulletUnit(slot1:GetUniqueID())
end

slot10_0.SwitchHost = function(slot0)
	local slot1, slot2
	slot1 = {}

	for slot5, slot6 in pairs(slot0._crewUnitList) do
		table.insert(slot1, slot5)
	end

	table.sort(slot1, function (slot0, slot1)
		return slot0:GetMainUnitIndex() < slot1:GetMainUnitIndex()
	end)

	slot2 = slot1[1]

	if slot0._host == slot2 then
		return
	end

	slot0:SetHostData(slot2)
	slot0._host:AttachFleetRangeAAWeapon(slot0)
end

slot10_0.GetFilteredList = function(slot0)
	return slot0:FilterAngle(slot0:FilterRange(slot0:FilterTarget()))
end

slot10_0.FilterTarget = function(slot0)
	local slot2
	slot2 = {}
	slot3 = slot0._host:GetIFF()
	slot4 = 1

	for slot8, slot9 in pairs(slot0._dataProxy:GetAircraftList()) do
		if slot9:GetIFF() ~= slot3 and slot9:IsVisitable() then
			slot2[slot4] = slot9
			slot4 = slot4 + 1
		end
	end

	return slot2
end

slot10_0.Update = function(slot0)
	if slot0._currentState ~= slot10_0.STATE_DISABLE then
		slot10_0.super.Update(slot0)
	end
end

slot10_0.RemovePrecastTimer = function(slot0)
end

slot10_0.Dispose = function(slot0)
	slot10_0.super.Dispose(slot0)

	slot0._crewUnitList = nil
	slot0._weightList = nil
	slot0._hitFXResIDList = nil
	slot0._SFXID = nil
end
