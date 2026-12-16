local slot1, slot0_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst
slot2_0 = slot0_0.Battle.BattleFormulas
slot0_0.Battle.BattleDataFunction = slot0_0.Battle.BattleDataFunction or {}
slot3_0 = slot0_0.Battle.BattleDataFunction
slot4_0 = pg.puzzle_card_template
slot5_0 = pg.puzzle_ship_template
slot6_0 = pg.puzzle_combat_template
slot7_0 = pg.puzzle_card_affix

slot3_0.GetDungeonTmpDataByID = function(slot0)
	return require("GameCfg.dungeon." .. slot0)
end

slot3_0.ClearDungeonCfg = function(slot0)
	package.loaded["GameCfg.dungeon." .. slot0] = nil
end

slot3_0.GetSkillTemplate = function(slot0, slot1)
	local slot3, slot4
	slot3 = pg.ConvertedSkill["skill_" .. slot0]
	slot4 = slot3[slot1 or 1]
	slot4 = slot4 or slot3[0]
	slot4.name = getSkillName(slot0)

	return slot4
end

slot3_0.ConvertSkillTemplate = function()
	pg.ConvertedSkill = {}

	setmetatable(pg.ConvertedSkill, {
		__index = function (slot0, slot1)
			local slot3, slot4, slot5, slot11
			slot2 = slot1
			slot3 = pg.skillCfg[slot1]

			if slot3 then
				slot4 = {}
				slot5 = {}

				for slot9, slot10 in pairs(slot3) do
					slot5[slot9] = Clone(slot10)
				end

				slot4[0] = slot5

				for slot9, slot10 in ipairs(slot3) do
					slot11 = Clone(slot5)

					for slot15, slot16 in pairs(slot10) do
						slot11[slot15] = slot16
					end

					slot4[slot9] = slot11
				end

				pg.ConvertedSkill[slot2] = slot4

				return slot4
			end
		end
	})
end

slot3_0.GetBuffTemplate = function(slot0, slot1)
	local slot3
	slot3 = pg.ConvertedBuff["buff_" .. slot0]

	return slot3[slot1 or 1] or slot3[0]
end

slot3_0.ConvertBuffTemplate = function()
	pg.ConvertedBuff = {}

	setmetatable(pg.ConvertedBuff, {
		__index = function (slot0, slot1)
			local slot3, slot4, slot5, slot11
			slot2 = slot1
			slot3 = pg.buffCfg[slot1]

			if slot3 then
				slot4 = {}
				slot5 = {}

				for slot9, slot10 in pairs(slot3) do
					slot5[slot9] = Clone(slot10)
				end

				slot4[0] = slot5

				for slot9, slot10 in ipairs(slot3) do
					slot11 = Clone(slot5)

					for slot15, slot16 in pairs(slot10) do
						slot11[slot15] = slot16
					end

					slot4[slot9] = slot11
				end

				pg.ConvertedBuff[slot2] = slot4

				return slot4
			end
		end
	})
end

slot3_0.GetBuffBulletRes = function(slot0, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot9, slot10, slot12, slot13, slot14, slot19, slot21, slot5_1, slot6_1, slot7_1, slot8_1
	slot5_1 = {}
	slot6_1 = {}
	slot1_1 = slot1_1 or {}
	slot7_1 = slot3_0.GetPlayerShipModelFromID(slot0)

	slot8_1 = function(slot0)
		local slot1
		if not slot4_1 then
			return slot0
		end

		if table.contains(slot7_1.hide_buff_list, slot0) then
			return slot4_1:RemapHiddenSkillId(slot0)
		end

		slot1 = slot4_1:RemapHiddenSkillId(slot0)

		if slot1 == slot0 then
			slot1 = slot4_1:RemapSkillId(slot0)
		end

		return slot1
	end

	slot9 = function(slot0)
		local slot6, slot12
		for slot4, slot5 in ipairs(slot0) do
			slot6 = nil
			slot6 = (not slot1_1[slot5] or slot1_1[slot5].level) and 1
			slot12 = slot3_1

			for slot12, slot13 in ipairs(slot3_0.GetResFromBuff(slot3_0.SkillTranform(slot2_1, slot8_1(slot5)), slot6, slot6_1, slot12)) do
				slot5_1[#slot5_1 + 1] = slot13
			end
		end
	end

	slot9(slot7_1.buff_list)
	slot9(slot7_1.hide_buff_list)

	slot10 = {}

	for slot14, slot15 in pairs(slot1_1) do
		table.insert(slot10, slot14)
	end

	slot9(slot10)

	for slot15, slot16 in ipairs(slot7_1.airassist_time) do
		slot21 = slot3_1

		for slot21, slot22 in ipairs(slot3_0.GetResFromSkill(slot16, 1, nil, slot21)) do
			slot5_1[#slot5_1 + 1] = slot22
		end
	end

	slot12 = slot3_0.GetShipTransformDataTemplate(slot0)

	if slot12 and slot12.skill_id ~= 0 and pg.transform_data_template[slot12.skill_id].skill_id ~= 0 then
		slot13 = pg.transform_data_template[slot12.skill_id].skill_id
		slot14 = nil
		slot14 = (not slot1_1[slot13] or slot1_1[slot13].level) and 1
		slot19 = slot3_1

		for slot19, slot20 in ipairs(slot3_0.GetResFromBuff(slot13, slot14, slot6_1, slot19)) do
			slot5_1[#slot5_1 + 1] = slot20
		end
	end

	if slot3_0.GetShipMetaFromDataTemplate(slot0) then
		slot9(slot7_1.buff_list_display)
	end

	return slot5_1
end

slot3_0.getWeaponResource = function(slot0, slot1, slot2)
	for slot7, slot8 in ipairs(slot0_0.Battle.BattleResourceManager.GetWeaponResource(slot0, nil, slot2)) do
		slot1[#slot1 + 1] = slot8
	end
end

slot3_0.GetResFromBuff = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot26
	slot4 = {}
	slot5 = slot0 .. "_" .. slot1

	if slot2[slot5] then
		return slot4
	else
		slot2[slot5] = true
	end

	slot6 = slot3_0.GetBuffTemplate(slot0, slot1)

	if slot6.init_effect and slot6.init_effect ~= "" then
		slot7 = slot6.init_effect

		if slot6.skin_adapt then
			slot7 = slot3_0.SkinAdaptFXID(slot7, slot3)
		end

		slot4[#slot4 + 1] = slot0_0.Battle.BattleResourceManager.GetFXPath(slot7)
	end

	if slot6.last_effect and slot6.last_effect ~= "" then
		slot7 = type(slot6.last_effect) == "table" and slot6.last_effect or {
			slot6.last_effect
		}

		for slot11, slot12 in ipairs(slot7) do
			slot4[#slot4 + 1] = slot0_0.Battle.BattleResourceManager.GetFXPath(slot12)
		end
	end

	if slot6.last_effect_stack_list then
		for slot10, slot11 in pairs(slot6.last_effect_stack_list) do
			slot4[#slot4 + 1] = slot0_0.Battle.BattleResourceManager.GetFXPath(slot11)
		end
	end

	for slot10, slot11 in ipairs(slot6.effect_list) do
		slot12 = slot11.arg_list.skill_id

		if slot12 ~= nil then
			slot17 = slot3

			for slot17, slot18 in ipairs(slot3_0.GetResFromSkill(slot12, slot1, slot2, slot17)) do
				slot4[#slot4 + 1] = slot18
			end
		end

		slot13 = slot11.arg_list.skill_id_list

		if slot13 ~= nil then
			for slot17, slot18 in ipairs(slot13) do
				slot23 = slot3

				for slot23, slot24 in ipairs(slot3_0.GetResFromSkill(slot18, slot1, slot2, slot23)) do
					slot4[#slot4 + 1] = slot24
				end
			end
		end

		slot14 = slot11.arg_list.damage_attr_list

		if slot14 ~= nil then
			for slot18, slot19 in pairs(slot14) do
				slot24 = slot3

				for slot24, slot25 in ipairs(slot3_0.GetResFromSkill(slot19, slot1, slot2, slot24)) do
					slot4[#slot4 + 1] = slot25
				end
			end
		end

		slot15 = slot11.arg_list.bullet_id

		if slot15 then
			for slot20, slot21 in ipairs(slot0_0.Battle.BattleResourceManager.GetBulletResource(slot15, nil, slot2)) do
				slot4[#slot4 + 1] = slot21
			end
		end

		slot16 = slot11.arg_list.weapon_id

		if slot16 then
			slot3_0.getWeaponResource(slot16, slot4, slot2)
		end

		slot17 = slot11.arg_list.aircraft_id_list

		if slot17 then
			for slot21, slot22 in ipairs(slot17) do
				slot3_0.getWeaponResource(slot22, slot4, slot2)
			end
		end

		slot18 = slot11.arg_list.skin_id

		if slot18 then
			for slot23, slot24 in ipairs(slot0_0.Battle.BattleResourceManager.GetEquipSkinBulletRes(slot18)) do
				slot4[#slot4 + 1] = slot24
			end
		end

		slot19 = slot11.arg_list.ship_skin_id

		if slot19 then
			slot4[#slot4 + 1] = slot0_0.Battle.BattleResourceManager.GetCharacterPath(slot3_0.GetPlayerShipSkinDataFromID(slot19).prefab)
		end

		slot20 = slot11.arg_list.buff_id

		if slot20 then
			slot25 = slot3

			for slot25, slot26 in ipairs(slot3_0.GetResFromBuff(slot20, slot1, slot2, slot25)) do
				if type(slot26) == "string" then
					slot4[#slot4 + 1] = slot26
				elseif type(slot26) == "table" then
					for slot30, slot31 in ipairs(slot26) do
						slot4[#slot4 + 1] = slot31
					end
				end
			end
		end

		slot21 = slot11.arg_list.buff_skin_id

		if slot21 then
			slot26 = slot3

			for slot26, slot27 in ipairs(slot3_0.GetResFromBuff(slot21, slot1, slot2, slot26)) do
				if type(slot27) == "string" then
					slot4[#slot4 + 1] = slot27
				elseif type(slot27) == "table" then
					for slot31, slot32 in ipairs(slot27) do
						slot4[#slot4 + 1] = slot32
					end
				end
			end
		end

		slot22 = slot11.arg_list.effect

		if slot22 then
			slot4[#slot4 + 1] = slot0_0.Battle.BattleResourceManager.GetFXPath(slot22)
		end
	end

	return slot4
end

slot3_0.GetBuffListRes = function(slot0, slot1, slot2)
	local slot3, slot4, slot11, slot15, slot16
	slot3 = {}
	slot4 = {}

	for slot8, slot9 in ipairs(slot0) do
		slot11 = slot9.level
		slot15 = slot11
		slot16 = slot4

		for slot15, slot16 in ipairs(slot3_0.GetResFromBuff(slot9.id, slot15, slot16, slot2)) do
			slot3[#slot3 + 1] = slot16
		end
	end

	return slot3
end

slot3_0.GetResFromSkill = function(slot0, slot1_1, slot2_1, slot3)
	local slot5, slot6, slot4_1
	slot1_1 = slot1_1 or 1
	slot4_1 = {}
	slot5 = slot3_0.GetSkillTemplate(slot0, slot1_1)

	slot6 = function(slot0)
		local slot6, slot7, slot8, slot9, slot10, slot11
		for slot4, slot5 in ipairs(slot0) do
			if slot5.type == "BattleBuffShieldWall" then
				print(slot5.arg_list.effect)
			end

			if slot5.type == slot0_0.Battle.BattleSkillGridmanFloat.__name then
				table.insert(slot4_1, "UI/combatgridmanskillfloat")
			end

			if slot5.type == slot0_0.Battle.BattleSkillFloatSpecial.__name then
				slot6 = slot5.arg_list.prefabName

				assert(type(slot6) == "string" and slot6 ~= "", "BattleSkillFloatSpecial requires arg_list.prefabName")
				table.insert(slot4_1, slot0_0.Battle.BattleResourceManager.GetUIPath("CombatSkillFloatSpecial"))
				table.insert(slot4_1, slot0_0.Battle.BattleResourceManager.GetUIPath(slot6))
			end

			if slot5.type == slot0_0.Battle.BattleSkillFusion.__name then
				slot6 = slot5.arg_list

				for slot11, slot12 in ipairs(slot0_0.Battle.BattleResourceManager.GetShipResource(slot6.fusion_id, slot6.ship_skin_id)) do
					table.insert(slot4_1, slot12)
				end

				for slot12, slot13 in ipairs(slot6.weapon_id_list) do
					slot3_0.getWeaponResource(slot13, slot4_1, slot2_1)
				end

				for slot13, slot14 in ipairs(slot6.buff_list) do
					for slot19, slot20 in ipairs(slot3_0.GetResFromBuff(slot14, slot1_1, slot2_1)) do
						slot4_1[#slot4_1 + 1] = slot20
					end
				end
			end

			slot6 = slot5.arg_list.weapon_id

			if slot6 ~= nil then
				slot3_0.getWeaponResource(slot6, slot4_1, slot2_1)
			end

			slot7 = slot5.arg_list.buff_id

			if slot7 then
				for slot12, slot13 in ipairs(slot3_0.GetResFromBuff(slot7, slot1_1, slot2_1)) do
					slot4_1[#slot4_1 + 1] = slot13
				end
			end

			slot8 = slot5.arg_list.damage_buff_id

			if slot8 then
				slot9 = slot5.arg_list.damage_buff_lv or 1

				for slot14, slot15 in ipairs(slot3_0.GetResFromBuff(slot8, slot9, slot2_1)) do
					slot4_1[#slot4_1 + 1] = slot15
				end
			end

			slot9 = slot5.arg_list.effect

			if slot9 then
				slot4_1[#slot4_1 + 1] = slot0_0.Battle.BattleResourceManager.GetFXPath(slot9)
			end

			slot10 = slot5.arg_list.finale_effect

			if slot10 then
				slot4_1[#slot4_1 + 1] = slot0_0.Battle.BattleResourceManager.GetFXPath(slot10)
			end

			slot11 = slot5.arg_list.spawnData

			if slot11 then
				for slot16, slot17 in ipairs(slot0_0.Battle.BattleResourceManager.GetMonsterRes(slot11)) do
					slot4_1[#slot4_1 + 1] = slot17
				end
			end
		end
	end

	if type(slot5.painting) == "string" then
		slot4_1[#slot4_1 + 1] = slot0_0.Battle.BattleResourceManager.GetHrzIcon(slot5.painting)
		slot4_1[#slot4_1 + 1] = slot0_0.Battle.BattleResourceManager.GetSquareIcon(slot5.painting)
	end

	if type(slot5.castCV) == "table" then
		slot0_0.Battle.BattleResourceManager.GetInstance():AddPreloadCV(slot5.castCV.skinID)
	end

	if slot5.focus_duration then
		if slot5.cutin_cover then
			slot4_1[#slot4_1 + 1] = slot0_0.Battle.BattleResourceManager.GetInstance().GetPaintingPath(slot5.cutin_cover)
		elseif slot5.cutin_cover_DAL then
			slot4_1[#slot4_1 + 1] = slot0_0.Battle.BattleResourceManager.GetInstance().GetPaintingPath(slot5.cutin_cover_DAL)
			slot4_1[#slot4_1 + 1] = "UI/SkillPaintingDAL"
		elseif slot3 then
			slot4_1[#slot4_1 + 1] = slot0_0.Battle.BattleResourceManager.GetInstance().GetPaintingPath(slot3_0.GetPlayerShipSkinDataFromID(slot3).painting)
		end
	end

	slot6(slot5.effect_list)

	for slot10, slot11 in ipairs(slot5) do
		slot6(slot11.effect_list)
	end

	return slot4_1
end

slot3_0.GetShipSkillTriggerCount = function(slot0, slot1_1)
	local slot2, slot3, slot6
	slot2 = function(slot0)
		local slot1
		slot1 = 0

		for slot5, slot6 in pairs(slot0) do
			for slot12, slot13 in ipairs(slot3_0.GetBuffTemplate(slot6.id).effect_list) do
				for slot18, slot19 in ipairs(slot13.trigger) do
					if table.contains(slot1_1, slot19) then
						slot1 = slot1 + 1
					end
				end
			end
		end

		return slot1
	end

	slot3 = 0 + slot2(slot0.skills or {})
	slot6 = {}

	for slot10, slot11 in ipairs(slot3_0.GetEquipSkill(slot0.equipment)) do
		table.insert(slot6, {
			id = slot11.buffID
		})
	end

	return slot3 + slot2(slot6)
end

slot3_0.GetSongList = function(slot0)
	local slot1
	slot1 = {
		initList = {},
		otherList = {}
	}

	for slot5, slot6 in pairs(slot0) do
		for slot11, slot12 in ipairs(slot3_0.GetBuffTemplate(slot5, 1).effect_list) do
			if slot12.type == slot0_0.Battle.BattleBuffDiva.__name then
				if table.contains(slot12.trigger, "onInitGame") then
					for slot16, slot17 in ipairs(slot12.arg_list.bgm_list) do
						slot1.initList[slot17] = true
					end
				end

				if not table.contains(slot12.trigger, "onInitGame") or #slot12.trigger > 1 then
					for slot16, slot17 in ipairs(slot12.arg_list.bgm_list) do
						slot1.otherList[slot17] = true
					end
				end
			end
		end
	end

	return slot1
end

slot3_0.GetCardRes = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = slot0_0.Battle.BattleCardPuzzleCard.GetCardEffectConfig(slot0)

	for slot6, slot7 in ipairs(slot2.effect_list) do
		for slot12, slot13 in ipairs(slot3_0.GetCardFXRes(slot7)) do
			table.insert(slot1, slot13)
		end
	end

	for slot6, slot7 in pairs(slot2.effect_list) do
		for slot12, slot13 in ipairs(slot3_0.GetCardFXRes(slot7)) do
			table.insert(slot1, slot13)
		end
	end

	return slot1
end

slot3_0.GetCardFXRes = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		if slot6.type == "BattleCardPuzzleSkillCreateCard" then
			for slot11, slot12 in ipairs(slot3_0.GetCardRes(slot6.arg_list.card_id)) do
				table.insert(slot1, slot12)
			end
		elseif slot6.type == "BattleCardPuzzleSkillFire" then
			for slot11, slot12 in ipairs(slot0_0.Battle.BattleResourceManager.GetWeaponResource(slot6.arg_list.weapon_id)) do
				table.insert(slot1, slot12)
			end
		elseif slot6.type == "BattleCardPuzzleSkillAddBuff" then
			for slot11, slot12 in ipairs(slot3_0.GetResFromBuff(slot6.arg_list.buff_id, 1, {})) do
				table.insert(slot1, slot12)
			end
		end
	end

	return slot1
end

slot3_0.NeedSkillPainting = function(slot0)
	local slot1
	slot1 = false

	if slot3_0.GetSkillTemplate(slot0).focus_duration then
		slot1 = true
	end

	return slot1
end

slot3_0.SkinAdaptFXID = function(slot0, slot1)
	return slot0 .. "_" .. slot1
end

slot3_0.GetFleetReload = function(slot0)
	return slot2_0.GetFleetReload(slot0)
end

slot3_0.GetFleetTorpedoPower = function(slot0)
	return slot2_0.GetFleetTorpedoPower(slot0)
end

slot3_0.SortFleetList = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot2[#slot2 + 1] = slot1[slot7]

		slot2[slot6]:SetFormationIndex(slot6)
	end

	return slot2
end

slot3_0.GetLimitAttributeRange = function(slot0, slot1)
	if pg.battle_attribute_range[slot0] then
		return math.clamp(slot1, pg.battle_attribute_range[slot0].min / 10000, pg.battle_attribute_range[slot0].max / 10000)
	end

	return slot1
end

slot3_0.GetPuzzleCardDataTemplate = function(slot0)
	assert(slot4_0[slot0] ~= nil, ">>puzzle_card_template<< 找不到卡牌配置：" .. slot0)

	return slot4_0[slot0]
end

slot3_0.GetPuzzleShipDataTemplate = function(slot0)
	assert(slot5_0[slot0] ~= nil, ">>puzzle_ship_template<< 找不到卡牌舰船配置：" .. slot0)

	return slot5_0[slot0]
end

slot3_0.GetPuzzleDungeonTemplate = function(slot0)
	assert(slot6_0[slot0] ~= nil, ">>puzzle_combat_template<< 找不到卡牌关卡配置：" .. slot0)

	return slot6_0[slot0]
end

slot3_0.GetPuzzleCardAffixDataTemplate = function(slot0)
	assert(slot7_0[slot0] ~= nil, ">>puzzle_card_affix<< 找不到卡牌关卡配置：" .. slot0)

	return slot7_0[slot0]
end
