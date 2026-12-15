local slot3, slot0_0, slot1_0, slot2_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2_0 = slot0_0.Battle.BattleConfig
slot3 = slot0_0.Battle.BattleEvent
slot4_0 = class("BattleSkillCLSArea", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillCLSArea = slot4_0
slot4_0.__name = "BattleSkillCLSArea"
slot4_0.TYPE_BULLET = 1
slot4_0.TYPE_AIRCRAFT = 2
slot4_0.TYPE_MINION = 3

slot4_0.Ctor = function(slot0, slot1)
	slot4_0.super.Ctor(slot0, slot1, lv)

	slot0._range = slot0._tempData.arg_list.range
	slot0._width = slot0._tempData.arg_list.width
	slot0._height = slot0._tempData.arg_list.height
	slot0._minRange = slot0._tempData.arg_list.minRange or 0
	slot0._angle = slot0._tempData.arg_list.angle
	slot0._lifeTime = slot0._tempData.arg_list.life_time
	slot0._fx = slot0._tempData.arg_list.effect
	slot0._moveType = slot0._tempData.arg_list.move_type
	slot0._speed = slot0._tempData.arg_list.speed_x
	slot0._finaleFX = slot0._tempData.arg_list.finale_effect
	slot0._delayCLS = slot0._tempData.arg_list.cld_delay
	slot0._bulletType = slot0._tempData.arg_list.bullet_type_list
	slot0._damageSrcUnitTag = slot0._tempData.arg_list.damage_tag_list
	slot0._damageParamA = slot0._tempData.arg_list.damage_param_a
	slot0._damageParamB = slot0._tempData.arg_list.damage_param_b
	slot0._damageSFX = slot0._tempData.arg_list.damage_sfx or ""
	slot0._damageBuffID = slot0._tempData.arg_list.buff_id
	slot0._damageBuffLV = slot0._tempData.arg_list.buff_lv
	slot0._damageDiveFilter = slot0._tempData.arg_list.diveFilter or {
		2
	}
	slot0._damageDiveDMGRate = slot0._tempData.arg_list.diveDamageRate or {
		1,
		1
	}
	slot0._delayCLSTimerList = {}
end

slot4_0.DoDataEffect = function(slot0, slot1)
	slot0:doCLS(slot1)
end

slot4_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:doCLS(slot1)
end

slot4_0.doCLS = function(slot0_1, slot1_1)
	local slot5, slot6, slot7, slot11, slot2_1
	if slot0_1._angle then
		slot0_1:cacheSectorData(slot1_1)
	end

	slot2_1 = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot0_1._cldArea = slot0_1:generateArea(slot1_1, slot1_0.AOEField.BULLET, function (slot0)
		for slot4, slot5 in ipairs(slot0) do
			local slot6_2, slot7_2
			slot6_2 = slot5.UID
			slot7_2 = slot2_1:GetBulletList()[slot5.UID]

			if slot7_2:GetExist() and slot0_1:checkBulletType(slot7_2) and not slot7_2:ImmuneCLS() and not slot7_2:ImmuneBombCLS() and not slot0_1:isEnterBlind(slot7_2) and not slot0_1:isOutOfAngle(slot7_2) then
				if slot0_1._delayCLS then
					local slot8_2
					slot8_2 = nil
					slot8_2 = pg.TimeMgr.GetInstance():AddBattleTimer("clsBullet", -1, slot0_1._delayCLS, function ()
						if slot7_2:GetExist() then
							slot2_1:RemoveBulletUnit(slot6_2)
						end

						pg.TimeMgr.GetInstance():RemoveBattleTimer(slot8_2)

						slot0_1._delayCLSTimerList[slot8_2] = nil
					end, true)
					slot0_1._delayCLSTimerList[slot8_2] = true
				else
					slot2_1:RemoveBulletUnit(slot6_2)
				end
			end
		end
	end, function ()
		for slot3, slot4 in pairs(slot0_1._delayCLSTimerList) do
			slot3.func()
			pg.TimeMgr.GetInstance():RemoveBattleTimer(slot3)

			slot0_1._delayCLSTimerList[slot3] = nil
		end

		slot0_1._delayCLSTimerList = {}

		if slot0_1._finaleFX then
			slot2_1:SpawnEffect(slot0_1._finaleFX, slot0_1._cldArea:GetPosition(), 1)
		end
	end, slot0_1._fx)

	if slot0_1._damageSrcUnitTag then
		local slot8_1
		slot5 = slot0_0.Battle.BattleTargetChoise.TargetAllHelp(slot1_1)
		slot5 = slot0_0.Battle.BattleTargetChoise.TargetShipTag(slot1_1, {
			ship_tag_list = slot0_1._damageSrcUnitTag
		}, slot5)
		slot6 = #slot5

		if slot6 <= 0 then
			return
		end

		slot7 = 0

		for slot11, slot12 in ipairs(slot5) do
			slot7 = slot7 + slot12:GetAttrByName("formulaLevel")
		end

		slot8_1 = slot0_1._damageParamA + math.floor(slot7 / slot6) * slot0_1._damageParamB

		slot11 = function()
		end

		slot0_1:generateArea(slot1_1, slot1_0.AOEField.SURFACE, function (slot0)
			local slot7, slot9, slot10
			for slot4, slot5 in ipairs(slot0) do
				if slot5.Active then
					slot7 = slot2_1:GetUnitList()[slot5.UID]
					slot9 = math.floor(slot0_1._damageDiveDMGRate[slot7:GetCurrentOxyState()] * slot8_1)

					slot2_1:HandleDirectDamage(slot7, slot8_1)
					slot0_0.Battle.PlayBattleSFX(slot0_1._damageSFX)

					if slot0_1._damageBuffID and slot7:IsAlive() then
						slot10 = slot0_0.Battle.BattleBuffUnit.New(slot0_1._damageBuffID, nil, slot1_1)

						slot10:SetOrb(slot1_1, slot0_1._damageBuffLV or 1)
						slot7:AddBuff(slot10)
					end
				end
			end
		end, function ()
		end):SetDiveFilter(slot0_1._damageDiveFilter)
	end
end

slot4_0.generateArea = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8, slot9, slot10
	slot6 = function()
	end

	slot7 = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot8 = slot1:GetIFF()
	slot9 = nil

	if slot0._range then
		slot9 = slot7:SpawnLastingColumnArea(slot2, slot8, slot1:GetPosition(), slot0._range, slot0._lifeTime, slot3, slot6, false, slot5, slot4)
	else
		slot9 = slot7:SpawnLastingCubeArea(slot2, slot8, slot1:GetPosition(), slot0._width, slot0._height, slot0._lifeTime, slot3, slot6, false, slot5, slot4)

		if slot8 == slot2_0.FRIENDLY_CODE then
			slot9:SetAnchorPointAlignment(slot9.ALIGNMENT_LEFT)
		elseif slot8 == slot2_0.FOE_CODE then
			slot9:SetAnchorPointAlignment(slot9.ALIGNMENT_RIGHT)
		end
	end

	slot10 = slot0_0.Battle.BattleAOEMobilizedComponent.New(slot9)

	slot10:SetReferenceUnit(slot1)
	slot10:ConfigData(slot0._moveType, {
		speedX = slot0._speed * slot8
	})

	return slot9
end

slot4_0.cacheSectorData = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetIFF()
	slot0._upperEdge = math.deg2Rad * slot0._angle / 2
	slot0._lowerEdge = -1 * slot0._upperEdge

	if slot2 == slot2_0.FRIENDLY_CODE then
		slot0._normalizeOffset = 0
	elseif slot2 == slot2_0.FOE_CODE then
		slot0._normalizeOffset = math.pi
	end

	slot0._wholeCircle = math.pi - slot0._normalizeOffset
	slot0._negativeCircle = -math.pi - slot0._normalizeOffset
	slot0._wholeCircleNormalizeOffset = slot0._normalizeOffset - math.pi * 2
	slot0._negativeCircleNormalizeOffset = slot0._normalizeOffset + math.pi * 2
end

slot4_0.isOutOfAngle = function(slot0, slot1)
	local slot4
	if not slot0._angle then
		return false
	end

	slot2 = slot1:GetPosition()
	slot3 = slot0._cldArea:GetPosition()
	slot4 = math.atan2(slot2.z - slot3.z, slot2.x - slot3.x)
	slot4 = slot0._wholeCircle < slot4 and slot4 + slot0._wholeCircleNormalizeOffset or slot4 < slot0._negativeCircle and slot4 + slot0._negativeCircleNormalizeOffset or slot4 + slot0._normalizeOffset

	if slot0._lowerEdge < slot4 and slot4 < slot0._upperEdge then
		return false
	else
		return true
	end
end

slot4_0.isEnterBlind = function(slot0, slot1)
	if slot0._minRange == 0 then
		return false
	end

	return Vector3.BattleDistance(slot0._cldArea:GetPosition(), slot1:GetPosition()) < slot0._minRange
end

slot4_0.checkBulletType = function(slot0, slot1)
	if not slot0._bulletType then
		return true
	elseif table.contains(slot0._bulletType, slot1:GetType()) then
		return true
	else
		return false
	end
end
