local slot11, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot12_0, slot13_0, slot14_0, slot15_0
ys.Battle.BattleFormulas = ys.Battle.BattleFormulas or {}
slot0_0 = ys.Battle.BattleFormulas
slot1_0 = ys.Battle.BattleConst
slot2_0 = pg.gameset
slot3_0 = ys.Battle.BattleAttr
slot4_0 = ys.Battle.BattleConfig
slot5_0 = ys.Battle.BattleConfig.AnitAirRepeaterConfig
slot6_0 = pg.bfConsts
slot7_0 = slot6_0.SECONDs / slot4_0.viewFPS * slot4_0.BulletSpeedConvertConst
slot8_0 = slot6_0.SECONDs / slot4_0.calcFPS * slot4_0.ShipSpeedConvertConst
slot9_0 = slot6_0.SECONDs / slot4_0.viewFPS * slot4_0.AircraftSpeedConvertConst
slot10_0 = slot4_0.AIR_ASSIST_RELOAD_RATIO * slot6_0.PERCENT
slot11 = slot4_0.DAMAGE_ENHANCE_FROM_SHIP_TYPE
slot12_0 = slot4_0.AMMO_DAMAGE_ENHANCE
slot13_0 = slot4_0.AMMO_DAMAGE_REDUCE
slot14_0 = slot4_0.SHIP_TYPE_ACCURACY_ENHANCE

slot0_0.GetFleetTotalHP = function(slot0)
	local slot1, slot3
	slot1 = slot0:GetFlagShip()
	slot3 = slot6_0.NUM0

	for slot7, slot8 in ipairs(slot0:GetUnitList()) do
		slot3 = slot8 == slot1 and slot3 + slot3_0.GetCurrent(slot8, "maxHP") * slot6_0.HP_CONST or slot3 + slot3_0.GetCurrent(slot8, "maxHP")
	end

	return slot3
end

slot0_0.GetFleetVelocity = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0[1]

	if slot1 then
		slot2 = slot3_0.GetCurrent(slot1, "fleetVelocity")

		if slot6_0.NUM0 < slot2 then
			return slot2 * slot6_0.PERCENT
		end
	end

	slot2 = slot6_0.NUM0
	slot3 = #slot0

	for slot7, slot8 in ipairs(slot0) do
		slot2 = slot2 + slot8:GetAttrByName("velocity")
	end

	return slot2 / slot3 * (slot6_0.NUM1 - slot6_0.SPEED_CONST * (slot3 - slot6_0.NUM1))
end

slot0_0.GetFleetReload = function(slot0)
	local slot1
	slot1 = slot6_0.NUM0

	for slot5, slot6 in ipairs(slot0) do
		slot1 = slot1 + slot6:GetReload()
	end

	return slot1
end

slot0_0.GetFleetTorpedoPower = function(slot0)
	local slot1
	slot1 = slot6_0.NUM0

	for slot5, slot6 in ipairs(slot0) do
		slot1 = slot1 + slot6:GetTorpedoPower()
	end

	return slot1
end

slot0_0.AttrFixer = function(slot0, slot1)
	if slot0 == SYSTEM_DUEL then
		slot4, slot5 = ys.Battle.BattleDataFunction.GetPlayerUnitDurabilityExtraAddition(slot0, slot1.level)
		slot1.durability = slot1.durability * slot4 + slot5
	end
end

slot0_0.HealFixer = function(slot0, slot1)
	slot2 = 1

	if slot0 == SYSTEM_DUEL then
		slot2 = ys.Battle.BattleDataFunction.GetPlayerUnitDurabilityExtraAddition(slot0, slot1.level)
	end

	return slot2
end

slot0_0.ConvertShipSpeed = function(slot0)
	return slot0 * slot8_0
end

slot0_0.ConvertAircraftSpeed = function(slot0)
	if slot0 then
		return slot0 * slot9_0
	else
		return nil
	end
end

slot0_0.ConvertBulletSpeed = function(slot0)
	return slot0 * slot7_0
end

slot0_0.ConvertBulletDataSpeed = function(slot0)
	return slot0 / slot7_0
end

slot0_0.CreateContextCalculateDamage = function(slot0_1)
	return function (slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot26, slot28, slot30, slot31, slot41, slot42, slot43, slot44
		slot4 = slot6_0.NUM1
		slot5 = slot6_0.NUM0
		slot6 = slot6_0.NUM10000
		slot7 = slot6_0.DRATE
		slot8 = slot6_0.ACCURACY
		slot9 = slot0:GetWeaponHostAttr()
		slot10 = slot0:GetWeapon()
		slot11 = slot0:GetWeaponTempData()
		slot12 = slot11.type
		slot13 = slot11.attack_attribute
		slot15 = slot0:GetTemplate()
		slot16 = slot15.damage_type
		slot17 = slot15.random_damage_rate
		slot18 = slot1._attr
		slot19 = slot3 or slot4
		slot2 = slot2 or slot5
		slot20 = slot18.armorType
		slot21 = slot9.formulaLevel - slot18.formulaLevel
		slot22 = slot4
		slot23 = false
		slot24 = false
		slot25 = slot4
		slot26 = (slot4 + slot0:GetWeaponAtkAttr() * slot10:GetConvertedAtkAttr()) * slot0:GetCorrectedDMG()

		if slot13 == slot1_0.WeaponDamageAttr.CANNON then
			slot19 = slot4 + slot3_0.GetCurrent(slot1, "injureRatioByCannon") + slot3_0.GetCurrent(slot0, "damageRatioByCannon")
		elseif slot13 == slot1_0.WeaponDamageAttr.TORPEDO then
			slot19 = slot4 + slot3_0.GetCurrent(slot1, "injureRatioByBulletTorpedo") + slot3_0.GetCurrent(slot0, "damageRatioByBulletTorpedo")
		elseif slot13 == slot1_0.WeaponDamageAttr.AIR then
			slot19 = slot19 * math.min(slot7[7] / (slot18.antiAirPower + slot7[7]) + (slot3_0.GetCurrent(slot0, "airResistPierceActive") == 1 and slot3_0.GetCurrent(slot0, "airResistPierce") or 0), 1) * (slot4 + slot3_0.GetCurrent(slot1, "injureRatioByAir") + slot3_0.GetCurrent(slot0, "damageRatioByAir"))
		elseif slot13 == slot1_0.WeaponDamageAttr.ANTI_AIR then
			-- Nothing
		elseif slot13 == slot1_0.WeaponDamageAttr.ANIT_SUB then
			-- Nothing
		end

		slot28 = slot9.luck - slot18.luck
		slot30 = math.max(slot9.attackRating, 0)
		slot23 = slot3_0.GetCurrent(slot1, "perfectDodge") >= 1 and true or not slot0_0.IsHappen(math.max(slot7[5], math.min(slot4, slot8[1] + slot30 / (slot30 + slot18.dodgeRate + slot8[2]) + (slot28 + slot21) * slot6_0.PERCENT1 + slot3_0.GetCurrent(slot0, "accuracyRateExtra") + slot3_0.GetCurrent(slot0, slot14_0[slot1:GetTemplate().type]) - slot3_0.GetCurrent(slot1, "dodgeRateExtra"))) * slot6)

		if not slot23 then
			slot31 = nil
			slot25 = math.random(slot4_0.RANDOM_DAMAGE_MIN, slot4_0.RANDOM_DAMAGE_MAX) + slot26

			if slot0_0.IsHappen((slot3_0.GetCurrent(slot0, "GCT") == 1 and 1 or slot6_0.DFT_CRIT_RATE + slot30 / (slot30 + slot18.dodgeRate + slot7[4]) + (slot28 + slot21) * slot7[3] + slot3_0.GetCurrent(slot0, "cri") + slot3_0.GetTagAttrCri(slot0, slot1)) * slot6) then
				slot24 = true
				slot22 = math.max(1, slot6_0.DFT_CRIT_EFFECT + slot3_0.GetTagAttrCriDmg(slot0, slot1) + slot3_0.GetCurrent(slot0, "criDamage") - slot3_0.GetCurrent(slot1, "criDamageResist"))
			else
				slot24 = false
			end
		else
			return slot5, {
				isMiss = true,
				isDamagePrevent = false,
				isCri = slot24
			}
		end

		slot31 = slot6_0.NUM1
		slot25 = math.max(slot31, math.floor(slot25 * slot19 * (slot31 - slot2) * ((slot10:GetFixAmmo() or slot16[slot20] or slot31) + slot3_0.GetCurrent(slot0, slot4_0.DAMAGE_AMMO_TO_ARMOR_RATE_ENHANCE[slot20])) * (slot31 + slot3_0.GetCurrent(slot0, slot4_0.DAMAGE_TO_ARMOR_RATE_ENHANCE[slot20])) * slot22 * (slot31 + slot3_0.GetCurrent(slot0, "damageRatioBullet")) * slot3_0.GetTagAttr(slot0, slot1, slot0_1) * (slot31 + slot3_0.GetCurrent(slot1, "injureRatio")) * (slot31 + slot3_0.GetCurrent(slot0, slot12_0[slot15.ammo_type]) - slot3_0.GetCurrent(slot1, slot13_0[slot15.ammo_type])) * (slot31 + slot3_0.GetCurrent(slot1, slot3_0.GetCurrent(slot0, "comboTag"))) * (slot31 + math.min(slot7[1], math.max(-slot7[1], slot21)) * slot7[2])))

		if slot1:GetCurrentOxyState() == slot1_0.OXY_STATE.DIVE then
			slot25 = math.floor(slot25 * slot15.antisub_enhancement)
		end

		slot41 = {
			isMiss = slot23,
			isCri = slot24,
			damageAttr = slot13
		}
		slot42 = slot0:GetDamageEnhance()

		if slot42 ~= 1 then
			slot25 = math.floor(slot25 * slot42)
		end

		slot25 = slot25 * slot18.repressReduce

		if slot17 ~= 0 then
			slot25 = slot25 * (Mathf.RandomFloat(slot17) + 1)
		end

		slot43 = slot3_0.GetCurrent(slot0, "damageEnhanceProjectile")
		slot25 = math.max(0, slot25 + slot43)

		if slot0_1 then
			slot25 = slot25 * (slot6_0.NUM1 + slot3_0.GetCurrent(slot0, "worldBuffResistance"))
		end

		slot25 = math.floor(slot25)
		slot44 = slot15.DMG_font[slot20]

		if slot43 < 0 then
			slot44 = slot4_0.BULLET_DECREASE_DMG_FONT
		end

		return slot25, slot41, slot44
	end
end

slot0_0.CalculateIgniteDamage = function(slot0, slot1, slot2)
	return slot0:GetWeapon():GetCorrectedDMG() * (1 + slot0._attr[slot1] * slot6_0.PERCENT) * slot2
end

slot0_0.WeaponDamagePreCorrection = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetTemplateData()

	return (slot1 or slot2.damage) * slot0:GetPotential() * slot2.corrected * slot6_0.PERCENT
end

slot0_0.WeaponAtkAttrPreRatio = function(slot0)
	return slot0:GetTemplateData().attack_attribute_ratio * slot6_0.PERCENT2
end

slot0_0.GetMeteoDamageRatio = function(slot0)
	local slot1, slot2, slot3, slot4, slot9
	slot1 = {}
	slot2 = slot6_0.METEO_RATE
	slot3 = slot2[1]

	if slot2[2] <= slot0 then
		for slot7 = 1, slot0 + 1 do
			slot1[slot7] = slot3
		end

		return slot1
	else
		slot4 = 1 - slot3 * slot0

		for slot8 = 1, slot0 do
			slot9 = math.random() * slot4 * (slot2[3] + slot2[4] * (slot8 - 1) / slot0)
			slot1[slot8] = slot9 + slot3
			slot4 = math.max(0, slot4 - slot9)
		end

		slot1[slot0 + 1] = slot4

		return slot1
	end
end

slot0_0.CalculateFleetAntiAirTotalDamage = function(slot0)
	local slot2, slot8
	slot2 = 0

	for slot6, slot7 in pairs(slot0:GetCrewUnitList()) do
		slot8 = slot3_0.GetCurrent(slot6, "antiAirPower")

		for slot12, slot13 in ipairs(slot7) do
			slot2 = slot2 + math.max(1, (slot8 * slot13:GetConvertedAtkAttr() + 1) * slot13:GetCorrectedDMG())
		end
	end

	return slot2
end

slot0_0.CalculateRepaterAnitiAirTotalDamage = function(slot0)
	return math.max(1, (slot3_0.GetCurrent(slot0:GetHost(), "antiAirPower") * slot0:GetConvertedAtkAttr() + 1) * slot0:GetCorrectedDMG())
end

slot0_0.RollRepeaterHitDice = function(slot0, slot1)
	local slot2, slot4, slot8
	slot2 = slot0:GetHost()
	slot4 = math.max(slot3_0.GetCurrent(slot2, "attackRating"), 0)
	slot8 = slot3_0.GetCurrent(slot1, "airPower") / slot5_0.const_A + slot5_0.const_B

	return slot0_0.IsHappen(math.min(slot3_0.GetCurrent(slot1, "dodgeLimit"), slot8 / (slot3_0.GetCurrent(slot2, "antiAirPower") * slot3_0.GetCurrent(slot1, "dodge") + slot8 + slot5_0.const_C)) * slot6_0.NUM10000)
end

slot0_0.AntiAirPowerWeight = function(slot0)
	return slot0 * slot0
end

slot0_0.CalculateDamageFromAircraftToMainShip = function(slot0, slot1)
	local slot6, slot10
	slot6 = slot3_0.GetCurrent(slot0, "formulaLevel")
	slot10 = slot6_0.PLANE_LEAK_RATE

	return math.floor(math.max(slot10[1], math.floor((slot3_0.GetCurrent(slot0, "crashDMG") * (slot10[2] + slot3_0.GetCurrent(slot0, "airPower") * slot10[3]) + slot6 * slot10[4]) * (slot0:GetHPRate() * slot10[5] + slot10[6]) * (slot10[7] + (slot6 - slot3_0.GetCurrent(slot1, "formulaLevel")) * slot10[8]) * slot10[9] / (slot3_0.GetCurrent(slot1, "antiAirPower") + slot10[10]) * (slot10[11] + slot3_0.GetCurrent(slot1, "injureRatio")) * (slot10[12] + slot3_0.GetCurrent(slot1, "injureRatioByAir")))) * slot3_0.GetCurrent(slot1, "repressReduce") * slot3_0.GetCurrent(slot1, "injureRatioKamikazeAir"))
end

slot0_0.CalculateDamageFromShipToMainShip = function(slot0, slot1)
	local slot5, slot8
	slot5 = slot3_0.GetCurrent(slot0, "formulaLevel")
	slot8 = slot6_0.LEAK_RATE

	return math.floor(math.max(slot8[1], math.floor(((slot3_0.GetCurrent(slot0, "cannonPower") + slot3_0.GetCurrent(slot0, "torpedoPower")) * slot8[2] + slot5 * slot8[7]) * (slot8[5] + slot3_0.GetCurrent(slot1, "injureRatio")) * (slot0:GetHPRate() * slot8[3] + slot8[4]) * (slot8[5] + (slot5 - slot3_0.GetCurrent(slot1, "formulaLevel")) * slot8[6]))) * slot3_0.GetCurrent(slot1, "repressReduce") * slot3_0.GetCurrent(slot1, "injureRatioKamikazeShip"))
end

slot0_0.CalculateDamageFromSubmarinToMainShip = function(slot0, slot1)
	local slot4, slot7
	slot4 = slot3_0.GetCurrent(slot0, "formulaLevel")
	slot7 = slot6_0.SUBMARINE_KAMIKAZE

	return math.max(slot7[1], math.floor((slot3_0.GetCurrent(slot0, "torpedoPower") * slot7[2] + slot4 * slot7[3]) * (slot7[4] + slot3_0.GetCurrent(slot1, "injureRatio")) * (slot0:GetHPRate() * slot7[5] + slot7[6]) * (slot7[7] + (slot4 - slot3_0.GetCurrent(slot1, "formulaLevel")) * slot7[8])))
end

slot0_0.RollSubmarineDualDice = function(slot0)
	local slot1
	slot1 = slot3_0.GetCurrent(slot0, "dodgeRate")

	return slot0_0.IsHappen(slot1 / (slot1 + slot4_0.MONSTER_SUB_KAMIKAZE_DUAL_K) * slot4_0.MONSTER_SUB_KAMIKAZE_DUAL_P * slot6_0.NUM10000)
end

slot0_0.CalculateCrashDamage = function(slot0, slot1)
	local slot2, slot3, slot10
	slot2 = slot3_0.GetCurrent(slot0, "maxHP")
	slot3 = slot3_0.GetCurrent(slot1, "maxHP")
	slot10 = math.sqrt(slot2 * slot3) * slot6_0.CRASH_RATE[2]

	return math.floor(math.floor(math.min(slot2 * slot6_0.CRASH_RATE[1], slot10) * (1 + slot3_0.GetCurrent(slot1, "hammerDamageRatio")) * (1 - math.min(slot3_0.GetCurrent(slot0, "hammerDamagePrevent"), slot4_0.HammerCFG.PreventUpperBound))) * slot3_0.GetCurrent(slot0, "repressReduce")), math.floor(math.floor(math.min(slot3 * slot6_0.CRASH_RATE[1], slot10) * (1 + slot3_0.GetCurrent(slot0, "hammerDamageRatio")) * (1 - math.min(slot3_0.GetCurrent(slot1, "hammerDamagePrevent"), slot4_0.HammerCFG.PreventUpperBound))) * slot3_0.GetCurrent(slot1, "repressReduce"))
end

slot0_0.CalculateFleetDamage = function(slot0)
	return slot0 * slot6_0.SCORE_RATE[1]
end

slot0_0.CalculateFleetOverDamage = function(slot0, slot1)
	if slot1 == slot0:GetFlagShip() then
		return slot3_0.GetCurrent(slot1, "maxHP") * slot6_0.SCORE_RATE[2]
	else
		return slot3_0.GetCurrent(slot1, "maxHP") * slot6_0.SCORE_RATE[3]
	end
end

slot0_0.CalculateReloadTime = function(slot0, slot1)
	return slot0 / slot4_0.K1 / math.sqrt((slot1 + slot4_0.K2) * slot4_0.K3)
end

slot0_0.CaclulateReloaded = function(slot0, slot1)
	return math.sqrt((slot1 + slot4_0.K2) * slot4_0.K3) * slot0 * slot4_0.K1
end

slot0_0.CaclulateReloadAttr = function(slot0, slot1)
	local slot2
	slot2 = slot0 / slot4_0.K1 / slot1

	return math.max(slot2 * slot2 / slot4_0.K3 - slot4_0.K2, 0)
end

slot0_0.CaclulateAirAssistReloadMax = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0) do
		slot1 = slot1 + slot6:GetTemplateData().reload_max
	end

	return slot1 / #slot0 * slot10_0
end

slot0_0.CaclulateDOTPlace = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot1.arg_list

	if slot4.tagOnly and not slot3:ContainsLabelTag(slot4.tagOnly) then
		return false
	end

	slot5 = slot4_0.DOT_CONFIG[slot4.dotType]

	return slot0_0.IsHappen(slot0 * (slot6_0.NUM1 + (slot2 and slot2:GetAttrByName(slot5.hit) or slot6_0.NUM0)) * (slot6_0.NUM1 - (slot3 and slot3:GetAttrByName(slot5.resist) or slot6_0.NUM0)))
end

slot0_0.CaclulateDOTDuration = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot4_0.DOT_CONFIG[slot0.arg_list.dotType]

	return (slot1 and slot1:GetAttrByName(slot4.prolong) or slot6_0.NUM0) - (slot2 and slot2:GetAttrByName(slot4.shorten) or slot6_0.NUM0)
end

slot0_0.CaclulateDOTDamageEnhanceRate = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot4_0.DOT_CONFIG[slot0.arg_list.dotType]

	return ((slot1 and slot1:GetAttrByName(slot4.enhance) or slot6_0.NUM0) - (slot2 and slot2:GetAttrByName(slot4.reduce) or slot6_0.NUM0)) * slot6_0.PERCENT2
end

slot0_0.CaclulateMetaDotaDamage = function(slot0, slot1)
	local slot2
	slot2 = ys.Battle.BattleDataFunction.GetMetaBossTemplate(slot0)

	if type(slot2.state) == "string" then
		return 0
	end

	slot3 = slot2.state
	slot4 = os.time({
		year = slot3[1][1][1],
		month = slot3[1][1][2],
		day = slot3[1][1][3],
		hour = slot3[1][2][1],
		minute = slot3[1][2][2],
		second = slot3[1][2][3]
	})
	slot9 = pg.gameset.world_metaboss_supportattack.description
	slot10 = slot9[1]
	slot11 = math.floor(os.difftime(os.time({
		year = slot3[2][1][1],
		month = slot3[2][1][2],
		day = slot3[2][1][3],
		hour = slot3[2][2][1],
		minute = slot3[2][2][2],
		second = slot3[2][2][3]
	}), slot4) / 86400) - slot9[2]
	slot13 = slot9[4]
	slot17 = math.floor(ys.Battle.BattleDataFunction.GetMetaBossLevelTemplate(slot0, slot1).hp * slot9[3] / slot9[5] / (1 + 0.5 * slot13) / (slot11 - slot10) * math.min(math.floor(os.difftime(pg.TimeMgr.GetInstance():GetServerTime(), slot4) / 86400) - slot10 + 1, slot11 - slot10))

	return slot17 + math.random(math.floor(slot13 * slot17))
end

slot0_0.CalculateMaxAimBiasRange = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot4_0.AIM_BIAS_FLEET_RANGE_MOD
	slot2 = nil

	if #slot0 == 1 then
		slot3 = slot0[1]
		slot2 = slot3_0.GetCurrent(slot0[1], "dodgeRate") * slot1
	else
		slot3 = {}

		for slot7, slot8 in ipairs(slot0) do
			table.insert(slot3, slot3_0.GetCurrent(slot8, "dodgeRate"))
		end

		table.sort(slot3, function (slot0, slot1)
			return slot1 < slot0
		end)

		slot2 = (slot3[1] + slot3[2] * 0.6 + (slot3[3] or 0) * 0.3) / #slot3 * slot1
	end

	return math.min(slot2, slot4_0.AIM_BIAS_MAX_RANGE_SCOUT)
end

slot0_0.CalculateMaxAimBiasRangeSub = function(slot0)
	return math.min(slot3_0.GetCurrent(slot0[1], "dodgeRate") * slot4_0.AIM_BIAS_SUB_RANGE_MOD, slot4_0.AIM_BIAS_MAX_RANGE_SUB)
end

slot0_0.CalculateMaxAimBiasRangeMonster = function(slot0)
	return math.min(slot3_0.GetCurrent(slot0[1], "dodgeRate") * slot4_0.AIM_BIAS_MONSTER_RANGE_MOD, slot4_0.AIM_BIAS_MAX_RANGE_MONSTER)
end

slot0_0.CalculateBiasDecay = function(slot0)
	return math.min(slot0 * slot4_0.AIM_BIAS_DECAY_MOD_MONSTER, slot4_0.AIM_BIAS_DECAY_SPEED_MAX_SCOUT)
end

slot0_0.CalculateBiasDecayMonster = function(slot0)
	return math.min(slot0 * slot4_0.AIM_BIAS_DECAY_MOD, slot4_0.AIM_BIAS_DECAY_SPEED_MAX_MONSTER)
end

slot0_0.CalculateBiasDecayMonsterInSmoke = function(slot0)
	return math.min(slot0 * slot4_0.AIM_BIAS_DECAY_MOD * slot4_0.AIM_BIAS_DECAY_SMOKE, slot4_0.AIM_BIAS_DECAY_SPEED_MAX_MONSTER)
end

slot0_0.CalculateBiasDecayDiving = function(slot0)
	return math.min(math.max(0, slot0 - slot4_0.AIM_BIAS_DECAY_SUB_CONST) * slot4_0.AIM_BIAS_DECAY_MOD, slot4_0.AIM_BIAS_DECAY_SPEED_MAX_SUB)
end

slot0_0.WorldEnemyAttrEnhance = function(slot0, slot1)
	return 1 + slot0 / (1 + slot4_0.WORLD_ENEMY_ENHANCEMENT_CONST_C^(slot4_0.WORLD_ENEMY_ENHANCEMENT_CONST_B - slot1))
end

slot15_0 = setmetatable({}, {
	__index = function (slot0, slot1)
		return 0
	end
})

slot0_0.WorldMapRewardAttrEnhance = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot7
	slot0 = slot0 or slot15_0
	slot1 = slot1 or slot15_0
	slot2, slot3, slot4 = nil
	slot5 = {
		{
			slot2_0.attr_world_value_X1.key_value / 10000,
			slot2_0.attr_world_value_X2.key_value / 10000
		},
		{
			slot2_0.attr_world_value_Y1.key_value / 10000,
			slot2_0.attr_world_value_Y2.key_value / 10000
		},
		{
			slot2_0.attr_world_value_Z1.key_value / 10000,
			slot2_0.attr_world_value_Z2.key_value / 10000
		}
	}
	slot7 = nil

	return 1 - math.clamp((slot0[1] ~= 0 or slot5[1][2]) and slot1[1] / slot0[1], slot5[1][1], slot5[1][2]), 1 - math.clamp((slot0[2] ~= 0 or slot5[2][2]) and slot1[2] / slot0[2], slot5[2][1], slot5[2][2]), math.max(1 - math.clamp((slot0[3] ~= 0 or slot5[3][2]) and slot1[3] / slot0[3], slot5[3][1], slot5[3][2]), -(slot2_0.attr_world_damage_fix.key_value / 10000))
end

slot0_0.WorldMapRewardHealingRate = function(slot0, slot1)
	local slot2, slot3
	slot2 = {
		slot2_0.attr_world_value_H1.key_value / 10000,
		slot2_0.attr_world_value_H2.key_value / 10000
	}
	slot0 = slot0 or slot15_0
	slot3 = nil

	return math.clamp((slot0[3] ~= 0 or slot2[2]) and (slot1 or slot15_0)[3] / slot0[3], slot2[1], slot2[2])
end

slot0_0.CalcDamageLock = function()
	return 0, {
		false,
		true,
		false
	}
end

slot0_0.CalcDamageLockA2M = function()
	return 0
end

slot0_0.CalcDamageLockS2M = function()
	return 0
end

slot0_0.CalcDamageLockCrush = function()
	return 0, 0
end

slot0_0.UnilateralCrush = function()
	return 0, 100000
end

slot0_0.ChapterRepressReduce = function(slot0)
	return 1 - slot0 * 0.01
end

slot0_0.IsHappen = function(slot0)
	if slot0 <= 0 then
		return false
	elseif slot0 >= 10000 then
		return true
	else
		return math.random(10000) <= slot0
	end
end

slot0_0.WeightRandom = function(slot0)
	local slot1, slot2
	slot1, slot2 = slot0_0.GenerateWeightList(slot0)

	return slot0_0.WeightListRandom(slot1, slot2)
end

slot0_0.WeightListRandom = function(slot0, slot1)
	local slot2
	slot2 = math.random(0, slot1)

	for slot6, slot7 in pairs(slot0) do
		slot9 = slot6.max

		if slot6.min <= slot2 and slot2 <= slot9 then
			return slot7
		end
	end
end

slot0_0.GenerateWeightList = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = -1

	for slot6, slot7 in ipairs(slot0) do
		slot11 = nil
		slot1[{
			min = slot2 + 1,
			max = slot2 + slot7.weight
		}] = slot7.rst
	end

	return slot1, slot2
end

slot0_0.IsListHappen = function(slot0)
	for slot4, slot5 in ipairs(slot0) do
		if slot0_0.IsHappen(slot5[1]) then
			return true, slot5[2]
		end
	end

	return false, nil
end

slot0_0.BulletYAngle = function(slot0, slot1)
	return math.rad2Deg * math.atan2(slot1.z - slot0.z, slot1.x - slot0.x)
end

slot0_0.RandomPosNull = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot1 = slot1 or 10
	slot2 = slot0.distance or 10
	slot2 = slot2 * slot2
	slot3 = ys.Battle.BattleTargetChoise.TargetAll()
	slot4, slot5 = nil

	for slot9 = 1, slot1 do
		slot5 = true
		slot4 = slot0_0.RandomPos(slot0)

		for slot13, slot14 in pairs(slot3) do
			if Vector3.SqrDistance(slot4, slot14:GetPosition()) < slot2 then
				slot5 = false

				break
			end
		end

		if slot5 then
			return slot4
		end
	end

	return nil
end

slot0_0.RandomPos = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0[1]
	slot1 = slot1 or 0
	slot2 = slot0[2]
	slot2 = slot2 or 0
	slot3 = slot0[3]
	slot3 = slot3 or 0

	if slot0.rangeX or slot0.rangeY or slot0.rangeZ then
		return Vector3(slot1 + slot0_0.RandomDelta(slot0.rangeX), slot2 + slot0_0.RandomDelta(slot0.rangeY), slot3 + slot0_0.RandomDelta(slot0.rangeZ))
	else
		return Vector3(slot1 + slot0_0.RandomPosXYZ(slot0, "X1", "X2"), slot2 + slot0_0.RandomPosXYZ(slot0, "Y1", "Y2"), slot3 + slot0_0.RandomPosXYZ(slot0, "Z1", "Z2"))
	end
end

slot0_0.RandomPosXYZ = function(slot0, slot1, slot2)
	slot1 = slot0[slot1]
	slot2 = slot0[slot2]

	if slot1 and slot2 then
		return math.random(slot1, slot2)
	else
		return 0
	end
end

slot0_0.RandomPosCenterRange = function(slot0)
	return Vector3(slot0_0.RandomDelta(slot0.rangeX), slot0_0.RandomDelta(slot0.rangeY), slot0_0.RandomDelta(slot0.rangeZ))
end

slot0_0.RandomDelta = function(slot0)
	if slot0 and slot0 > 0 then
		return math.random(slot0 + slot0) - slot0
	else
		return 0
	end
end

slot0_0.simpleCompare = function(slot0, slot1)
	slot2, slot3 = string.find(slot0, "%p+")

	return getCompareFuncByPunctuation(string.sub(slot0, slot2, slot3))(slot1, tonumber(string.sub(slot0, slot3 + 1, #slot0)))
end

slot0_0.parseCompareUnitAttr = function(slot0, slot1, slot2)
	local slot6, slot7
	slot3, slot4 = string.find(slot0, "%p+")
	slot6 = string.sub(slot0, 1, slot3 - 1)
	slot7 = string.sub(slot0, slot4 + 1, #slot0)

	return getCompareFuncByPunctuation(string.sub(slot0, slot3, slot4))(tonumber(slot6) or slot1:GetAttrByName(slot6), tonumber(slot7) or slot2:GetAttrByName(slot7))
end

slot0_0.parseCompareUnitTemplate = function(slot0, slot1, slot2)
	local slot6, slot7
	slot3, slot4 = string.find(slot0, "%p+")
	slot6 = string.sub(slot0, 1, slot3 - 1)
	slot7 = string.sub(slot0, slot4 + 1, #slot0)

	return getCompareFuncByPunctuation(string.sub(slot0, slot3, slot4))(tonumber(slot6) or slot1:GetTemplateValue(slot6), tonumber(slot7) or slot2:GetTemplateValue(slot7))
end

slot0_0.parseCompareBuffAttachData = function(slot0, slot1)
	slot2, slot3 = string.find(slot0, "%p+")
	slot4 = string.sub(slot0, slot2, slot3)

	if slot1.__name ~= string.sub(slot0, 1, slot2 - 1) then
		return true
	end

	return getCompareFuncByPunctuation(slot4)(slot1:GetEffectAttachData(), tonumber(string.sub(slot0, slot3 + 1, #slot0)))
end

slot0_0.parseCompare = function(slot0, slot1)
	local slot5, slot6
	slot2, slot3 = string.find(slot0, "%p+")
	slot5 = string.sub(slot0, 1, slot2 - 1)
	slot6 = string.sub(slot0, slot3 + 1, #slot0)

	return getCompareFuncByPunctuation(string.sub(slot0, slot2, slot3))(tonumber(slot5) or slot1:GetCurrent(slot5), tonumber(slot6) or slot1:GetCurrent(slot6))
end

slot0_0.parseFormula = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot13
	slot2 = {}
	slot3 = {}

	for slot7 in string.gmatch(slot0, "%w+%.?%w*") do
		table.insert(slot2, slot7)
	end

	for slot7 in string.gmatch(slot0, "[^%w%.]") do
		table.insert(slot3, slot7)
	end

	slot4 = {}
	slot5 = {}
	slot6 = 1
	slot7 = slot2[1]
	slot7 = tonumber(slot7) or slot1:GetCurrent(slot7)

	for slot11, slot12 in ipairs(slot3) do
		slot6 = slot6 + 1
		slot13 = tonumber(slot2[slot6])
		slot13 = slot13 or slot1:GetCurrent(slot2[slot6])

		if slot12 == "+" or slot12 == "-" then
			table.insert(slot5, slot7)

			slot7 = slot13

			table.insert(slot4, slot12)
		elseif slot12 == "*" or slot12 == "/" then
			slot7 = getArithmeticFuncByOperator(slot12)(slot7, slot13)
		end
	end

	table.insert(slot5, slot7)

	slot6 = 1
	slot8 = slot5[slot6]

	while slot6 < #slot5 do
		slot8 = getArithmeticFuncByOperator(slot4[slot6])(slot8, slot5[slot6 + 1])
	end

	return slot8
end
