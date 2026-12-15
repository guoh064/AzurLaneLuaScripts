local slot12, slot16, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot13_0, slot14_0, slot15_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0, slot34_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2_0 = slot0_0.Battle.BattleConfig
slot3_0 = slot0_0.Battle.BattleAttr
slot4_0 = pg.ship_data_statistics
slot5_0 = pg.ship_data_template
slot6_0 = pg.ship_skin_template
slot7_0 = pg.enemy_data_statistics
slot8_0 = pg.weapon_property
slot9_0 = pg.formation_template
slot10_0 = pg.auto_pilot_template
slot11_0 = pg.aircraft_template
slot12 = pg.ship_skin_words
slot13_0 = pg.equip_data_statistics
slot14_0 = pg.equip_data_template
slot15_0 = pg.spweapon_data_statistics
slot16 = pg.enemy_data_skill
slot17_0 = pg.ship_data_personality
slot18_0 = pg.enemy_data_by_type
slot19_0 = pg.ship_data_by_type
slot20_0 = pg.ship_level
slot21_0 = pg.skill_data_template
slot22_0 = pg.ship_data_trans
slot23_0 = pg.battle_environment_behaviour_template
slot24_0 = pg.equip_skin_template
slot25_0 = pg.activity_template
slot26_0 = pg.activity_event_worldboss
slot27_0 = pg.world_joint_boss_template
slot28_0 = pg.world_boss_level
slot29_0 = pg.guild_boss_event
slot30_0 = pg.ship_strengthen_meta
slot31_0 = pg.map_data
slot32_0 = pg.strategy_data_template
slot0_0.Battle.BattleDataFunction = slot0_0.Battle.BattleDataFunction or {}
slot33_0 = slot0_0.Battle.BattleDataFunction

slot33_0.CreateBattleUnitData = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12)
	local slot13, slot14, slot15, slot21
	slot13, slot14 = nil

	if slot1 == slot1_0.UnitType.PLAYER_UNIT then
		slot13 = slot0_0.Battle.BattlePlayerUnit.New(slot0, slot2)

		slot13:SetSkinId(slot4)
		slot13:SetWeaponInfo(slot9, slot10)

		slot14 = Ship.WEAPON_COUNT
	elseif slot1 == slot1_0.UnitType.SUB_UNIT then
		slot13 = slot0_0.Battle.BattleSubUnit.New(slot0, slot2)

		slot13:SetSkinId(slot4)
		slot13:SetWeaponInfo(slot9, slot10)

		slot14 = Ship.WEAPON_COUNT
	elseif slot1 == slot1_0.UnitType.ENEMY_UNIT then
		slot13 = slot0_0.Battle.BattleEnemyUnit.New(slot0, slot2)

		slot13:SetOverrideLevel(slot11)
	elseif slot1 == slot1_0.UnitType.MINION_UNIT then
		slot13 = slot0_0.Battle.BattleMinionUnit.New(slot0, slot2)
	elseif slot1 == slot1_0.UnitType.BOSS_UNIT then
		slot13 = slot0_0.Battle.BattleBossUnit.New(slot0, slot2)

		slot13:SetOverrideLevel(slot11)
	elseif slot1 == slot1_0.UnitType.CONST_UNIT then
		slot13 = slot0_0.Battle.BattleConstPlayerUnit.New(slot0, slot2)

		slot13:SetSkinId(slot4)
		slot13:SetWeaponInfo(slot9, slot10)

		slot14 = Ship.WEAPON_COUNT
	elseif slot1 == slot1_0.UnitType.CARDPUZZLE_PLAYER_UNIT then
		slot13 = slot0_0.Battle.BattleCardPuzzlePlayerUnit.New(slot0, slot2)

		slot13:SetSkinId(slot4)
		slot13:SetWeaponInfo(slot9, slot10)
	elseif slot1 == slot1_0.UnitType.SUPPORT_UNIT then
		slot13 = slot0_0.Battle.BattleSupportUnit.New(slot0, slot2)

		slot13:SetSkinId(slot4)
		slot13:SetWeaponInfo(slot9, slot10)
	end

	slot13:SetTemplate(slot3, slot6, slot7)

	if slot1 == slot1_0.UnitType.MINION_UNIT then
		slot13:SetMaster(slot12)
		slot13:InheritMasterAttr()
	end

	slot15 = {}

	if slot1 == slot1_0.UnitType.ENEMY_UNIT or slot1 == slot1_0.UnitType.MINION_UNIT or slot1 == slot1_0.UnitType.BOSS_UNIT then
		for slot19, slot20 in ipairs(slot5) do
			slot15[#slot15 + 1] = {
				equipment = {
					weapon_id = {
						slot20.id
					}
				}
			}
		end
	else
		for slot19, slot20 in ipairs(slot5) do
			if not slot20.id then
				slot15[#slot15 + 1] = {
					equipment = false,
					torpedoAmmo = 0,
					skin = slot20.skin
				}
			else
				slot21 = slot20.equipmentInfo and slot20.equipmentInfo:getConfig("torpedo_ammo")
				slot21 = slot21 or 0

				if not slot14 or slot19 <= slot14 or #slot33_0.GetWeaponDataFromID(slot20.id).weapon_id then
					slot15[#slot15 + 1] = {
						equipment = slot33_0.GetWeaponDataFromID(slot20.id),
						skin = slot20.skin,
						torpedoAmmo = slot21
					}
				else
					slot15[#slot15 + 1] = {
						equipment = false,
						skin = slot20.skin,
						torpedoAmmo = slot21
					}
				end
			end
		end
	end

	slot13:SetProficiencyList(slot8)
	slot13:SetEquipment(slot15)

	return slot13
end

slot33_0.InitUnitSkill = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.skills or {}

	for slot7, slot8 in pairs(slot3) do
		slot1:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot8.id, slot8.level, slot1))
	end
end

slot33_0.GetEquipSkill = function(slot0, slot1)
	local slot2, slot3, slot9, slot10, slot11
	slot2 = Ship.WEAPON_COUNT
	slot3 = {}

	for slot7, slot8 in ipairs(slot0) do
		slot9 = slot8.id

		if slot9 then
			slot10 = nil
			slot11 = slot33_0.GetWeaponDataFromID(slot9)

			if slot11 then
				for slot15, slot16 in ipairs(slot11.skill_id) do
					table.insert(slot3, {
						buffID = slot1 and slot33_0.SkillTranform(slot1, slot16[1]) or slot16[1],
						buffLV = slot16[2] or 1
					})
				end

				for slot15, slot16 in ipairs(slot11.hidden_skill_id) do
					table.insert(slot3, {
						buffID = slot1 and slot33_0.SkillTranform(slot1, slot16[1]) or slot16[1],
						buffLV = slot16[2] or 1
					})
				end
			end
		end
	end

	return slot3
end

slot33_0.AttachWeather = function(slot0, slot1)
	local slot2, slot3, slot4
	if table.contains(slot1, slot1_0.WEATHER.NIGHT) then
		slot2 = slot0:GetTemplate().type

		if slot0:GetFleetVO() then
			slot3 = slot0:GetFleetVO()

			if table.contains(ShipType.VanguardShipType, slot2) then
				slot4 = slot3:GetFleetBias()

				slot4:ConfigMinRange(slot2_0.AIM_BIAS_MIN_RANGE_SCOUT[slot4:GetCrewCount() + 1])
				slot4:AppendCrew(slot0)
			elseif table.contains(ShipType.MainShipType, slot2) then
				slot3:AttachCloak(slot0)
			elseif table.contains(ShipType.SubShipType, slot2) then
				slot4 = slot0_0.Battle.BattleUnitAimBiasComponent.New()

				slot4:ConfigRangeFormula(slot0_0.Battle.BattleFormulas.CalculateMaxAimBiasRangeSub, slot0_0.Battle.BattleFormulas.CalculateBiasDecay)
				slot4:ConfigMinRange(slot2_0.AIM_BIAS_MIN_RANGE_SUB)
				slot4:AppendCrew(slot0)
				slot4:Active(slot4.STATE_ACTIVITING)
			end
		elseif slot0:GetUnitType() == slot1_0.UnitType.ENEMY_UNIT or slot0:GetUnitType() == slot1_0.UnitType.MINION_UNIT or slot0:GetUnitType() == slot1_0.UnitType.BOSS_UNIT then
			slot3 = slot0_0.Battle.BattleUnitAimBiasComponent.New()

			slot3:ConfigRangeFormula(slot0_0.Battle.BattleFormulas.CalculateMaxAimBiasRangeMonster, slot0_0.Battle.BattleFormulas.CalculateBiasDecayMonster)

			if table.contains(ShipType.SubShipType, slot2) then
				slot3:ConfigMinRange(slot2_0.AIM_BIAS_MIN_RANGE_SUB)
			else
				slot3:ConfigMinRange(slot2_0.AIM_BIAS_MIN_RANGE_MONSTER)
			end

			slot3:AppendCrew(slot0)
			slot3:SetHostile()
			slot3:Active(slot3.STATE_SUMMON_SICKNESS)
		end
	end
end

slot33_0.AttachSmoke = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:GetUnitType()

	if slot1 == slot1_0.UnitType.ENEMY_UNIT or slot1 == slot1_0.UnitType.BOSS_UNIT then
		if slot0:GetAimBias() then
			slot2 = slot0:GetAimBias()
			slot3 = slot2:GetCurrentState()

			if slot3 == slot2.STATE_SKILL_EXPOSE then
				slot2:SomkeExitResume()
			elseif slot3 == slot2.STATE_ACTIVITING or slot3 == slot2.STATE_TOTAL_EXPOSE then
				slot2:SmokeRecover()
			end
		else
			slot2 = slot0_0.Battle.BattleUnitAimBiasComponent.New()

			slot2:ConfigRangeFormula(slot0_0.Battle.BattleFormulas.CalculateMaxAimBiasRangeMonster, slot0_0.Battle.BattleFormulas.CalculateBiasDecayMonsterInSmoke)

			if table.contains(ShipType.SubShipType, shipType) then
				slot2:ConfigMinRange(slot2_0.AIM_BIAS_MIN_RANGE_SUB)
			else
				slot2:ConfigMinRange(slot2_0.AIM_BIAS_MIN_RANGE_MONSTER)
			end

			slot2:AppendCrew(slot0)
			slot2:SetHostile()
			slot2:Active(slot2.STATE_ACTIVITING)
		end
	end
end

slot33_0.InitEquipSkill = function(slot0, slot1, slot2)
	for slot7, slot8 in ipairs(slot33_0.GetEquipSkill(slot0, slot2)) do
		slot1:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot8.buffID, slot8.buffLV, slot1))
	end
end

slot33_0.InitCommanderSkill = function(slot0, slot1, slot2)
	local slot3, slot9, slot10, slot11
	slot0 = slot0 or {}
	slot3 = slot0_0.Battle.BattleState.GetInstance():GetBattleType()

	for slot7, slot8 in pairs(slot0) do
		slot9 = slot0_0.Battle.BattleDataFunction.GetBuffTemplate(slot8.id, slot8.level).limit
		slot10 = false

		if slot9 then
			for slot14, slot15 in ipairs(slot9) do
				if slot3 == slot15 then
					slot10 = true

					break
				end
			end
		end

		if not slot10 then
			slot11 = slot0_0.Battle.BattleBuffUnit.New(slot8.id, slot8.level, slot1)

			slot11:SetCommander(slot8.commander)
			slot1:AddBuff(slot11)
		end
	end
end

slot33_0.CreateWeaponUnit = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8
	slot3 = slot3 or -1
	slot5 = slot1:GetUnitType()
	slot6 = nil
	slot7 = slot33_0.GetWeaponPropertyDataFromID(slot0)
	slot8 = assert

	slot8(slot7 ~= nil, "找不到武器配置：id = " .. slot0)

	slot8 = slot4 or slot7.type

	if slot8 == slot1_0.EquipmentType.MAIN_CANNON then
		slot6 = slot0_0.Battle.BattleWeaponUnit.New()
	elseif slot8 == slot1_0.EquipmentType.SUB_CANNON then
		slot6 = slot0_0.Battle.BattleWeaponUnit.New()
	elseif slot8 == slot1_0.EquipmentType.TORPEDO then
		slot6 = slot0_0.Battle.BattleTorpedoUnit.New()
	elseif slot8 == slot1_0.EquipmentType.MANUAL_TORPEDO then
		slot6 = slot0_0.Battle.BattleManualTorpedoUnit.New()
	elseif slot8 == slot1_0.EquipmentType.ANTI_AIR then
		slot6 = slot0_0.Battle.BattleAntiAirUnit.New()
	elseif slot8 == slot1_0.EquipmentType.FLEET_ANTI_AIR or slot8 == slot1_0.EquipmentType.FLEET_RANGE_ANTI_AIR then
		slot6 = slot0_0.Battle.BattleWeaponUnit.New()
	elseif slot8 == slot1_0.EquipmentType.INTERCEPT_AIRCRAFT or slot8 == slot1_0.EquipmentType.STRIKE_AIRCRAFT then
		if slot5 == slot1_0.UnitType.SUPPORT_UNIT then
			slot6 = slot0_0.Battle.BattleSupportHiveUnit.New()
		else
			slot6 = slot0_0.Battle.BattleHiveUnit.New()
		end
	elseif slot8 == slot1_0.EquipmentType.SPECIAL then
		slot6 = slot0_0.Battle.BattleSpecialWeapon.New()
	elseif slot8 == slot1_0.EquipmentType.ANTI_SEA then
		slot6 = slot0_0.Battle.BattleDirectHitWeaponUnit.New()
	elseif slot8 == slot1_0.EquipmentType.HAMMER_HEAD then
		slot6 = slot0_0.Battle.BattleHammerHeadWeaponUnit.New()
	elseif slot8 == slot1_0.EquipmentType.BOMBER_PRE_CAST_ALERT then
		slot6 = slot0_0.Battle.BattleBombWeaponUnit.New()
	elseif slot8 == slot1_0.EquipmentType.POINT_HIT_AND_LOCK or slot8 == slot1_0.EquipmentType.MANUAL_MISSILE or slot8 == slot1_0.EquipmentType.MANUAL_METEOR then
		slot6 = slot0_0.Battle.BattlePointHitWeaponUnit.New()
	elseif slot8 == slot1_0.EquipmentType.POINT_AIR_STRIKE then
		slot6 = slot0_0.Battle.BattlePointAirStrikeUnit.New()
	elseif slot8 == slot1_0.EquipmentType.BEAM then
		slot6 = slot0_0.Battle.BattleLaserUnit.New()
	elseif slot8 == slot1_0.EquipmentType.DEPTH_CHARGE then
		slot6 = slot0_0.Battle.BattleDepthChargeUnit.New()
	elseif slot8 == slot1_0.EquipmentType.REPEATER_ANTI_AIR then
		slot6 = slot0_0.Battle.BattleRepeaterAntiAirUnit.New()
	elseif slot8 == slot1_0.EquipmentType.DISPOSABLE_TORPEDO then
		slot6 = slot0_0.Battle.BattleDisposableTorpedoUnit.New()
	elseif slot8 == slot1_0.EquipmentType.SPACE_LASER then
		slot6 = slot0_0.Battle.BattleSpaceLaserWeaponUnit.New()
	elseif slot8 == slot1_0.EquipmentType.MISSILE then
		slot6 = slot0_0.Battle.BattleMissileWeaponUnit.New()
	elseif slot8 == slot1_0.EquipmentType.MANUAL_AAMISSILE then
		slot6 = slot0_0.Battle.BattleManualAAMissileUnit.New()
	elseif slot8 == slot1_0.EquipmentType.AUTO_MISSILE then
		slot6 = slot0_0.Battle.BattleAutoMissileUnit.New()
	end

	assert(slot6 ~= nil, "创建武器失败，不存在该类型的武器：id = " .. slot0)
	slot6:SetPotentialFactor(slot2)
	slot6:SetEquipmentIndex(slot3)
	slot6:SetTemplateData(slot7)
	slot6:SetHostData(slot1)

	if slot5 == slot1_0.UnitType.PLAYER_UNIT then
		if slot7.auto_aftercast > 0 then
			slot6:OverrideGCD(slot7.auto_aftercast)
		end
	elseif slot5 == slot1_0.UnitType.ENEMY_UNIT or slot1_0.UnitType.BOSS_UNIT then
		slot6:HostOnEnemy()
	end

	if slot7.type == slot1_0.EquipmentType.INTERCEPT_AIRCRAFT or slot7.type == slot1_0.EquipmentType.STRIKE_AIRCRAFT then
		slot6:EnterCoolDown()
	end

	return slot6
end

slot33_0.CreateAircraftUnit = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = nil
	slot5 = slot33_0.GetAircraftTmpDataFromID(slot1)

	assert(slot5 ~= nil, "找不到飞机配置：id = " .. slot1)

	slot4 = (type(slot5.funnel_behavior) ~= "table" or (not slot5.funnel_behavior.hover_range or slot0_0.Battle.BattelUAVUnit.New(slot0)) and (not slot5.funnel_behavior.AI or slot0_0.Battle.BattlePatternFunnelUnit.New(slot0)) and slot0_0.Battle.BattleFunnelUnit.New(slot0)) and slot0_0.Battle.BattleAircraftUnit.New(slot0)

	slot4:SetMotherUnit(slot2)
	slot4:SetWeanponPotential(slot3)
	slot4:SetTemplate(slot5)

	return slot4
end

slot33_0.CreateAllInStrike = function(slot0)
	local slot3, slot4, slot10
	slot3 = 0
	slot4 = {}

	for slot8, slot9 in ipairs(slot33_0.GetPlayerShipModelFromID(slot0:GetTemplateID()).airassist_time) do
		slot10 = slot0_0.Battle.BattleAllInStrike.New(slot9)

		slot10:SetHost(slot0)

		slot4[slot8] = slot10
	end

	return slot4
end

slot33_0.ExpandAllinStrike = function(slot0)
	local slot3, slot5, slot6
	slot3 = slot33_0.GetPlayerShipModelFromID(slot0:GetTemplateID()).airassist_time

	if #slot3 > 0 then
		slot5 = slot0_0.Battle.BattleAllInStrike.New(slot3[#slot3])

		slot5:SetHost(slot0)
		slot0:GetFleetVO():GetAirAssistVO():AppendWeapon(slot5)
		slot5:OverHeat()
		slot0:GetAirAssistQueue():AppendWeapon(slot5)

		slot6 = slot0:GetAirAssistList()
		slot6[#slot6 + 1] = slot5
	end
end

slot33_0.CreateAirFighterUnit = function(slot0, slot1)
	local slot2, slot3
	slot2 = nil
	slot3 = slot33_0.GetAircraftTmpDataFromID(slot1.templateID)
	slot2 = slot0_0.Battle.BattleAirFighterUnit.New(slot0)

	slot2:SetWeaponTemplateID(slot1.weaponID)
	slot2:SetBackwardWeaponID(slot1.backwardWeaponID)
	slot2:SetTemplate(slot3)

	return slot2
end

slot33_0.GetPlayerShipTmpDataFromID = function(slot0)
	assert(slot4_0[slot0] ~= nil, ">>ship_data_statistics<< 找不到玩家船只配置：id = " .. slot0)

	return Clone(slot4_0[slot0])
end

slot33_0.GetPlayerShipModelFromID = function(slot0)
	assert(slot5_0[slot0] ~= nil, ">>ship_data_template<< 找不到玩家船只模组配置：id = " .. slot0)

	return slot5_0[slot0]
end

slot33_0.GetPlayerShipSkinDataFromID = function(slot0)
	assert(slot6_0[slot0] ~= nil, ">>ship_skin_template<< 找不到舰娘皮肤配置：id = " .. slot0)

	return slot6_0[slot0]
end

slot33_0.GetShipTypeTmp = function(slot0)
	assert(slot19_0[slot0] ~= nil, ">>ship_data_by_type<< 找不到舰船类型配置：id = " .. slot0)

	return slot19_0[slot0]
end

slot33_0.GetMonsterTmpDataFromID = function(slot0)
	assert(slot7_0[slot0] ~= nil, ">>enemy_data_statistics<< 找不到敌方船只配置：id = " .. slot0)

	return slot7_0[slot0]
end

slot33_0.GetAircraftTmpDataFromID = function(slot0)
	assert(slot11_0[slot0] ~= nil, ">>aircraft_template<< 找不到飞机配置：id = " .. slot0)

	return slot11_0[slot0]
end

slot33_0.GetWeaponDataFromID = function(slot0)
	if slot0 ~= Equipment.EQUIPMENT_STATE_EMPTY and slot0 ~= Equipment.EQUIPMENT_STATE_LOCK then
		assert(slot13_0[slot0] ~= nil, ">>equip_data_statistics<< 找不到武器类装备配置：id = " .. slot0)
	end

	return slot13_0[slot0]
end

slot33_0.GetEquipDataTemplate = function(slot0)
	assert(slot14_0[slot0] ~= nil, ">>equip_data_template<< 找不到武器装备模板：id = " .. slot0)

	return slot14_0[slot0]
end

slot33_0.GetSpWeaponDataFromID = function(slot0)
	assert(slot15_0[slot0] ~= nil, ">>spweapon_data_statistics<< 找不到特殊兵装配置：id = " .. slot0)

	return slot15_0[slot0]
end

slot33_0.GetWeaponPropertyDataFromID = function(slot0)
	assert(slot8_0[slot0] ~= nil, ">>weapon_property<< 找不到武器行为配置：id = " .. slot0)

	return slot8_0[slot0]
end

slot33_0.GetFormationTmpDataFromID = function(slot0)
	assert(slot9_0[slot0] ~= nil, ">>formation_template<<找不到阵型配置：id = " .. slot0)

	return slot9_0[slot0]
end

slot33_0.GetAITmpDataFromID = function(slot0)
	assert(slot10_0[slot0] ~= nil, ">>auto_pilot_template<< 找不到移动ai配置：id = " .. slot0)

	return slot10_0[slot0]
end

slot33_0.GetShipPersonality = function(slot0)
	assert(slot17_0[slot0] ~= nil, ">>shipPersonality<< 找不到性格配置：id = " .. slot0)

	return slot17_0[slot0]
end

slot33_0.GetEnemyTypeDataByType = function(slot0)
	assert(slot18_0[slot0] ~= nil, ">>enemy_data_by_type<< 找不到怪物类型：type = " .. slot0)

	return slot18_0[slot0]
end

slot33_0.GetArenaBuffByShipType = function(slot0)
	return slot33_0.GetShipTypeTmp(slot0).arena_buff
end

slot33_0.GetPlayerUnitDurabilityExtraAddition = function(slot0, slot1)
	if slot0 == SYSTEM_DUEL then
		assert(slot20_0[slot1] ~= nil, ">>ship_level<< 找不到等级配置：level = " .. slot1)

		return slot20_0[slot1].arena_durability_ratio, slot20_0[slot1].arena_durability_add
	else
		return 1, 0
	end
end

slot33_0.GetSkillDataTemplate = function(slot0)
	return slot21_0[slot0]
end

slot33_0.GetShipTransformDataTemplate = function(slot0)
	return slot22_0[slot33_0.GetPlayerShipModelFromID(slot0).group_type]
end

slot33_0.GetShipMetaFromDataTemplate = function(slot0)
	return slot30_0[slot33_0.GetPlayerShipModelFromID(slot0).group_type]
end

slot33_0.GetEquipSkinDataFromID = function(slot0)
	assert(slot24_0[slot0] ~= nil, ">>equip_skin_template<< 找不到装备皮肤配置：id = " .. slot0)

	return slot24_0[slot0]
end

slot34_0 = nil

slot33_0.GetEquipSkinGroupList = function(slot0)
	local slot2, slot3, slot8
	slot2 = slot33_0.GetEquipSkinDataFromID(slot0).plane_group
	slot2 = slot2 or 0

	if slot2 == 0 then
		return {
			slot0
		}
	end

	if not slot34_0 then
		slot34_0 = {}

		for slot6, slot7 in ipairs(slot24_0.all) do
			slot8 = slot24_0[slot7].plane_group
			slot8 = slot8 or 0

			if slot8 ~= 0 then
				slot34_0[slot8] = slot34_0[slot8] or {}

				table.insert(slot34_0[slot8], slot7)
			end
		end
	end

	slot3 = slot34_0[slot2]

	return slot3 or {
		slot0
	}
end

slot33_0.GetRandomEquipSkin = function(slot0)
	local slot1
	slot1 = slot33_0.GetEquipSkinGroupList(slot0)

	return slot1[math.random(#slot1)]
end

slot33_0.GetEquipSkin = function(slot0)
	local slot1
	assert(slot24_0[slot0] ~= nil, ">>equip_skin_template<< 找不到装备皮肤配置：id = " .. slot0)

	slot1 = slot24_0[slot0]

	return slot1.bullet_name, slot1.derivate_bullet, slot1.derivate_torpedo, slot1.derivate_boom, slot1.fire_fx_name, slot1.hit_fx_name
end

slot33_0.GetEquipSkinSFX = function(slot0)
	local slot1
	assert(slot24_0[slot0] ~= nil, ">>equip_skin_template<< 找不到装备皮肤配置：id = " .. slot0)

	slot1 = slot24_0[slot0]

	return slot1.hit_sfx, slot1.miss_sfx
end

slot33_0.GetSpecificGuildBossEnemyList = function(slot0, slot1)
	local slot3, slot4
	slot3 = slot29_0[slot0].expedition_id
	slot4 = {}

	if slot3[1] == slot1 then
		slot4 = slot3[2]
	end

	return slot4
end

slot33_0.GetSpecificEnemyList = function(slot0, slot1)
	local slot5
	slot5 = nil

	for slot9, slot10 in ipairs(slot26_0[slot25_0[slot0].config_id].ex_expedition_enemy) do
		if slot10[1] == slot1 then
			slot5 = slot10[2]

			break
		end
	end

	return slot5
end

slot33_0.GetMetaBossTemplate = function(slot0)
	return slot27_0[slot0]
end

slot33_0.GetMetaBossLevelTemplate = function(slot0, slot1)
	return slot28_0[slot33_0.GetMetaBossTemplate(slot0).boss_level_id + slot1 - 1]
end

slot33_0.GetSpecificWorldJointEnemyList = function(slot0, slot1, slot2)
	return {
		slot33_0.GetMetaBossLevelTemplate(slot1, slot2).enemy_id
	}
end

slot33_0.IncreaseAttributes = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot2) do
		if slot7[slot1] ~= nil and type(slot7[slot1]) == "number" then
			slot0 = slot0 + slot7[slot1]
		end
	end
end

slot33_0.CreateAirFighterWeaponUnit = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6
	slot4 = nil
	slot5 = slot33_0.GetWeaponPropertyDataFromID(slot0)

	assert(slot5 ~= nil, "找不到武器配置：id = " .. slot0)

	if slot5.type == slot1_0.EquipmentType.MAIN_CANNON then
		slot4 = slot0_0.Battle.BattleWeaponUnit.New()
	elseif slot5.type == slot1_0.EquipmentType.SUB_CANNON then
		slot4 = slot0_0.Battle.BattleWeaponUnit.New()
	elseif slot5.type == slot1_0.EquipmentType.TORPEDO then
		slot4 = slot0_0.Battle.BattleTorpedoUnit.New()
	elseif slot5.type == slot1_0.EquipmentType.ANTI_AIR then
		slot4 = slot0_0.Battle.BattleAntiAirUnit.New()
	elseif slot5.type == slot1_0.EquipmentType.ANTI_SEA then
		slot4 = slot0_0.Battle.BattleDirectHitWeaponUnit.New()
	elseif slot5.type == slot1_0.EquipmentType.HAMMER_HEAD then
		slot4 = slot0_0.Battle.BattleHammerHeadWeaponUnit.New()
	elseif slot5.type == slot1_0.EquipmentType.BOMBER_PRE_CAST_ALERT then
		slot4 = slot0_0.Battle.BattleBombWeaponUnit.New()
	elseif slot5.type == slot1_0.EquipmentType.DEPTH_CHARGE then
		slot4 = slot0_0.Battle.BattleDepthChargeUnit.New()
	end

	assert(slot4 ~= nil, "创建武器失败，不存在该类型的武器：id = " .. slot0)
	slot4:SetPotentialFactor(slot3)

	slot6 = Clone(slot5)
	slot6.spawn_bound = "weapon"

	slot4:SetTemplateData(slot6)
	slot4:SetHostData(slot1, slot2)

	return slot4
end

slot33_0.GetWords = function(slot0, slot1, slot2)
	slot3, slot4, slot5 = ShipWordHelper.GetWordAndCV(slot0, slot1, 1, true, slot2)

	return slot5
end

slot33_0.SkillTranform = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot33_0.GetSkillDataTemplate(slot1)

	if not slot2 then
		return slot1
	end

	slot3 = slot2.system_transform

	if slot3[slot0] == nil then
		return slot1
	else
		return slot3[slot0]
	end
end

slot33_0.GenerateHiddenBuff = function(slot0)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot33_0.GetPlayerShipModelFromID(slot0).hide_buff_list) do
		slot2[slot7] = {
			level = 1,
			id = slot7
		}
	end

	return slot2
end

slot33_0.GetDivingFilter = function(slot0)
	return slot31_0[slot0].diving_filter
end

slot33_0.GeneratePlayerSubmarinPhase = function(slot0, slot1, slot2, slot3, slot4)
	return {
		{
			index = 0,
			switchType = 3,
			switchTo = 1,
			switchParam = slot0 - slot2
		},
		{
			switchType = 5,
			dive = "STATE_RAID",
			switchTo = 2,
			index = 1,
			switchParam = 0
		},
		{
			switchType = 1,
			dive = "STATE_FLOAT",
			switchTo = 3,
			index = 2,
			switchParam = slot4
		},
		{
			switchType = 4,
			dive = "STATE_RETREAT",
			switchTo = 4,
			index = 3,
			switchParam = slot1
		},
		{
			index = 4,
			retreat = true
		}
	}
end

slot33_0.GetEnvironmentBehaviour = function(slot0)
	assert(slot23_0[slot0] ~= nil, ">>battle_environment_behaviour_template<< 找不到环境行为配置：id = " .. slot0)

	return slot23_0[slot0]
end

slot33_0.AttachUltimateBonus = function(slot0)
	local slot1
	slot1 = slot0:GetTemplateID()

	if not Ship.IsMaxStarByTmpID(slot1) then
		return
	end

	for slot7, slot8 in ipairs(slot33_0.GetPlayerShipModelFromID(slot1).specific_type) do
		if slot8 == ShipType.SpecificTypeTable.gunner then
			slot3_0.SetCurrent(slot0, "barrageCounterMod", slot1_0.UltimateBonus.GunnerCountMod)
		elseif slot8 == ShipType.SpecificTypeTable.torpedo then
			slot0:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot1_0.UltimateBonus.TorpedoBarrageBuff))
		elseif slot8 == ShipType.SpecificTypeTable.auxiliary then
			slot33_0.AuxBoost(slot0)
		end
	end
end

slot33_0.AuxBoost = function(slot0)
	local slot7, slot12, slot14
	for slot5, slot6 in ipairs(slot0:GetEquipment()) do
		if slot6 and slot6.equipment and table.contains(EquipType.DeviceEquipTypes, slot6.equipment.type) then
			slot7 = slot6.equipment

			for slot11 = 1, 3 do
				slot12 = "attribute_" .. slot11

				if slot7[slot12] then
					slot14 = AttributeType.ConvertBattleAttrName(slot7[slot12])

					slot3_0.SetCurrent(slot0, slot14, slot3_0.GetBase(slot0, slot14) + slot7["value_" .. slot11] * slot1_0.UltimateBonus.AuxBoostValue)
					slot3_0.SetBaseAttr(slot0)
				end
			end
		end
	end
end

slot33_0.GetSLGStrategyBuffByCombatBuffID = function(slot0)
	for slot4, slot5 in ipairs(slot32_0.all) do
		if slot5 == slot0 then
			return slot32_0[slot0]
		end
	end
end
