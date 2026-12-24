local slot7, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = ys.Battle.BattleDataProxy
slot1_0 = ys.Battle.BattleEvent
slot2_0 = ys.Battle.BattleFormulas
slot3_0 = ys.Battle.BattleConst
slot4_0 = ys.Battle.BattleConfig
slot5_0 = ys.Battle.BattleDataFunction
slot6_0 = ys.Battle.BattleAttr
slot7 = ys.Battle.BattleVariable

slot0_0.SetupCalculateDamage = function(slot0, slot1)
	slot0._calculateDamage = slot1 or slot2_0.CreateContextCalculateDamage()
end

slot0_0.SetupDamageKamikazeAir = function(slot0, slot1)
	slot0._calculateDamageKamikazeAir = slot1 or slot2_0.CalculateDamageFromAircraftToMainShip
end

slot0_0.SetupDamageKamikazeShip = function(slot0, slot1)
	slot0._calculateDamageKamikazeShip = slot1 or slot2_0.CalculateDamageFromShipToMainShip
end

slot0_0.SetupDamageCrush = function(slot0, slot1)
	slot0._calculateDamageCrush = slot1 or slot2_0.CalculateCrashDamage
end

slot0_0.ClearFormulas = function(slot0)
	slot0._calculateDamage = nil
	slot0._calculateDamageKamikazeAir = nil
	slot0._calculateDamageKamikazeShip = nil
	slot0._calculateDamageCrush = nil
end

slot0_0.HandleBulletHit = function(slot0, slot1, slot2)
	if slot1 and (slot1._disposed or not slot0._bulletList[slot1:GetUniqueID()]) then
		return false
	end

	if not slot2 then
		assert(false, "HandleBulletHit, but no vehicleData")

		return false
	elseif not slot1 then
		assert(false, "HandleBulletHit, but no bulletData")

		return false
	end

	if slot6_0.IsSpirit(slot2) then
		return false
	end

	if slot1:IsCollided(slot2:GetUniqueID()) == true then
		return
	end

	slot1:Hit(slot2:GetUniqueID(), slot2:GetUnitType())
	slot1:BuffTrigger(ys.Battle.BattleConst.BuffEffectType.ON_BULLET_COLLIDE, {
		_bullet = slot1,
		equipIndex = slot1:GetWeapon():GetEquipmentIndex(),
		bulletTag = slot1:GetExtraTag()
	})

	if slot2:GetUnitType() == slot3_0.UnitType.PLAYER_UNIT and slot2:GetIFF() == slot4_0.FRIENDLY_CODE and not slot1:IsSpectreBullet() then
		ys.Battle.BattleCameraUtil.GetInstance():StartShake(pg.shake_template[slot3_0.ShakeType.HIT])
	end

	return true
end

slot0_0.HandleDamage = function(slot0, slot1, slot2, slot3, slot4)
	local slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot24, slot25
	if slot2:GetIFF() == slot4_0.FOE_CODE and slot2:IsShowHPBar() then
		slot0:DispatchEvent(ys.Event.New(slot1_0.HIT_ENEMY, slot2))
	end

	slot6 = slot1:GetWeapon()
	slot7 = slot1:GetWeaponHostAttr()
	slot8 = slot1:GetExtraTag()
	slot9 = slot6:GetTemplateData()
	slot10 = {
		weaponType = slot9.attack_attribute,
		bulletType = slot1:GetType(),
		bulletTag = slot8
	}

	slot2:TriggerBuff(slot3_0.BuffEffectType.ON_BULLET_HIT_BEFORE, slot10)

	if slot6_0.IsInvincible(slot2) then
		return
	end

	slot11, slot12, slot13 = slot0._calculateDamage(slot1, slot2, slot3, slot4)
	slot14 = slot12.isMiss
	slot15 = slot12.isCri
	slot16 = slot12.damageAttr

	slot1:AppendDamageUnit(slot2:GetUniqueID())

	slot17 = slot9.type
	slot18 = slot6:GetEquipmentIndex()
	slot19 = slot1:IsSpectreBullet()

	if slot19 then
		slot11 = 0
	end

	slot20 = {
		target = slot2,
		damage = slot11,
		weaponType = slot17,
		equipIndex = slot18,
		bulletTag = slot8
	}

	slot1:GetWeapon():WeaponStatistics(slot11, slot15, slot14)
	slot0:DamageStatistics(slot7.id, slot2:GetAttrByName("id"), -slot2:UpdateHP(slot11 * -1, {
		isHeal = false,
		isMiss = slot14,
		isCri = slot15,
		attr = slot16,
		font = slot13,
		cldPos = slot1:GetPosition(),
		srcID = slot7.hostUID or slot7.battleUID,
		spectreBullet = slot19
	}))

	if not slot14 and slot1:GetWeaponTempData().type ~= slot3_0.EquipmentType.ANTI_AIR then
		slot1:BuffTrigger(ys.Battle.BattleConst.BuffEffectType.ON_BULLET_HIT, slot20)

		slot24 = slot1:GetHost()

		if slot24 and slot24:IsAlive() and slot24:GetUnitType() ~= ys.Battle.BattleConst.UnitType.AIRFIGHTER_UNIT then
			if table.contains(slot3_0.AircraftUnitType, slot24:GetUnitType()) then
				slot24 = slot24:GetMotherUnit()
			end

			slot25 = slot24:GetIFF()

			for slot29, slot30 in pairs(slot0._unitList) do
				if slot30:GetIFF() == slot25 and slot30 ~= slot24 then
					slot30:TriggerBuff(ys.Battle.BattleConst.BuffEffectType.ON_TEAMMATE_BULLET_HIT, slot20)
				end
			end
		end
	end

	slot24 = slot2:GetUnitType()
	slot25 = true

	if slot24 ~= slot3_0.UnitType.AIRCRAFT_UNIT and slot24 ~= slot3_0.UnitType.AIRFIGHTER_UNIT and slot24 ~= slot3_0.UnitType.FUNNEL_UNIT and slot24 ~= slot3_0.UnitType.UAV_UNIT then
		slot25 = false
	end

	if slot2:IsAlive() then
		if not slot25 then
			for slot29, slot30 in ipairs(slot1:GetAttachBuff()) do
				if slot30.hit_ignore or not slot14 then
					slot0_0.HandleBuffPlacer(slot30, slot1, slot2)
				end
			end
		end

		if not slot14 then
			slot2:TriggerBuff(slot3_0.BuffEffectType.ON_BE_HIT, slot10)
		end
	else
		slot1:BuffTrigger(ys.Battle.BattleConst.BuffEffectType.ON_BULLET_KILL, {
			unit = slot2,
			killer = slot1
		})
		slot0:obituary(slot2, slot25, slot1)
		slot0:KillCountStatistics(slot7.id, slot2:GetAttrByName("id"))
	end

	return slot14, slot15
end

slot0_0.HandleMeteoDamage = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot2_0.GetMeteoDamageRatio(#slot2)

	for slot7, slot8 in ipairs(slot2) do
		slot0:HandleDamage(slot1, slot8, nil, slot3[slot7])
	end
end

slot0_0.HandleDirectDamage = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	local slot8, slot10, slot12, slot13, slot14
	slot8 = nil

	if slot3 then
		slot8 = slot3:GetAttrByName("id")
	end

	slot10 = slot1:GetAttrByName("id")
	slot12 = slot1:IsAlive()

	slot0:DamageStatistics(slot8, slot10, -slot1:UpdateHP(slot2 * -1, {
		isMiss = false,
		isCri = false,
		isHeal = false,
		damageReason = slot4,
		srcID = slot8,
		isReflect = slot5,
		ignoreInvincible = slot6,
		ignoreShield = slot7
	}))

	if not slot12 and slot8 then
		slot0:KillCountStatistics(slot8, slot10)
	end

	if not slot12 then
		slot13 = slot1:GetUnitType()
		slot14 = true

		if slot13 ~= slot3_0.UnitType.AIRCRAFT_UNIT and slot13 ~= slot3_0.UnitType.AIRFIGHTER_UNIT and slot13 ~= slot3_0.UnitType.FUNNEL_UNIT and slot13 ~= slot3_0.UnitType.UAV_UNIT then
			slot14 = false
		end

		slot0:obituary(slot1, slot14, slot3)
	end
end

slot0_0.obituary = function(slot0, slot1, slot2, slot3)
	for slot7, slot8 in pairs(slot0._unitList) do
		if slot8 ~= slot1 then
			if slot8:GetIFF() == slot1:GetIFF() then
				if slot2 then
					slot8:TriggerBuff(slot3_0.BuffEffectType.ON_FRIENDLY_AIRCRAFT_DYING, {
						unit = slot1,
						killer = slot3
					})
				elseif not slot1:GetWorldDeathMark() then
					slot8:TriggerBuff(slot3_0.BuffEffectType.ON_TEAMMATE_SHIP_DYING, {
						unit = slot1,
						killer = slot3
					})
				end
			elseif slot2 then
				slot8:TriggerBuff(slot3_0.BuffEffectType.ON_FOE_AIRCRAFT_DYING, {
					unit = slot1,
					killer = slot3
				})
			else
				slot8:TriggerBuff(slot3_0.BuffEffectType.ON_FOE_DYING, {
					unit = slot1,
					killer = slot3
				})
			end
		end
	end
end

slot0_0.HandleAircraftMissDamage = function(slot0, slot1, slot2)
	local slot5, slot6, slot7
	if slot2 == nil then
		return
	end

	for slot7, slot8 in ipairs(slot2:GetCloakList()) do
		slot8:CloakExpose(slot0._airExpose)
	end

	slot5 = slot2:NearestUnitByType(slot1:GetPosition(), ShipType.CloakShipTypeList)

	if slot5 then
		slot5:CloakExpose(slot0._airExposeEX)
	end

	slot6 = slot2:RandomMainVictim({
		"immuneDirectHit"
	})

	if slot6 then
		slot7 = slot0._calculateDamageKamikazeAir(slot1, slot6)

		slot6:TriggerBuff(slot3_0.BuffEffectType.ON_BE_HIT, {})
		slot0:HandleDirectDamage(slot6, slot7, slot1)
	end
end

slot0_0.HandleShipMissDamage = function(slot0, slot1, slot2)
	local slot5, slot6, slot8, slot9
	if slot2 == nil then
		return
	end

	for slot7, slot8 in ipairs(slot2:GetCloakList()) do
		slot8:CloakExpose(slot0._shipExpose)
	end

	slot5 = slot2:NearestUnitByType(slot1:GetPosition(), ShipType.CloakShipTypeList)

	if slot5 then
		slot5:CloakExpose(slot0._shipExposeEX)
	end

	slot6 = slot2:RandomMainVictim({
		"immuneDirectHit"
	})

	if slot6 then
		if table.contains(ShipType.SubShipType, slot1:GetTemplate().type) then
			slot8 = slot2_0.CalculateDamageFromSubmarinToMainShip(slot1, slot6)

			slot6:TriggerBuff(slot3_0.BuffEffectType.ON_BE_HIT, {})
			slot0:HandleDirectDamage(slot6, slot8, slot1)

			if slot6:IsAlive() and slot2_0.RollSubmarineDualDice(slot1) then
				slot9 = slot2_0.CalculateDamageFromSubmarinToMainShip(slot1, slot6)

				slot6:TriggerBuff(slot3_0.BuffEffectType.ON_BE_HIT, {})
				slot0:HandleDirectDamage(slot6, slot9, slot1)
			end
		else
			slot8 = slot0._calculateDamageKamikazeShip(slot1, slot6)

			slot6:TriggerBuff(slot3_0.BuffEffectType.ON_BE_HIT, {})
			slot0:HandleDirectDamage(slot6, slot8, slot1)
		end
	end
end

slot0_0.HandleCrashDamage = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3, slot4 = slot0._calculateDamageCrush(slot1, slot2)

	slot0:HandleDirectDamage(slot1, slot3, slot2, slot3_0.UnitDeathReason.CRUSH)
	slot0:HandleDirectDamage(slot2, slot4, slot1, slot3_0.UnitDeathReason.CRUSH)
end

slot0_0.HandleBuffPlacer = function(slot0, slot1, slot2)
	local slot4, slot5, slot7
	slot4 = slot5_0.GetBuffTemplate(slot0.buff_id).effect_list
	slot5 = false

	if slot4[1].type == "BattleBuffDOT" then
		if slot2_0.CaclulateDOTPlace(slot0.rant, slot4[1], slot1, slot2) then
			slot5 = true
		end
	elseif slot2_0.IsHappen(slot0.rant or 10000) then
		slot5 = true
	end

	if slot5 then
		slot7 = ys.Battle.BattleBuffUnit.New(slot0.buff_id, slot0.buff_level or slot0.level, slot1)

		slot7:SetGroupLevel(slot0.group_level)
		slot7:SetOrb(slot1, slot0.level)
		slot2:AddBuff(slot7)
	end
end

slot0_0.HandleDOTPlace = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot0.arg_list
	slot4 = slot4_0.DOT_CONFIG[slot3.dotType]
	slot5 = slot1:GetAttrByName(slot4.hit)

	if slot2_0.IsHappen(slot3.ACC + slot1:GetAttrByName(slot4.hit) - slot2:GetAttrByName(slot4.resist)) then
		return true
	end

	return false
end

slot0_0.HandleShipCrashDamageList = function(slot0_1, slot1_1, slot2)
	local slot3, slot9
	slot3 = slot1_1:GetHostileCldList()

	for slot7, slot8_1 in pairs(slot3) do
		if not table.contains(slot2, slot7) then
			slot1_1:RemoveHostileCld(slot7)
		end
	end

	for slot7, slot8_1 in ipairs(slot2) do
		if slot3[slot8_1] == nil then
			slot9 = nil

			slot9 = function()
				slot0_1:HandleCrashDamage(slot0_1._unitList[slot8_1], slot1_1)
			end

			slot1_1:AppendHostileCld(slot8_1, pg.TimeMgr.GetInstance():AddBattleTimer("shipCld", nil, slot4_0.SHIP_CLD_INTERVAL, slot9, true))
			slot9()

			if not slot1_1:IsAlive() then
				break
			end
		end
	end
end

slot0_0.HandleShipCrashDecelerate = function(slot0, slot1, slot2)
	if slot2 == 0 and slot1:IsCrash() then
		slot1:SetCrash(false)
	elseif slot2 > 0 and not slot1:IsCrash() then
		slot1:SetCrash(true)
	end
end

slot0_0.HandleWallHitByBullet = function(slot0, slot1, slot2)
	return slot1:GetCldFunc()(slot2)
end

slot0_0.HandleWallHitByShip = function(slot0, slot1, slot2)
	slot1:GetCldFunc()(slot2)
end

slot0_0.HandleWallDamage = function(slot0, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8, slot9
	if slot2:GetIFF() == slot4_0.FOE_CODE and slot2:IsShowHPBar() then
		slot0:DispatchEvent(ys.Event.New(slot1_0.HIT_ENEMY, slot2))
	end

	slot4 = slot6_0.GetCurrent(slot1, "id")

	if slot6_0.IsInvincible(slot2) then
		return
	end

	slot5, slot6, slot7 = slot0._calculateDamage(slot1, slot2)
	slot8 = slot6.isMiss
	slot9 = slot6.isCri

	slot0:DamageStatistics(slot4, slot2:GetAttrByName("id"), -slot2:UpdateHP(slot5 * -1, {
		isHeal = false,
		isMiss = slot8,
		isCri = slot9,
		attr = slot6.damageAttr,
		font = slot7,
		cldPos = slot1:GetPosition(),
		srcID = slot4
	}))

	if slot2:IsAlive() then
		if not slot8 then
			slot2:TriggerBuff(slot3_0.BuffEffectType.ON_BE_HIT, {})
		end
	else
		slot0:obituary(slot2, false, slot1)
		slot0:KillCountStatistics(slot4, slot2:GetAttrByName("id"))
	end

	return slot8, slot9
end
