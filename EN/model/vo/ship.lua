local slot3, slot0_0, slot1_0, slot2_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0_0 = class("Ship", import(".BaseVO"))
slot0_0.ENERGY_MID = 40
slot0_0.ENERGY_LOW = 0
slot0_0.RECOVER_ENERGY_POINT = 2
slot0_0.INTIMACY_PROPOSE = 6
slot0_0.CONFIG_MAX_STAR = 6
slot0_0.BACKYARD_1F_ENERGY_ADDITION = 2
slot0_0.BACKYARD_2F_ENERGY_ADDITION = 3
slot0_0.PREFERENCE_TAG_NONE = 0
slot0_0.PREFERENCE_TAG_COMMON = 1
slot1_0 = {
	vanguard = i18n("word_vanguard_fleet"),
	main = i18n("word_main_fleet")
}
slot0_0.CVBattleKey = {
	hp = "hp",
	link2 = "link2",
	link4 = "link4",
	link5 = "link5",
	link3 = "link3",
	link6 = "link6",
	skill = "skill",
	link1 = "link1",
	lose = "lose",
	warcry = "warcry",
	mvp = "mvp"
}
slot0_0.LOCK_STATE_UNLOCK = 0
slot0_0.LOCK_STATE_LOCK = 1
slot0_0.WEAPON_COUNT = 3
slot0_0.PREFAB_EQUIP = 4
slot0_0.MAX_SKILL_LEVEL = 10
slot0_0.ENERGY_RECOVER_TIME = 360
slot2_0 = 4
slot3 = 100
slot4_0 = 120
slot5_0 = pg.ship_data_strengthen
slot6_0 = pg.ship_level
slot7_0 = pg.equip_skin_template
slot8_0 = pg.ship_data_breakout

nation2print = function(slot0)
	return Nation.Nation2Print(slot0)
end

slot0_0.getRecoverEnergyPoint = function(slot0)
	return slot0.propose and 3 or 2
end

shipType2name = function(slot0)
	return ShipType.Type2Name(slot0)
end

shipType2print = function(slot0)
	return ShipType.Type2Print(slot0)
end

shipType2Battleprint = function(slot0)
	return ShipType.Type2BattlePrint(slot0)
end

skinId2bgPrint = function(slot0)
	local slot2
	slot2 = pg.ship_skin_template[slot0].rarity_bg

	if slot2 and slot2 ~= "" then
		return slot2
	end
end

slot0_0.useSkin = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0:getSkinId()

	if slot2 == slot1 then
		return true
	end

	slot3 = ShipSkin.GetChangeSkinGroupId(slot2)
	slot4 = ShipSkin.GetChangeSkinGroupId(slot1)

	if slot3 and slot4 and slot3 == slot4 then
		return true
	end

	return false
end

slot0_0.rarity2bgPrint = function(slot0)
	return shipRarity2bgPrint(slot0:getRarity(), slot0:isBluePrintShip(), slot0:isMetaShip())
end

slot0_0.rarity2bgPrintForGet = function(slot0)
	return skinId2bgPrint(slot0:getSkinId()) or slot0:rarity2bgPrint()
end

slot0_0.getShipBgPrint = function(slot0, slot1)
	local slot3, slot5
	slot2 = slot0:getSkinId()
	slot3 = pg.ship_skin_template[slot2]
	slot5 = slot3

	assert(slot5, "ship_skin_template not exist: " .. slot2)

	slot4 = nil

	if not slot1 and slot3.bg_sp then
		slot5 = slot3.bg_sp

		if slot5 ~= "" then
			slot5 = PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot3.painting, 0)

			if slot5 == 0 then
				slot4 = slot3.bg_sp
			end
		end
	end

	return slot4 and slot4 or slot3.bg and #slot3.bg > 0 and slot3.bg or slot0:rarity2bgPrintForGet()
end

slot0_0.getStar = function(slot0)
	return slot0:getConfig("star")
end

slot0_0.getMaxStar = function(slot0)
	return pg.ship_data_template[slot0.configId].star_max
end

slot0_0.getShipArmor = function(slot0)
	return slot0:getConfig("armor_type")
end

slot0_0.getShipArmorName = function(slot0)
	return ArmorType.Type2Name(slot0:getShipArmor())
end

slot0_0.getGroupId = function(slot0)
	return pg.ship_data_template[slot0.configId].group_type
end

slot0_0.getGroupIdByConfigId = function(slot0)
	return math.floor(slot0 / 10)
end

slot0_0.getShipWords = function(slot0)
	local slot1, slot2
	slot1 = pg.ship_skin_words[slot0]

	if not slot1 then
		warning("找不到ship_skin_words: " .. slot0)

		return
	end

	slot2 = Clone(slot1)

	for slot6, slot7 in pairs(slot2) do
		if type(slot7) == "string" then
			slot2[slot6] = HXSet.hxLan(slot7)
		end
	end

	return slot2, pg.ship_skin_words_extra[slot0]
end

slot0_0.getMainwordsCount = function(slot0)
	local slot1
	slot1 = slot0_0.getShipWords(slot0)

	if not slot1.main or slot1.main == "" then
		slot1 = slot0_0.getShipWords(slot0_0.getOriginalSkinId(slot0))
	end

	return #string.split(slot1.main, "|")
end

slot0_0.getWordsEx = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8, slot9
	slot6 = slot0 and slot0[slot1]
	slot6 = slot6 or nil
	slot7 = false

	if not slot6 or slot6 == "" then
		if slot0 and slot0.id == slot4 then
			return
		end

		if not slot5 then
			return
		end

		slot8, slot9 = slot0_0.getShipWords(slot4)

		if not slot9 then
			return
		end

		slot6 = slot9[slot1]

		if not slot6 then
			return
		end

		slot7 = true
	end

	if type(slot6) == "string" then
		return
	end

	slot3 = slot3 or 0

	for slot11, slot12 in ipairs(slot6) do
		if slot12[1] <= slot3 then
			if slot1 == "main" then
				return string.split(slot12[2], "|")[slot2], slot12[1], slot7
			else
				return slot12[2], slot12[1], slot7
			end
		end
	end
end

slot0_0.getWords = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot16, slot17
	slot5, slot6 = slot0_0.getShipWords(slot0)
	slot7 = slot0_0.getOriginalSkinId(slot0)
	slot8 = math.fmod(slot0, slot7)

	if not slot5 then
		slot5, slot6 = slot0_0.getShipWords(slot7)

		if not slot5 then
			return nil
		end
	end

	slot9 = 0
	slot10 = false
	slot11 = slot5[slot1]

	if not slot11 or slot11 == "" then
		slot10 = true

		if slot5.id == slot7 then
			return nil
		else
			slot5 = slot0_0.getShipWords(slot7)

			if not slot5 then
				return nil
			end

			slot11 = slot5[slot1]

			if not slot11 or slot11 == "" then
				return nil
			end
		end
	end

	slot13 = slot11
	slot12 = string.split(slot13, "|")
	slot13 = slot2 or math.random(#slot12)

	if slot1 == "main" and slot12[slot13] == "nil" then
		slot10 = true
		slot5 = slot0_0.getShipWords(slot7)

		if not slot5 then
			return nil
		end

		slot11 = slot5[slot1]

		if not slot11 or slot11 == "" then
			return nil
		end

		slot12 = string.split(slot11, "|")
	end

	rstEx, cvEx, defaultCoverEx = slot0_0.getWordsEx(slot6, slot1, slot13, slot4, slot7, slot10)
	slot14 = nil
	slot16 = PlayerPrefs.GetInt("CV_LANGUAGE_" .. pg.ship_skin_template[slot0].ship_group) == 2 and slot5.voice_key_2
	slot16 = slot16 or slot5.voice_key

	if slot16 == 0 then
		if not slot10 or rstEx and not defaultCoverEx then
			slot14 = slot0_0.getCVPath(slot7, slot1, slot13, slot8)
		end
	elseif slot16 ~= -2 then
		slot14 = slot0_0.getCVPath(slot7, slot1, slot13)
	end

	slot17 = slot12[slot13]

	if slot17 and (slot3 == nil and PLATFORM_CODE ~= PLATFORM_US or slot3 == true) then
		slot17 = slot17:gsub("%s", " ")
	end

	if rstEx then
		slot14 = slot14 and slot14 .. "_ex" .. cvEx
	end

	return rstEx or slot17, slot14, cvEx
end

slot0_0.getCVKeyID = function(slot0)
	local slot1, slot2, slot3, slot5
	slot1 = Ship.getShipWords(slot0)

	if not slot1 then
		return -1
	end

	slot2 = nil
	slot3 = PlayerPrefs.GetInt("CV_LANGUAGE_" .. pg.ship_skin_template[slot0].ship_group)
	slot2 = slot3 == 2 and slot1.voice_key_2 >= 0 and slot1.voice_key_2 or slot1.voice_key

	if slot2 == 0 or slot2 == -2 then
		slot5 = slot0_0.getShipWords(slot0_0.getOriginalSkinId(slot0))
		slot2 = slot3 == 2 and slot5.voice_key_2 >= 0 and slot5.voice_key_2 or slot5.voice_key
	end

	return slot2
end

slot0_0.getCVPath = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9
	slot2 = slot2 or 1
	slot4 = Ship.getShipWords(slot0)
	slot5 = slot0_0.getOriginalSkinId(slot0)

	if not slot4 then
		slot4 = slot0_0.getShipWords(slot5)

		if not slot4 then
			return
		end
	end

	slot6 = PlayerPrefs.GetInt("CV_LANGUAGE_" .. slot0 / 10)
	slot7 = slot4[slot1]

	if slot1 == "main" then
		slot7 = string.split(slot7, "|")[slot2]
		slot1 = slot1 .. slot2
	end

	if slot1 == "skill" or string.find(slot1, "link") then
		if slot4.voice_key == 0 then
			slot4 = slot0_0.getShipWords(slot5)
		end
	elseif not slot7 or slot7 == "" or slot7 == "nil" then
		slot4 = slot0_0.getShipWords(slot5)
	end

	slot8 = nil
	slot9 = slot6 == 2 and slot4.voice_key_2
	slot9 = slot9 or slot4.voice_key

	if slot9 ~= -1 and pg.character_voice[slot1] then
		slot8 = pg.character_voice[slot1].resource_key

		if slot8 then
			slot8 = "event:/cv/" .. slot9 .. "/" .. slot8

			if slot3 then
				slot8 = slot8 .. "_" .. slot3
			end
		end
	end

	return slot8
end

slot0_0.getCVCalibrate = function(slot0, slot1, slot2)
	local slot3
	slot3 = pg.ship_skin_template[slot0]

	if not slot3 then
		return 0
	end

	if slot1 == "main" then
		slot1 = slot1 .. "_" .. slot2
	end

	return slot3.l2d_voice_calibrate[slot1]
end

slot0_0.getL2dSoundEffect = function(slot0, slot1, slot2)
	local slot3
	slot3 = pg.ship_skin_template[slot0]

	if not slot3 then
		return 0
	end

	if slot1 == "main" then
		slot1 = slot1 .. "_" .. slot2
	end

	return slot3.l2d_se[slot1]
end

slot0_0.getOriginalSkinId = function(slot0)
	return ShipGroup.getDefaultSkin(pg.ship_skin_template[slot0].ship_group).id
end

slot0_0.getTransformShipId = function(slot0)
	local slot2
	slot2 = pg.ship_data_trans[pg.ship_data_template[slot0].group_type]

	if slot2 then
		for slot6, slot7 in ipairs(slot2.transform_list) do
			for slot11, slot12 in ipairs(slot7) do
				for slot17, slot18 in ipairs(pg.transform_data_template[slot12[2]].ship_id) do
					if slot18[1] == slot0 then
						return slot18[2]
					end
				end
			end
		end
	end
end

slot0_0.getAircraftCount = function(slot0)
	local slot3, slot9
	slot1 = slot0:getConfigTable().base_list
	slot2 = slot0:getConfigTable().default_equip_list
	slot3 = {}

	for slot7 = 1, 3 do
		slot9 = Equipment.getConfigData(slot0:getEquip(slot7) and slot0:getEquip(slot7).configId or slot2[slot7]).type

		if table.contains(EquipType.AirDomainEquip, slot9) then
			slot3[slot9] = defaultValue(slot3[slot9], 0) + slot1[slot7]
		end
	end

	return slot3
end

slot0_0.getShipType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.getEnergy = function(slot0)
	return slot0.energy
end

slot0_0.getEnergeConfig = function(slot0)
	local slot1, slot7
	slot1 = slot0:getEnergy()

	for slot5, slot6 in ipairs(pg.energy_template.all) do
		slot7 = pg.energy_template[slot6]

		if type(slot6) == "number" and slot7.lower_bound <= slot1 and slot1 <= slot7.upper_bound then
			return slot7
		end
	end

	assert(false, "疲劳配置不存在：" .. slot0.energy)
end

slot0_0.isLowEnergy = function(slot0)
	return slot0:getEnergeConfig().id < 3
end

slot0_0.getEnergyPrint = function(slot0)
	slot1 = slot0:getEnergeConfig()

	return slot1.icon, slot1.desc
end

slot0_0.getIntimacy = function(slot0)
	return slot0.intimacy or 0
end

slot0_0.getCVIntimacy = function(slot0)
	return slot0:getIntimacy() / 100 + (slot0.propose and 1000 or 0)
end

slot0_0.getIntimacyMax = function(slot0)
	if slot0.propose then
		return 200
	else
		return slot0:GetNoProposeIntimacyMax()
	end
end

slot0_0.GetNoProposeIntimacyMax = function(slot0)
	return 100
end

slot0_0.getIntimacyIcon = function(slot0)
	local slot1, slot2
	slot1 = pg.intimacy_template[slot0:getIntimacyLevel()]
	slot2 = ""

	if slot0:isMetaShip() then
		slot2 = "_meta"
	elseif slot0:IsXIdol() then
		slot2 = "_imas"
	end

	if not slot0.propose and slot0:getIntimacyMax() <= math.floor(slot0:getIntimacy() / 100) then
		return slot1.icon .. slot2, "heart" .. slot2
	else
		return slot1.icon .. slot2
	end
end

slot0_0.getIntimacyDetail = function(slot0)
	return slot0:getIntimacyMax(), math.floor(slot0:getIntimacy() / 100)
end

slot0_0.getIntimacyInfo = function(slot0)
	slot1 = pg.intimacy_template[slot0:getIntimacyLevel()]

	return slot1.icon, slot1.desc
end

slot0_0.getIntimacyLevel = function(slot0)
	local slot7
	slot1 = 0

	for slot5, slot6 in pairs(pg.intimacy_template.all) do
		slot7 = pg.intimacy_template[slot6]

		if type(slot6) == "number" and slot7.lower_bound <= slot0:getIntimacy() and slot0:getIntimacy() <= slot7.upper_bound then
			slot1 = slot6

			break
		end
	end

	if slot1 < slot0.INTIMACY_PROPOSE and slot0.propose then
		slot1 = slot0.INTIMACY_PROPOSE
	end

	return slot1
end

slot0_0.getBluePrint = function(slot0)
	local slot2
	slot1 = ShipBluePrint.New({
		id = slot0.groupId
	})
	slot2 = slot0.strengthList[1]
	slot2 = slot2 or {
		exp = 0,
		level = 0
	}

	slot1:updateInfo({
		blue_print_level = slot2.level,
		exp = slot2.exp
	})

	return slot1
end

slot0_0.getBaseList = function(slot0)
	if slot0:isBluePrintShip() then
		slot1 = slot0:getBluePrint()

		assert(slot1, "blueprint can not be nil" .. slot0.configId)

		return slot1:getBaseList(slot0)
	else
		return slot0:getConfig("base_list")
	end
end

slot0_0.getPreLoadCount = function(slot0)
	if slot0:isBluePrintShip() then
		return slot0:getBluePrint():getPreLoadCount(slot0)
	else
		return slot0:getConfig("preload_count")
	end
end

slot0_0.getNation = function(slot0)
	return slot0:getConfig("nationality")
end

slot0_0.getPaintingName = function(slot0)
	slot1 = pg.ship_data_statistics[slot0].skin_id
	slot2 = pg.ship_skin_template[slot1]

	assert(slot2, "ship_skin_template not exist: " .. slot0 .. " " .. slot1)

	return slot2.painting
end

slot0_0.getName = function(slot0)
	if slot0.propose and SettingsConst.GetConfigSettingsActivate(SettingsConst.DisplayCustomShipName) then
		return slot0.name
	end

	if slot0:isRemoulded() then
		return pg.ship_skin_template[slot0:getRemouldSkinId()].name
	end

	return pg.ship_data_statistics[slot0.configId].name
end

slot0_0.GetDefaultName = function(slot0)
	if slot0:isRemoulded() then
		return pg.ship_skin_template[slot0:getRemouldSkinId()].name
	else
		return pg.ship_data_statistics[slot0.configId].name
	end
end

slot0_0.getShipName = function(slot0)
	return pg.ship_data_statistics[slot0].name
end

slot0_0.getBreakOutLevel = function(slot0)
	assert(slot0, "必须存在配置id")
	assert(pg.ship_data_statistics[slot0], "必须存在配置" .. slot0)

	return pg.ship_data_statistics[slot0].star
end

slot0_0.Ctor = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot0.id = slot1.id
	slot0.configId = slot1.template_id or slot1.configId
	slot0.level = slot1.level
	slot0.exp = slot1.exp
	slot0.energy = slot1.energy
	slot0.lockState = slot1.is_locked
	slot0.intimacy = slot1.intimacy
	slot0.propose = slot1.propose and slot1.propose > 0
	slot0.proposeTime = slot1.propose

	if slot0.intimacy and slot0.intimacy > 10000 and not slot0.propose then
		slot0.intimacy = 10000
	end

	slot0.renameTime = slot1.change_name_timestamp

	if slot1.name and slot1.name ~= "" then
		slot0.name = slot1.name
	else
		assert(pg.ship_data_statistics[slot0.configId], "必须存在配置" .. slot0.configId)

		slot0.name = pg.ship_data_statistics[slot0.configId].name
	end

	slot0.groupId = pg.ship_data_template[slot0.configId].group_type
	slot0.bluePrintFlag = pg.ship_data_group[pg.ship_data_group.get_id_list_by_group_type[slot0.groupId][1]].handbook_type == 2
	slot0.strengthList = {}
	slot3 = ipairs
	slot4 = slot1.strength_list or {}

	for slot6, slot7 in slot3(slot4) do
		if not slot0:isBluePrintShip() then
			slot0.strengthList[ShipModAttr.ID_TO_ATTR[slot7.id]] = slot7.exp
		else
			table.insert(slot0.strengthList, {
				level = slot7.id,
				exp = slot7.exp
			})
		end
	end

	slot0.equipmentSkins = {}
	slot0.equipments = {}

	if slot1.equip_info_list then
		slot3 = ipairs
		slot4 = slot1.equip_info_list or {}

		for slot6, slot7 in slot3(slot4) do
			slot0.equipments[slot6] = slot7.id > 0 and Equipment.New({
				count = 1,
				id = slot7.id,
				config_id = slot7.id,
				skinId = slot7.skinId
			}) or false
			slot0.equipmentSkins[slot6] = slot7.skinId > 0 and slot7.skinId or 0

			slot0:reletiveEquipSkin(slot6)
		end
	end

	slot0.spWeapon = nil

	if slot1.spweapon then
		slot0:UpdateSpWeapon(SpWeapon.CreateByNet(slot1.spweapon))
	end

	slot0.skills = {}
	slot3 = ipairs
	slot4 = slot1.skill_id_list or {}

	for slot6, slot7 in slot3(slot4) do
		slot0:updateSkill(slot7)
	end

	slot0.star = slot0:getConfig("rarity")
	slot0.transforms = {}
	slot3 = ipairs
	slot4 = slot1.transform_list or {}

	for slot6, slot7 in slot3(slot4) do
		slot0.transforms[slot7.id] = {
			id = slot7.id,
			level = slot7.level
		}
	end

	slot0.createTime = slot1.create_time or 0
	slot3 = getProxy(CollectionProxy)
	slot0.virgin = slot3 and slot3.shipGroups[slot0.groupId] == nil
	slot5 = table.indexof({
		pg.gameset.test_ship_config_1.key_value,
		pg.gameset.test_ship_config_2.key_value,
		pg.gameset.test_ship_config_3.key_value
	}, slot0.configId)

	if slot5 == 1 then
		slot0.testShip = {
			2,
			3,
			4
		}
	elseif slot5 == 2 then
		slot0.testShip = {
			5
		}
	elseif slot5 == 3 then
		slot0.testShip = {
			6
		}
	else
		slot0.testShip = nil
	end

	slot0.maxIntimacy = pg.intimacy_template[#pg.intimacy_template.all].upper_bound
	slot6 = 0

	if not HXSet.isHxSkin() then
		slot6 = slot1.skin_id or 0
	end

	slot0.phantomDic = {}

	slot0:updateSkinId(slot6, 0)

	slot7 = ipairs
	slot8 = slot1.skin_shadow_list or {}

	for slot10, slot11 in slot7(slot8) do
		slot0:updateSkinId(slot11.value, slot11.key)
	end

	slot0.noChangeSkin = slot1.noChangeSkin or false
	slot0.phantomRandomFlag = {}
	slot7 = ipairs
	slot8 = slot1.char_random_flag or {}

	for slot10, slot11 in slot7(slot8) do
		slot0:updateRandomFlag(1, slot11)
	end

	if slot1.name and slot1.name ~= "" then
		slot0.name = slot1.name
	elseif slot0:isRemoulded() then
		slot0.name = pg.ship_skin_template[slot0:getRemouldSkinId()].name
	else
		slot0.name = pg.ship_data_statistics[slot0.configId].name
	end

	slot0.maxLevel = slot1.max_level
	slot0.proficiency = slot1.proficiency or 0
	slot0.preferenceTag = slot1.common_flag
	slot0.hpRant = 10000
	slot0.strategies = {}
	slot0.triggers = {}
	slot0.commanderId = slot1.commanderid or 0
	slot0.activityNpc = slot1.activity_npc or 0

	if slot0_0.isMetaShipByConfigID(slot0.configId) then
		slot0.metaCharacter = MetaCharacter.New({
			id = MetaCharacterConst.GetMetaShipGroupIDByConfigID(slot0.configId),
			repair_attr_info = slot1.meta_repair_list
		}, slot0)
	end
end

slot0_0.isMetaShipByConfigID = function(slot0)
	local slot1
	slot1 = pg.ship_meta_breakout.all
	slot3 = false

	if slot1[1] <= slot0 then
		for slot7, slot8 in ipairs(slot1) do
			if slot0 == slot8 then
				slot3 = true

				break
			end
		end
	end

	return slot3
end

slot0_0.isMetaShip = function(slot0)
	return slot0.metaCharacter ~= nil
end

slot0_0.getMetaCharacter = function(slot0)
	return slot0.metaCharacter
end

slot0_0.unlockActivityNpc = function(slot0, slot1)
	slot0.activityNpc = slot1
end

slot0_0.isActivityNpc = function(slot0)
	return slot0.activityNpc > 0
end

slot0_0.getActiveEquipments = function(slot0)
	local slot1, slot6, slot11
	slot1 = Clone(slot0.equipments)

	for slot5 = #slot1, 1, -1 do
		slot6 = slot1[slot5]

		if slot6 then
			for slot10 = 1, slot5 - 1 do
				slot11 = slot1[slot10]

				if slot11 and slot6:getConfig("equip_limit") ~= 0 and slot11:getConfig("equip_limit") == slot6:getConfig("equip_limit") then
					slot1[slot5] = false
				end
			end
		end
	end

	return slot1
end

slot0_0.getAllEquipments = function(slot0)
	return slot0.equipments
end

slot0_0.isBluePrintShip = function(slot0)
	return slot0.bluePrintFlag
end

slot0_0.isLightSkin = function(slot0, slot1)
	return ShipSkin.IsLightSkin(slot0:getPhantomSkin(slot1 or 0))
end

slot0_0.getSkinId = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:getPhantomSkin(slot1 or 0)

	if not slot0.noChangeSkin and tobool(slot0.id) and ShipSkin.IsChangeSkin(slot2) then
		slot3 = ShipSkin.GetStoreChangeSkinId(ShipSkin.GetChangeSkinGroupId(slot2), slot0:GetShipPhantomMark())

		if slot3 then
			return slot3
		end
	end

	return slot2
end

slot0_0.RevertAsmrSkin = function(slot0)
	local slot1
	slot1 = slot0:getSkinId()

	if not slot0.noChangeSkin and tobool(slot0.id) and ShipSkin.IsChangeSkin(slot1) then
		slot3 = ShipSkin.GetChangeSkinCustomDataId(slot1, "index") == 1 and true or false

		if (ShipSkin.GetChangeSkinCustomDataId(slot1, "asmr") == 1 and true or false) and not slot3 then
			ShipSkin.SetStoreChangeSkinId(ShipSkin.GetChangeSkinMainId(slot1), slot0:GetShipPhantomMark())
		end
	end
end

slot0_0.getPhantomSkin = function(slot0, slot1)
	if not slot1 or slot1 == 0 then
		return slot0.skinId
	else
		return slot0.phantomDic[slot0.phantomId] or slot0:getConfig("skin_id")
	end
end

slot0_0.updateSkinId = function(slot0, slot1, slot2)
	if not slot1 or slot1 == 0 then
		slot1 = slot0:getConfig("skin_id")
	end

	if slot2 == 0 then
		slot0.skinId = slot1
	else
		slot0.phantomDic[slot2] = slot1
	end
end

slot0_0.getAllShipPhantomMarks = function(slot0)
	local slot1, slot2
	slot1 = getGameset("technology_shadow_num")[1]
	slot2 = {}

	for slot6 = 0, slot1 do
		if slot6 == 0 or slot0.phantomDic[slot6] then
			table.insert(slot2, ShipPhantom.PackMark(slot0.id, slot6))
		end
	end

	return slot2
end

slot0_0.getAllShipPhantom = function(slot0)
	local slot1, slot2
	slot1 = getGameset("technology_shadow_num")[1]
	slot2 = {}

	for slot6 = 0, slot1 do
		if slot6 == 0 or slot0.phantomDic[slot6] then
			table.insert(slot2, ShipPhantom.Create(slot0, slot6))
		end
	end

	return slot2
end

slot0_0.updateRandomFlag = function(slot0, slot1, slot2)
	slot0.phantomRandomFlag[defaultValue(slot2, 0)] = slot1
end

slot0_0.getRandomFlag = function(slot0, slot1)
	return defaultValue(slot0.phantomRandomFlag[slot1 or 0], 0) > 0
end

slot0_0.getRandomFlagShipPhantomMarks = function(slot0)
	local slot1, slot2
	slot1 = getGameset("technology_shadow_num")[1]
	slot2 = {}

	for slot6 = 0, slot1 do
		if defaultValue(slot0.phantomRandomFlag[slot6], 0) > 0 then
			table.insert(slot2, slot0:GetShipPhantomMark(slot6))
		end
	end

	return slot2
end

slot0_0.updateName = function(slot0)
	if slot0.name ~= pg.ship_data_statistics[slot0.configId].name then
		return
	end

	if slot0:isRemoulded() then
		slot0.name = pg.ship_skin_template[slot0:getRemouldSkinId()].name
	else
		slot0.name = pg.ship_data_statistics[slot0.configId].name
	end
end

slot0_0.isRemoulded = function(slot0)
	local slot1, slot12
	if slot0.remoulded then
		return true
	end

	slot1 = pg.ship_data_trans[slot0.groupId]

	if slot1 then
		for slot5, slot6 in ipairs(slot1.transform_list) do
			for slot10, slot11 in ipairs(slot6) do
				slot12 = pg.transform_data_template[slot11[2]]

				if slot12.skin_id ~= 0 and slot0.transforms[slot11[2]] and slot0.transforms[slot11[2]].level == slot12.max_level then
					return true
				end
			end
		end
	end

	return false
end

slot0_0.getRemouldSkinId = function(slot0)
	local slot1
	slot1 = ShipGroup.getModSkin(slot0.groupId)

	if slot1 then
		return slot1.id
	end

	return nil
end

slot0_0.hasEquipmentSkinInPos = function(slot0, slot1)
	local slot2
	slot2 = slot0.equipments[slot1]

	return slot2 and slot2:hasSkin()
end

slot0_0.getPrefab = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0:getSkinId()

	if slot0:hasEquipmentSkinInPos(slot2_0) then
		slot4 = slot7_0[slot0:getEquip(slot2_0):getSkinId()].ship_skin_id

		if slot4 ~= 0 then
			slot2 = slot4 or slot2
		end
	end

	slot3 = pg.ship_skin_template[slot2]

	assert(slot3, "ship_skin_template not exist: " .. slot0.configId .. " " .. slot2)

	if slot3.double_char and slot3.double_char == 1 and slot1 ~= nil then
		slot4 = nil

		if slot1 == 1 then
			return slot3.prefab .. "_L"
		elseif slot1 == 2 then
			return slot3.prefab .. "_R"
		end
	end

	return slot3.prefab
end

slot0_0.IsDoubleSkin = function(slot0)
	local slot2
	slot1 = slot0:getSkinId()
	slot2 = pg.ship_skin_template[slot1]

	assert(slot2, "ship_skin_template not exist: " .. slot0.configId .. " " .. slot1)

	return slot2.double_char and slot2.double_char == 1 or false
end

slot0_0.getAttachmentPrefab = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.equipments) do
		if slot6 and slot6:hasSkinOrbit() then
			slot7 = slot6:getSkinId()
			slot1[slot7] = {
				config = slot7_0[slot7],
				index = slot5
			}
		end
	end

	return slot1
end

slot0_0.getPainting = function(slot0)
	slot1 = slot0:getSkinId()
	slot2 = pg.ship_skin_template[slot1]

	assert(slot2, "ship_skin_template not exist: " .. slot0.configId .. " " .. slot1)

	return slot2.painting
end

slot0_0.GetSkinConfig = function(slot0, slot1)
	slot2 = slot0:getSkinId()
	slot3 = pg.ship_skin_template[slot2]

	assert(slot3, "ship_skin_template not exist: " .. slot0.configId .. " " .. slot2)

	return slot3
end

slot0_0.getRemouldPainting = function(slot0)
	slot1 = slot0:getRemouldSkinId()
	slot2 = pg.ship_skin_template[slot1]

	assert(slot2, "ship_skin_template not exist: " .. slot0.configId .. " " .. slot1)

	return slot2.painting
end

slot0_0.isTestShip = function(slot0)
	return slot0.testShip
end

slot0_0.canUseTestShip = function(slot0, slot1)
	assert(slot0.testShip, "ship is not TestShip")

	return table.contains(slot0.testShip, slot1)
end

slot0_0.updateEquip = function(slot0_1, slot1_1, slot2)
	local slot3, slot4
	assert(slot2 == nil or slot2.count == 1)

	slot3 = slot0_1.equipments[slot1_1]
	slot0_1.equipments[slot1_1] = slot2 and Clone(slot2) or false

	slot4 = function(slot0)
		slot0 = CreateShell(slot0)
		slot0.shipId = slot0_1.id
		slot0.shipPos = slot1_1

		return slot0
	end

	if slot3 then
		getProxy(EquipmentProxy):OnShipEquipsRemove(slot3, slot0_1.id, slot1_1)
		slot3:setSkinId(0)
		pg.m02:sendNotification(BayProxy.SHIP_EQUIPMENT_REMOVED, slot4(slot3))
	end

	if slot2 then
		getProxy(EquipmentProxy):OnShipEquipsAdd(slot2, slot0_1.id, slot1_1)
		slot0_1:reletiveEquipSkin(slot1_1)
		pg.m02:sendNotification(BayProxy.SHIP_EQUIPMENT_ADDED, slot4(slot2))
	end
end

slot0_0.reletiveEquipSkin = function(slot0, slot1)
	if slot0.equipments[slot1] and slot0.equipmentSkins[slot1] ~= 0 then
		if table.contains(pg.equip_skin_template[slot0.equipmentSkins[slot1]].equip_type, slot0.equipments[slot1]:getType()) then
			slot0.equipments[slot1]:setSkinId(slot0.equipmentSkins[slot1])
		else
			slot0.equipments[slot1]:setSkinId(0)
		end
	elseif slot0.equipments[slot1] then
		slot0.equipments[slot1]:setSkinId(0)
	end
end

slot0_0.updateEquipmentSkin = function(slot0, slot1, slot2)
	local slot4, slot5, slot6
	if not slot1 then
		return
	end

	if slot2 and slot2 > 0 then
		slot4 = pg.equip_skin_template[slot2].equip_type
		slot5 = false

		for slot9, slot10 in ipairs(slot0:getSkinTypes(slot1)) do
			for slot14, slot15 in ipairs(slot4) do
				if slot10 == slot15 then
					slot5 = true

					break
				end
			end
		end

		if not slot5 then
			assert(slot5, "部位" .. slot1 .. " 无法穿戴皮肤 " .. slot2)

			return
		end

		slot6 = slot0.equipments[slot1] and slot0.equipments[slot1]:getType()
		slot6 = slot6 or false
		slot0.equipmentSkins[slot1] = slot2

		if slot6 and table.contains(slot4, slot6) then
			slot0.equipments[slot1]:setSkinId(slot0.equipmentSkins[slot1])
		elseif slot6 and not table.contains(slot4, slot6) then
			slot0.equipments[slot1]:setSkinId(0)
		end
	else
		slot0.equipmentSkins[slot1] = 0

		if slot0.equipments[slot1] then
			slot0.equipments[slot1]:setSkinId(0)
		end
	end
end

slot0_0.getEquip = function(slot0, slot1)
	return Clone(slot0.equipments[slot1])
end

slot0_0.getEquipSkins = function(slot0)
	return Clone(slot0.equipmentSkins)
end

slot0_0.getEquipSkin = function(slot0, slot1)
	return slot0.equipmentSkins[slot1]
end

slot0_0.getCanEquipSkin = function(slot0, slot1)
	local slot2
	slot2 = slot0:getSkinTypes(slot1)

	if slot2 and #slot2 then
		for slot6, slot7 in ipairs(slot2) do
			if pg.equip_data_by_type[slot7].equip_skin == 1 then
				return true
			end
		end
	end

	return false
end

slot0_0.checkCanEquipSkin = function(slot0, slot1, slot2)
	if not slot1 or not slot2 then
		return
	end

	slot4 = pg.equip_skin_template[slot2].equip_type

	for slot8, slot9 in ipairs(slot0:getSkinTypes(slot1)) do
		if table.contains(slot4, slot9) then
			return true
		end
	end

	return false
end

slot0_0.getSkinTypes = function(slot0, slot1)
	local slot3
	slot3 = "equip_" .. slot1

	return pg.ship_data_template[slot0.configId][slot3] or {}
end

slot0_0.addSkillExp = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = slot0.skills[slot1]
	slot3 = slot3 or {
		exp = 0,
		level = 1,
		id = slot1
	}
	slot4 = slot3.level and slot3.level
	slot4 = slot4 or 1
	slot5 = pg.skill_need_exp.all[#pg.skill_need_exp.all]

	if slot4 == slot5 then
		return
	end

	slot6 = slot3.exp and slot2 + slot3.exp
	slot6 = slot6 or 0 + slot2

	while pg.skill_need_exp[slot4].exp <= slot6 do
		slot6 = slot6 - pg.skill_need_exp[slot4].exp
		slot4 = slot4 + 1

		if slot4 == slot5 then
			slot6 = 0

			break
		end
	end

	slot0:updateSkill({
		id = slot3.id,
		level = slot4,
		exp = slot6
	})
end

slot0_0.upSkillLevelForMeta = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot0.skills[slot1]
	slot2 = slot2 or {
		exp = 0,
		level = 0,
		id = slot1
	}
	slot4 = slot2.level

	if not slot0:isSkillLevelMax(slot1) then
		slot4 = slot4 + 1
	end

	slot0:updateSkill({
		exp = 0,
		id = slot2.id,
		level = slot4
	})
end

slot0_0.getMetaSkillLevelBySkillID = function(slot0, slot1)
	return (slot0.skills[slot1] or {
		exp = 0,
		level = 0,
		id = slot1
	}).level
end

slot0_0.isSkillLevelMax = function(slot0, slot1)
	local slot2
	slot2 = slot0.skills[slot1]
	slot2 = slot2 or {
		exp = 0,
		level = 1,
		id = slot1
	}

	return pg.skill_data_template[slot1].max_level <= (slot2.level and slot2.level or 1)
end

slot0_0.isAllMetaSkillLevelMax = function(slot0)
	slot1 = true

	for slot6, slot7 in ipairs(MetaCharacterConst.getTacticsSkillIDListByShipConfigID(slot0.configId)) do
		if not slot0:isSkillLevelMax(slot7) then
			slot1 = false

			break
		end
	end

	return slot1
end

slot0_0.isAllMetaSkillLock = function(slot0)
	slot2 = true

	for slot6, slot7 in ipairs(MetaCharacterConst.getTacticsSkillIDListByShipConfigID(slot0.configId)) do
		if slot0:getMetaSkillLevelBySkillID(slot7) > 0 then
			slot2 = false

			break
		end
	end

	return slot2
end

slot0_0.bindConfigTable = function(slot0)
	return pg.ship_data_statistics
end

slot0_0.isAvaiable = function(slot0)
	return true
end

slot0_0.PROPERTIES = {
	AttributeType.Durability,
	AttributeType.Cannon,
	AttributeType.Torpedo,
	AttributeType.AntiAircraft,
	AttributeType.Air,
	AttributeType.Reload,
	AttributeType.Armor,
	AttributeType.Hit,
	AttributeType.Dodge,
	AttributeType.Speed,
	AttributeType.Luck,
	AttributeType.AntiSub
}
slot0_0.PROPERTIES_ENHANCEMENT = {
	AttributeType.Durability,
	AttributeType.Cannon,
	AttributeType.Torpedo,
	AttributeType.AntiAircraft,
	AttributeType.Air,
	AttributeType.Reload,
	AttributeType.Hit,
	AttributeType.Dodge,
	AttributeType.Speed,
	AttributeType.Luck,
	AttributeType.AntiSub
}
slot0_0.DIVE_PROPERTIES = {
	AttributeType.OxyMax,
	AttributeType.OxyCost,
	AttributeType.OxyRecovery,
	AttributeType.OxyRecoveryBench,
	AttributeType.OxyRecoverySurface,
	AttributeType.OxyAttackDuration,
	AttributeType.OxyRaidDistance
}
slot0_0.SONAR_PROPERTIES = {
	AttributeType.SonarRange
}

slot0_0.intimacyAdditions = function(slot0, slot1)
	slot2 = pg.intimacy_template[slot0:getIntimacyLevel()].attr_bonus * 0.0001

	for slot6, slot7 in pairs(slot1) do
		if slot6 == AttributeType.Durability or slot6 == AttributeType.Cannon or slot6 == AttributeType.Torpedo or slot6 == AttributeType.AntiAircraft or slot6 == AttributeType.AntiSub or slot6 == AttributeType.Air or slot6 == AttributeType.Reload or slot6 == AttributeType.Hit or slot6 == AttributeType.Dodge then
			slot1[slot6] = slot1[slot6] * (slot2 + 1)
		end
	end
end

slot0_0.getShipProperties = function(slot0)
	local slot1, slot2, slot3, slot9, slot14
	slot1 = slot0:getBaseProperties()

	if slot0:isBluePrintShip() then
		slot2 = slot0:getBluePrint()

		assert(slot2, "blueprint can not be nil" .. slot0.configId)

		for slot7, slot8 in pairs(slot2:getTotalAdditions()) do
			slot1[slot7] = slot1[slot7] + calcFloor(slot8)
		end

		slot0:intimacyAdditions(slot1)
	elseif slot0:isMetaShip() then
		assert(slot0.metaCharacter)

		for slot5, slot6 in pairs(slot1) do
			slot1[slot5] = slot1[slot5] + slot0.metaCharacter:getAttrAddition(slot5)
		end

		slot0:intimacyAdditions(slot1)
	else
		slot3 = slot5_0[pg.ship_data_template[slot0.configId].strengthen_id]

		for slot7, slot8 in pairs(slot0.strengthList) do
			slot9 = ShipModAttr.ATTR_TO_INDEX[slot7]
			slot1[slot7] = slot1[slot7] + calcFloor(math.min(slot8, slot3.durability[slot9] * slot3.level_exp[slot9]) / math.max(slot0:getModExpRatio(slot7), 1))
		end

		slot0:intimacyAdditions(slot1)

		for slot7, slot8 in pairs(slot0.transforms) do
			slot9 = pg.transform_data_template[slot8.id].effect

			for slot13 = 1, slot8.level do
				slot14 = slot9[slot13]
				slot14 = slot14 or {}

				for slot18, slot19 in pairs(slot1) do
					if slot14[slot18] then
						slot1[slot18] = slot1[slot18] + slot14[slot18]
					end
				end
			end
		end
	end

	return slot1
end

slot0_0.getTechNationAddition = function(slot0, slot1)
	local slot3
	slot2 = getProxy(TechnologyNationProxy)
	slot3 = slot0:getConfig("type")

	if slot3 == ShipType.DaoQuV or slot3 == ShipType.DaoQuM then
		slot3 = ShipType.QuZhu
	end

	return slot2:getShipAddition(slot3, slot1)
end

slot0_0.getTechNationMaxAddition = function(slot0, slot1)
	return getProxy(TechnologyNationProxy):getShipMaxAddition(slot0:getConfig("type"), slot1)
end

slot0_0.getEquipProficiencyByPos = function(slot0, slot1)
	return slot0:getEquipProficiencyList()[slot1]
end

slot0_0.getEquipProficiencyList = function(slot0)
	local slot2, slot8, slot19
	slot2 = Clone(slot0:getConfigTable().equipment_proficiency)

	if slot0:isBluePrintShip() then
		slot3 = slot0:getBluePrint()

		assert(slot3, "blueprint can not be nil >>>" .. slot0.groupId)

		slot2 = slot3:getEquipProficiencyList(slot0)
	else
		for slot6, slot7 in ipairs(slot2) do
			slot8 = 0

			for slot12, slot13 in pairs(slot0.transforms) do
				slot14 = pg.transform_data_template[slot13.id].effect

				for slot18 = 1, slot13.level do
					slot19 = slot14[slot18]
					slot19 = slot19 or {}

					if slot19["equipment_proficiency_" .. slot6] then
						slot8 = slot8 + slot19["equipment_proficiency_" .. slot6]
					end
				end
			end

			slot2[slot6] = slot7 + slot8
		end
	end

	return slot2
end

slot0_0.getBaseProperties = function(slot0)
	local slot1, slot2, slot3, slot7
	slot1 = slot0:getConfigTable()

	assert(slot1, "配置表没有这艘船" .. slot0.configId)

	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(slot0_0.PROPERTIES) do
		slot2[slot8] = slot0:getGrowthForAttr(slot8)
		slot3[slot8] = slot2[slot8]
	end

	slot7 = "lock"

	for slot7, slot8 in ipairs(slot0:getConfig(slot7)) do
		slot3[slot8] = slot2[slot8]
	end

	for slot7, slot8 in ipairs(slot0_0.DIVE_PROPERTIES) do
		slot3[slot8] = slot1[slot8]
	end

	for slot7, slot8 in ipairs(slot0_0.SONAR_PROPERTIES) do
		slot3[slot8] = 0
	end

	return slot3
end

slot0_0.getGrowthForAttr = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0:getConfigTable()
	slot3 = table.indexof(slot0_0.PROPERTIES, slot1)
	slot4 = pg.gameset.extra_attr_level_limit.key_value
	slot5 = slot2.attrs[slot3] + (slot0.level - 1) * slot2.attrs_growth[slot3] / 1000

	if slot4 < slot0.level then
		slot5 = slot5 + (slot0.level - slot4) * slot2.attrs_growth_extra[slot3] / 1000
	end

	return slot5
end

slot0_0.isMaxStar = function(slot0)
	return slot0:getMaxStar() <= slot0:getStar()
end

slot0_0.IsMaxStarByTmpID = function(slot0)
	slot1 = pg.ship_data_template[slot0]

	return slot1.star_max <= slot1.star
end

slot0_0.IsSpweaponUnlock = function(slot0)
	if not slot0:CanAccumulateExp() then
		return false, "spweapon_tip_locked"
	else
		return true
	end
end

slot0_0.getModProperties = function(slot0, slot1)
	return slot0.strengthList[slot1] or 0
end

slot0_0.addModAttrExp = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot0:getModAttrTopLimit(slot1)

	if slot3 == 0 then
		return
	end

	slot4 = slot0:getModExpRatio(slot1)
	slot5 = slot0:getModProperties(slot1)

	if slot5 + slot2 > slot3 * slot4 then
		slot0.strengthList[slot1] = slot3 * slot4
	else
		slot0.strengthList[slot1] = slot5 + slot2
	end
end

slot0_0.getNeedModExp = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in pairs(ShipModAttr.ID_TO_ATTR) do
		slot7 = slot0:getModAttrTopLimit(slot6)

		if slot7 == 0 then
			slot1[slot6] = 0
		else
			slot1[slot6] = slot7 * slot0:getModExpRatio(slot6) - slot0:getModProperties(slot6)
		end
	end

	return slot1
end

slot0_0.attrVertify = function(slot0)
	if not BayProxy.checkShiplevelVertify(slot0) then
		return false
	end

	for slot4, slot5 in ipairs(slot0.equipments) do
		if slot5 and not slot5:vertify() then
			return false
		end
	end

	return true
end

slot0_0.getEquipmentProperties = function(slot0_1)
	local slot2, slot11, slot12, slot1_1
	slot1_1 = {}
	slot2 = {}

	for slot6, slot7 in ipairs(slot0_0.PROPERTIES) do
		slot1_1[slot7] = 0
	end

	for slot6, slot7 in ipairs(slot0_0.DIVE_PROPERTIES) do
		slot1_1[slot7] = 0
	end

	for slot6, slot7 in ipairs(slot0_0.SONAR_PROPERTIES) do
		slot1_1[slot7] = 0
	end

	for slot6, slot7 in ipairs(slot0_0.PROPERTIES_ENHANCEMENT) do
		slot2[slot7] = 0
	end

	slot1_1[AttributeType.AirDominate] = 0
	slot1_1[AttributeType.AntiSiren] = 0

	for slot7, slot8 in ipairs(slot0_1:getActiveEquipments()) do
		if slot8 then
			for slot13, slot14 in ipairs(slot8:GetAttributes()) do
				if slot14 and slot1_1[slot14.type] then
					slot1_1[slot14.type] = slot1_1[slot14.type] + slot14.value
				end
			end

			for slot14, slot15 in pairs(slot8:GetPropertyRate()) do
				slot2[slot14] = math.max(slot2[slot14], slot15)
			end

			slot11 = slot8:GetSonarProperty()

			if slot11 then
				for slot15, slot16 in pairs(slot11) do
					slot1_1[slot15] = slot1_1[slot15] + slot16
				end
			end

			slot12 = slot8:GetAntiSirenPower()

			if slot12 then
				slot1_1[AttributeType.AntiSiren] = slot1_1[AttributeType.AntiSiren] + slot12 / 10000
			end
		end
	end

	(function ()
		local slot0
		slot0 = slot0_1:GetSpWeapon()

		if not slot0 then
			return
		end

		for slot5, slot6 in ipairs(slot0:GetPropertiesInfo().attrs) do
			if slot6 and slot1_1[slot6.type] then
				slot1_1[slot6.type] = slot1_1[slot6.type] + slot6.value
			end
		end
	end)()

	for slot8, slot9 in pairs(slot2) do
		slot2[slot8] = slot9 + 1
	end

	return slot1_1, slot2
end

slot0_0.getSkillEffects = function(slot0)
	local slot1_1
	slot1_1 = slot0:getShipSkillEffects()

	_.each(slot0:getEquipmentSkillEffects(), function (slot0)
		table.insert(slot1_1, slot0)
	end)

	return slot1_1
end

slot0_0.getShipSkillEffects = function(slot0)
	local slot1
	slot1 = {}

	for slot6, slot7 in ipairs(slot0:getSkillList()) do
		slot0:FilterActiveSkill(slot1, pg.buffCfg["buff_" .. slot0:RemapSkillId(slot7, true)], slot0.skills[slot7])
	end

	return slot1
end

slot0_0.getEquipmentSkillEffects = function(slot0_1)
	local slot8, slot9, slot1_1
	slot1_1 = {}

	for slot6, slot7 in ipairs(slot0_1:getActiveEquipments()) do
		slot8 = nil
		slot9 = slot7 and slot7:getConfig("skill_id")[1] and slot7:getConfig("skill_id")[1][1]

		if slot9 then
			slot8 = pg.buffCfg["buff_" .. slot9]
		end

		slot0_1:FilterActiveSkill(slot1_1, slot8)
	end

	(function ()
		local slot0, slot1, slot2
		slot0 = slot0_1:GetSpWeapon()
		slot1 = slot0 and slot0:GetEffect()
		slot1 = slot1 or 0
		slot2 = nil

		if slot1 > 0 then
			slot2 = pg.buffCfg["buff_" .. slot1]
		end

		slot0_1:FilterActiveSkill(slot1_1, slot2)
	end)()

	return slot1_1
end

slot0_0.FilterActiveSkill = function(slot0, slot1, slot2, slot3)
	local slot8, slot12
	if not slot2 or not slot2.const_effect_list then
		return
	end

	for slot7 = 1, #slot2.const_effect_list do
		slot8 = slot2.const_effect_list[slot7]
		slot9 = slot8.trigger
		slot10 = slot8.arg_list
		slot11 = 1

		if slot3 then
			slot12 = slot2[slot3.level].const_effect_list

			if slot12 and slot12[slot7] then
				slot9 = slot12[slot7].trigger or slot9
				slot10 = slot12[slot7].arg_list or slot10
			end
		end

		slot12 = true

		for slot16, slot17 in pairs(slot9) do
			if slot0.triggers[slot16] ~= slot17 then
				slot12 = false

				break
			end
		end

		if slot12 then
			table.insert(slot1, {
				type = slot8.type,
				arg_list = slot10,
				level = slot11
			})
		end
	end
end

slot0_0.getEquipmentGearScore = function(slot0)
	local slot1
	slot1 = 0

	for slot6, slot7 in ipairs(slot0:getActiveEquipments()) do
		if slot7 then
			slot1 = slot1 + slot7:GetGearScore()
		end
	end

	return slot1
end

slot0_0.getProperties = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot19, slot20, slot21, slot22, slot23
	slot5 = slot1 or {}
	slot6 = slot0:getConfig("nationality")
	slot7 = slot0:getConfig("type")
	slot8 = slot0:getShipProperties()
	slot9, slot10 = slot0:getEquipmentProperties()
	slot11, slot12, slot13 = nil

	if slot3 and slot0:getFlag("inWorld") then
		slot14 = WorldConst.FetchWorldShip(slot0.id)
		slot11, slot12 = slot14:GetShipBuffProperties()
		slot13 = slot14:GetShipPowerBuffProperties()
	end

	for slot17, slot18 in ipairs(slot0_0.PROPERTIES) do
		slot19 = 0
		slot20 = 0

		for slot24, slot25 in pairs(slot5) do
			slot19 = slot19 + slot25:getAttrRatioAddition(slot18, slot6, slot7) / 100
			slot20 = slot20 + slot25:getAttrValueAddition(slot18, slot6, slot7)
		end

		slot21 = slot19 + (slot10[slot18] or 1)
		slot22 = slot12 and slot12[slot18]
		slot22 = slot22 or 1
		slot23 = slot11 and slot11[slot18]
		slot23 = slot23 or 0

		if slot18 == AttributeType.Speed then
			slot8[slot18] = slot8[slot18] * slot21 * slot22 + slot20 + slot9[slot18] + slot23
		else
			slot8[slot18] = calcFloor(calcFloor(slot8[slot18]) * slot21 * slot22) + slot20 + slot9[slot18] + slot23
		end
	end

	if not slot2 and slot0:isMaxStar() then
		for slot17, slot18 in pairs(slot8) do
			slot8[slot17] = slot8[slot17] + (slot4 and slot0:getTechNationMaxAddition(slot17) or slot0:getTechNationAddition(slot17))
		end
	end

	for slot17, slot18 in ipairs(slot0_0.DIVE_PROPERTIES) do
		slot8[slot18] = slot8[slot18] + slot9[slot18]
	end

	for slot17, slot18 in ipairs(slot0_0.SONAR_PROPERTIES) do
		slot8[slot18] = slot8[slot18] + slot9[slot18]
	end

	if slot3 then
		slot8[AttributeType.AntiSiren] = (slot8[AttributeType.AntiSiren] or 0) + slot9[AttributeType.AntiSiren]
	end

	if slot13 then
		for slot17, slot18 in pairs(slot13) do
			if slot8[slot17] then
				if slot17 == AttributeType.Speed then
					slot8[slot17] = slot8[slot17] * slot18
				else
					slot8[slot17] = math.floor(slot8[slot17] * slot18)
				end
			end
		end
	end

	return slot8
end

slot0_0.getTransGearScore = function(slot0)
	local slot1
	slot1 = 0
	slot2 = pg.transform_data_template

	for slot6, slot7 in pairs(slot0.transforms) do
		for slot11 = 1, slot7.level do
			slot1 = slot1 + (slot2[slot7.id].gear_score[slot11] or 0)
		end
	end

	return slot1
end

slot0_0.getShipCombatPower = function(slot0, slot1)
	slot2 = slot0:getProperties(slot1, nil, nil, true)

	return math.floor(slot2[AttributeType.Durability] / 5 + slot2[AttributeType.Cannon] + slot2[AttributeType.Torpedo] + slot2[AttributeType.AntiAircraft] + slot2[AttributeType.Air] + slot2[AttributeType.AntiSub] + slot2[AttributeType.Reload] + slot2[AttributeType.Hit] * 2 + slot2[AttributeType.Dodge] * 2 + slot2[AttributeType.Speed] + slot0:getEquipmentGearScore() + slot0:getTransGearScore())
end

slot0_0.cosumeEnergy = function(slot0, slot1)
	slot0:setEnergy(math.max(slot0:getEnergy() - slot1, 0))
end

slot0_0.addEnergy = function(slot0, slot1)
	slot0:setEnergy(slot0:getEnergy() + slot1)
end

slot0_0.setEnergy = function(slot0, slot1)
	slot0.energy = slot1
end

slot0_0.setLikability = function(slot0, slot1)
	assert(slot1 >= 0 and slot1 <= slot0.maxIntimacy, "intimacy value invaild" .. slot1)
	slot0:setIntimacy(slot1)
end

slot0_0.addLikability = function(slot0, slot1)
	slot0:setIntimacy(Mathf.Clamp(slot0:getIntimacy() + slot1, 0, slot0.maxIntimacy))
end

slot0_0.setIntimacy = function(slot0, slot1)
	if slot1 > 10000 and not slot0.propose then
		slot1 = 10000
	end

	slot0.intimacy = slot1

	if not slot0:isActivityNpc() then
		getProxy(CollectionProxy).shipGroups[slot0.groupId]:updateMaxIntimacy(slot0:getIntimacy())
	end
end

slot0_0.getLevelExpConfig = function(slot0, slot1)
	local slot2
	if slot0:getConfig("rarity") == ShipRarity.SSR then
		slot2 = Clone(getConfigFromLevel1(slot6_0, slot1 or slot0.level))
		slot2.exp = slot2.exp_ur
		slot2.exp_start = slot2.exp_ur_start
		slot2.exp_interval = slot2.exp_ur_interval
		slot2.exp_end = slot2.exp_ur_end

		return slot2
	else
		return getConfigFromLevel1(slot6_0, slot1 or slot0.level)
	end
end

slot0_0.getExp = function(slot0)
	if slot0.level == slot0:getMaxLevel() and LOCK_FULL_EXP then
		return 0
	end

	return slot0.exp
end

slot0_0.getProficiency = function(slot0)
	return slot0.proficiency
end

slot0_0.addExp = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:getMaxLevel()

	if slot0.level == slot3 then
		if pg.gameset.exp_overflow_max.key_value <= slot0.exp then
			return
		end

		if LOCK_FULL_EXP or not slot2 or not slot0:CanAccumulateExp() then
			slot1 = 0
		end
	end

	slot0.exp = slot0.exp + slot1
	slot4 = false

	while slot0:canLevelUp() do
		slot0.exp = slot0.exp - slot0:getLevelExpConfig().exp_interval
		slot0.level = math.min(slot0.level + 1, slot3)
		slot4 = true
	end

	if slot0.level == slot3 then
		if slot2 and slot0:CanAccumulateExp() then
			slot0.exp = math.min(slot0.exp, pg.gameset.exp_overflow_max.key_value)
		elseif slot4 then
			slot0.exp = 0
		end
	end
end

slot0_0.getMaxLevel = function(slot0)
	return slot0.maxLevel
end

slot0_0.canLevelUp = function(slot0)
	local slot2, slot3
	slot3 = slot0.level
	slot2 = slot0:getMaxLevel() <= slot3

	return slot0:getLevelExpConfig(slot0.level + 1) and slot0:getLevelExpConfig().exp_interval <= slot0.exp and not slot2
end

slot0_0.getConfigMaxLevel = function(slot0)
	return slot6_0.all[#slot6_0.all]
end

slot0_0.isConfigMaxLevel = function(slot0)
	return slot0.level == slot0:getConfigMaxLevel()
end

slot0_0.updateMaxLevel = function(slot0, slot1)
	slot0.maxLevel = math.max(math.min(slot0:getConfigMaxLevel(), slot1), slot0.maxLevel)
end

slot0_0.getNextMaxLevel = function(slot0)
	local slot1
	slot1 = slot0:getConfigMaxLevel()

	for slot6 = slot0:getMaxLevel() + 1, slot1 do
		if slot6_0[slot6].level_limit == 1 then
			return slot6
		end
	end
end

slot0_0.canUpgrade = function(slot0)
	local slot1, slot2, slot3, slot4
	if slot0:isBluePrintShip() then
		return false
	end

	if slot0:isMetaShip() then
		slot1 = slot0:getMetaCharacter()

		if not slot1 then
			return false
		end

		slot2 = slot1:getBreakOutInfo()

		if not slot2:hasNextInfo() then
			return false
		end

		slot3, slot4 = slot2:getLimited()

		if slot0.level < slot3 then
			return false
		end

		return true
	else
		slot1 = slot8_0[slot0.configId]

		assert(slot1, "不存在配置" .. slot0.configId)

		slot2 = not slot0:isMaxStar() and slot1.level <= slot0.level

		return slot2
	end
end

slot0_0.isReachNextMaxLevel = function(slot0)
	return slot0.level == slot0:getMaxLevel() and slot0:CanAccumulateExp() and slot0:getNextMaxLevel() ~= nil
end

slot0_0.isAwakening = function(slot0)
	return slot0:isReachNextMaxLevel() and slot0.level < slot4_0
end

slot0_0.isAwakening2 = function(slot0)
	return slot0:isReachNextMaxLevel() and slot4_0 <= slot0.level
end

slot0_0.notMaxLevelForFilter = function(slot0)
	return slot0.level ~= slot0:getMaxLevel()
end

slot0_0.getNextMaxLevelConsume = function(slot0)
	local slot3
	slot3 = slot6_0[slot0:getMaxLevel()]["need_item_rarity" .. slot0:getConfig("rarity")]

	assert(slot3, "items  can not be nil")

	return _.map(slot3, function (slot0)
		return {
			type = slot0[1],
			id = slot0[2],
			count = slot0[3]
		}
	end)
end

slot0_0.canUpgradeMaxLevel = function(slot0)
	if not slot0:isReachNextMaxLevel() then
		return false, i18n("upgrade_to_next_maxlevel_failed")
	else
		slot1 = getProxy(PlayerProxy):getData()
		slot2 = getProxy(BagProxy)

		for slot7, slot8 in pairs(slot0:getNextMaxLevelConsume()) do
			if slot8.type == DROP_TYPE_RESOURCE then
				if slot1:getResById(slot8.id) < slot8.count then
					return false, i18n("common_no_resource")
				end
			elseif slot8.type == DROP_TYPE_ITEM and slot2:getItemCountById(slot8.id) < slot8.count then
				return false, i18n("common_no_item_1")
			end
		end
	end

	return true
end

slot0_0.CanAccumulateExp = function(slot0)
	return pg.ship_data_template[slot0.configId].can_get_proficency == 1
end

slot0_0.getTotalExp = function(slot0)
	return slot0:getLevelExpConfig().exp_start + slot0.exp
end

slot0_0.getStartBattleExpend = function(slot0)
	if table.contains(ShipType.SubShipType, slot0:getShipType()) then
		return 0
	else
		return pg.ship_data_template[slot0.configId].oil_at_start
	end
end

slot0_0.getEndBattleExpend = function(slot0)
	return math.floor(pg.ship_data_template[slot0.configId].oil_at_end * slot0:getLevelExpConfig().fight_oil_ratio / 10000)
end

slot0_0.getBattleTotalExpend = function(slot0)
	return slot0:getStartBattleExpend() + slot0:getEndBattleExpend()
end

slot0_0.getShipAmmo = function(slot0)
	local slot1, slot8
	slot1 = slot0:getConfig(AttributeType.Ammo)

	for slot5, slot6 in pairs(slot0:getAllSkills()) do
		slot8 = pg.skill_benefit_template[tonumber(slot5 .. string.format("%.2d", slot6.level))]

		if slot8 and slot0:IsBenefitSkillActive(slot8) and (slot8.type == slot0_0.BENEFIT_EQUIP or slot8.type == slot0_0.BENEFIT_SKILL) then
			slot1 = slot1 + defaultValue(slot8.effect[1], 0)
		end
	end

	for slot6, slot7 in ipairs(slot0:getActiveEquipments()) do
		slot8 = slot7 and slot7:getConfig("equip_parameters").ammo

		if slot8 then
			slot1 = slot1 + slot8
		end
	end

	return slot1
end

slot0_0.getHuntingLv = function(slot0)
	local slot1, slot8
	slot1 = slot0:getConfig("huntingrange_level")

	for slot5, slot6 in pairs(slot0:getAllSkills()) do
		slot8 = pg.skill_benefit_template[tonumber(slot5 .. string.format("%.2d", slot6.level))]

		if slot8 and slot0:IsBenefitSkillActive(slot8) and (slot8.type == slot0_0.BENEFIT_EQUIP or slot8.type == slot0_0.BENEFIT_SKILL) then
			slot1 = slot1 + defaultValue(slot8.effect[2], 0)
		end
	end

	for slot6, slot7 in ipairs(slot0:getActiveEquipments()) do
		slot8 = slot7 and slot7:getConfig("equip_parameters").hunting_lv

		if slot8 then
			slot1 = slot1 + slot8
		end
	end

	return math.min(slot1, slot0:getMaxHuntingLv())
end

slot0_0.getMapAuras = function(slot0)
	local slot1, slot8
	slot1 = {}

	for slot5, slot6 in pairs(slot0:getAllSkills()) do
		slot8 = pg.skill_benefit_template[tonumber(slot5 .. string.format("%.2d", slot6.level))]

		if slot8 and slot0:IsBenefitSkillActive(slot8) and slot8.type == slot0_0.BENEFIT_MAP_AURA then
			table.insert(slot1, {
				id = slot8.effect[1],
				level = slot6.level
			})
		end
	end

	return slot1
end

slot0_0.getMapAids = function(slot0)
	local slot1, slot8
	slot1 = {}

	for slot5, slot6 in pairs(slot0:getAllSkills()) do
		slot8 = pg.skill_benefit_template[tonumber(slot5 .. string.format("%.2d", slot6.level))]

		if slot8 and slot0:IsBenefitSkillActive(slot8) and slot8.type == slot0_0.BENEFIT_AID then
			table.insert(slot1, {
				id = slot8.effect[1],
				level = slot6.level
			})
		end
	end

	return slot1
end

slot0_0.BENEFIT_SKILL = 2
slot0_0.BENEFIT_EQUIP = 3
slot0_0.BENEFIT_MAP_AURA = 4
slot0_0.BENEFIT_AID = 5

slot0_0.IsBenefitSkillActive = function(slot0, slot1)
	local slot2, slot3
	slot2 = false

	if slot1.type == slot0_0.BENEFIT_SKILL then
		if not slot1.limit[1] or slot1.limit[1] == slot0.triggers.TeamNumbers then
			slot2 = true
		end
	elseif slot1.type == slot0_0.BENEFIT_EQUIP then
		slot3 = slot1.limit

		for slot8, slot9 in ipairs(slot0:getAllEquipments()) do
			if slot9 and table.contains(slot3, slot9:getConfig("id")) then
				slot2 = true

				break
			end
		end
	elseif slot1.type == slot0_0.BENEFIT_MAP_AURA then
		if slot0.hpRant and slot0.hpRant > 0 then
			return true
		end
	elseif slot1.type == slot0_0.BENEFIT_AID and slot0.hpRant and slot0.hpRant > 0 then
		return true
	end

	return slot2
end

slot0_0.getMaxHuntingLv = function(slot0)
	return #slot0:getConfig("hunting_range")
end

slot0_0.getHuntingRange = function(slot0, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot0:getConfig("hunting_range")
	slot3_1 = Clone(slot2[1])
	slot4 = math.min(slot1 or slot0:getHuntingLv(), slot0:getMaxHuntingLv())

	for slot8 = 2, slot4 do
		_.each(slot2[slot8], function (slot0)
			table.insert(slot3_1, {
				slot0[1],
				slot0[2]
			})
		end)
	end

	return slot3_1
end

slot0_0.getTriggerSkills = function(slot0)
	local slot1_1
	slot1_1 = {}

	_.each(slot0:getSkillEffects(), function (slot0)
		local slot1
		if slot0.type == "AddBuff" and slot0.arg_list and slot0.arg_list.buff_id then
			slot1 = slot0.arg_list.buff_id
			slot1_1[slot1] = {
				id = slot1,
				level = slot0.level
			}
		end
	end)

	return slot1_1
end

slot0_0.GetEquipmentSkills = function(slot0_1)
	local slot8, slot9, slot1_1
	slot1_1 = {}

	for slot6, slot7 in ipairs(slot0_1:getActiveEquipments()) do
		if slot7 and slot7:getConfig("skill_id")[1] then
			slot8, slot9 = unpack(slot7:getConfig("skill_id")[1])
			slot1_1[slot8] = {
				id = slot8,
				level = slot9
			}
		end
	end

	(function ()
		local slot0, slot1
		slot0 = slot0_1:GetSpWeapon()
		slot1 = slot0 and slot0:GetEffect()
		slot1 = slot1 or 0

		if slot1 > 0 then
			slot1_1[slot1] = {
				level = 1,
				id = slot1
			}
		end
	end)()

	return slot1_1
end

slot0_0.getAllSkills = function(slot0)
	local slot1
	slot1 = Clone(slot0.skills)

	for slot5, slot6 in pairs(slot0:GetEquipmentSkills()) do
		slot1[slot5] = slot6
	end

	for slot5, slot6 in pairs(slot0:getTriggerSkills()) do
		slot1[slot5] = slot6
	end

	return slot1
end

slot0_0.isSameKind = function(slot0, slot1)
	return pg.ship_data_template[slot0.configId].group_type == pg.ship_data_template[slot1.configId].group_type
end

slot0_0.GetLockState = function(slot0)
	return slot0.lockState
end

slot0_0.IsLocked = function(slot0)
	return slot0.lockState == slot0_0.LOCK_STATE_LOCK
end

slot0_0.SetLockState = function(slot0, slot1)
	slot0.lockState = slot1
end

slot0_0.GetPreferenceTag = function(slot0)
	return slot0.preferenceTag or 0
end

slot0_0.IsPreferenceTag = function(slot0)
	return slot0:GetPreferenceTag() == slot0_0.PREFERENCE_TAG_COMMON
end

slot0_0.SetPreferenceTag = function(slot0, slot1)
	slot0.preferenceTag = slot1
end

slot0_0.calReturnRes = function(slot0)
	slot1 = pg.ship_data_by_type[slot0:getShipType()]
	slot3 = slot1.distory_resource_oil_ratio

	return slot1.distory_resource_gold_ratio, 0, pg.ship_data_by_star[slot0:getConfig("rarity")].destory_item
end

slot0_0.getRarity = function(slot0)
	local slot1
	slot1 = slot0:getConfig("rarity")

	if slot0:isRemoulded() then
		slot1 = slot1 + 1
	end

	return slot1
end

slot0_0.updateSkill = function(slot0, slot1)
	local slot2
	slot2 = slot1.skill_id
	slot2 = slot2 or slot1.id
	slot0.skills[slot2] = {
		id = slot2,
		level = slot1.skill_lv or slot1.lv or slot1.level,
		exp = slot1.skill_exp or slot1.exp
	}
end

slot0_0.canEquipAtPos = function(slot0, slot1, slot2)
	slot3, slot4 = slot0:isForbiddenAtPos(slot1, slot2)

	if slot3 then
		return false, slot4
	end

	for slot8, slot9 in ipairs(slot0.equipments) do
		if slot9 and slot8 ~= slot2 and slot9:getConfig("equip_limit") ~= 0 and slot1:getConfig("equip_limit") == slot9:getConfig("equip_limit") then
			return false, i18n("ship_equip_same_group_equipment")
		end
	end

	return true
end

slot0_0.isForbiddenAtPos = function(slot0, slot1, slot2)
	slot3 = pg.ship_data_template[slot0.configId]

	assert(slot3, "can not find ship in ship_data_templtae: " .. slot0.configId)

	if not table.contains(slot3["equip_" .. slot2], slot1:getConfig("type")) then
		return true, i18n("common_limit_equip")
	end

	if table.contains(slot1:getConfig("ship_type_forbidden"), slot0:getShipType()) then
		return true, i18n("common_limit_equip")
	end

	return false
end

slot0_0.canEquipCommander = function(slot0, slot1)
	if slot1:getShipType() ~= slot0:getShipType() then
		return false, i18n("commander_type_unmatch")
	end

	return true
end

slot0_0.upgrade = function(slot0)
	local slot1
	slot1 = pg.ship_data_transform[slot0.configId]

	if slot1.trans_id and slot1.trans_id > 0 then
		slot0.configId = slot1.trans_id
		slot0.star = slot0:getConfig("star")
	end
end

slot0_0.getTeamType = function(slot0)
	return ShipType.GetTeamFromShipType(slot0:getShipType())
end

slot0_0.getFleetName = function(slot0)
	return slot1_0[slot0:getTeamType()]
end

slot0_0.getMaxConfigId = function(slot0)
	local slot7
	slot1 = pg.ship_data_template
	slot2 = nil

	for slot6 = 4, 1, -1 do
		slot7 = tonumber(slot0.groupId .. slot6)

		if slot1[slot7] then
			slot2 = slot7

			break
		end
	end

	return slot2
end

slot0_0.getFlag = function(slot0, slot1, slot2)
	return pg.ShipFlagMgr.GetInstance():GetShipFlag(slot0.id, slot1, slot2)
end

slot0_0.hasAnyFlag = function(slot0_1, slot1)
	return _.any(slot1, function (slot0)
		return slot0_1:getFlag(slot0)
	end)
end

slot0_0.isBreakOut = function(slot0)
	return slot0.configId % 10 > 1
end

slot0_0.fateSkillChange = function(slot0, slot1)
	if not slot0.skillChangeList then
		slot0.skillChangeList = slot0:isBluePrintShip() and slot0:getBluePrint():getChangeSkillList() or {}
	end

	for slot5, slot6 in ipairs(slot0.skillChangeList) do
		if slot6[1] == slot1 and slot0.skills[slot6[2]] then
			return slot6[2]
		end
	end

	return slot1
end

slot0_0.RemapSkillId = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0:GetSpWeapon()

	if slot3 then
		if table.contains(pg.ship_data_template[slot0.configId].hide_buff_list, slot1) then
			return slot3:RemapHiddenSkillId(slot1)
		elseif slot2 then
			slot4 = slot3:RemapHiddenSkillId(slot1)

			if slot4 == slot1 then
				slot4 = slot3:RemapSkillId(slot1)
			end

			return slot4
		else
			return slot3:RemapSkillId(slot1)
		end
	end

	return slot1
end

slot0_0.getSkillList = function(slot0)
	local slot3, slot4, slot6, slot7
	slot1 = pg.ship_data_template[slot0.configId]
	slot2 = Clone(slot1.buff_list_display)
	slot3 = Clone(slot1.buff_list)
	slot4 = pg.ship_data_trans[slot0.groupId]
	slot5 = 0

	if slot4 and slot4.skill_id ~= 0 then
		slot6 = slot4.skill_id
		slot7 = pg.transform_data_template[slot6]

		if slot0.transforms[slot6] and slot7.skill_id ~= 0 then
			table.insert(slot3, slot7.skill_id)
		end
	end

	slot6 = {}

	for slot10, slot11 in ipairs(slot2) do
		for slot15, slot16 in ipairs(slot3) do
			if slot11 == slot16 then
				table.insert(slot6, slot0:fateSkillChange(slot11))
			end
		end
	end

	return slot6
end

slot0_0.getModAttrTopLimit = function(slot0, slot1)
	return calcFloor((3 + 7 * math.min(slot0.level, 100) / 100) * pg.ship_data_strengthen[pg.ship_data_template[slot0.configId].strengthen_id].durability[ShipModAttr.ATTR_TO_INDEX[slot1]] * 0.1)
end

slot0_0.leftModAdditionPoint = function(slot0, slot1)
	return math.max(0, slot0:getModAttrTopLimit(slot1) - calcFloor(slot0:getModProperties(slot1) / slot0:getModExpRatio(slot1)))
end

slot0_0.getModAttrBaseMax = function(slot0, slot1)
	if not table.contains(slot0:getConfig("lock"), slot1) then
		return calcFloor(slot0:getShipProperties()[slot1] + slot0:leftModAdditionPoint(slot1))
	else
		return 0
	end
end

slot0_0.getModExpRatio = function(slot0, slot1)
	if not table.contains(slot0:getConfig("lock"), slot1) then
		slot3 = pg.ship_data_template[slot0.configId].strengthen_id

		assert(pg.ship_data_strengthen[slot3], "ship_data_strengthen>>>>>>" .. slot3)

		return math.max(pg.ship_data_strengthen[slot3].level_exp[ShipModAttr.ATTR_TO_INDEX[slot1]], 1)
	else
		return 1
	end
end

slot0_0.inUnlockTip = function(slot0)
	return table.contains(pg.gameset.tip_unlock_shipIds.description[0], slot0)
end

slot0_0.proposeSkinOwned = function(slot0, slot1)
	return slot1 and slot0.propose and slot1.skin_type == ShipSkin.SKIN_TYPE_PROPOSE
end

slot0_0.getProposeSkin = function(slot0)
	return ShipSkin.GetSkinByType(slot0.groupId, ShipSkin.SKIN_TYPE_PROPOSE)
end

slot0_0.getDisplaySkillIds = function(slot0_1)
	return _.map(pg.ship_data_template[slot0_1.configId].buff_list_display, function (slot0)
		return slot0_1:fateSkillChange(slot0)
	end)
end

slot0_0.isFullSkillLevel = function(slot0)
	slot1 = pg.skill_data_template

	for slot5, slot6 in pairs(slot0.skills) do
		if slot1[slot6.id].max_level ~= slot6.level then
			return false
		end
	end

	return true
end

slot0_0.setEquipmentRecord = function(slot0, slot1, slot2)
	PlayerPrefs.SetString("equipment_record" .. "_" .. slot1 .. "_" .. slot0.id, table.concat(_.flatten(slot2), ":"))
	PlayerPrefs.Save()
end

slot0_0.getEquipmentRecord = function(slot0, slot1)
	local slot4
	if not slot0.equipmentRecords then
		slot3 = string.split(PlayerPrefs.GetString("equipment_record" .. "_" .. slot1 .. "_" .. slot0.id) or "", ":")
		slot4 = {}

		for slot8 = 1, 3 do
			slot4[slot8] = _.map(_.slice(slot3, 5 * slot8 - 4, 5), function (slot0)
				return tonumber(slot0)
			end)
		end

		slot0.equipmentRecords = slot4
	end

	return slot0.equipmentRecords
end

slot0_0.SetSpWeaponRecord = function(slot0, slot1, slot2_1)
	PlayerPrefs.SetString("spweapon_record" .. "_" .. slot1 .. "_" .. slot0.id, table.concat(_.map({
		1,
		2,
		3
	}, function (slot0)
		local slot1
		slot1 = slot2_1[slot0]

		if slot1 then
			return (slot1:GetUID() or 0) .. "," .. slot1:GetConfigID()
		else
			return "0,0"
		end
	end), ":"))
	PlayerPrefs.Save()
end

slot0_0.GetSpWeaponRecord = function(slot0, slot1)
	return _.map(string.split(PlayerPrefs.GetString("spweapon_record" .. "_" .. slot1 .. "_" .. slot0.id, ""), ":"), function (slot0)
		local slot3
		slot1 = string.split(slot0, ",")

		assert(slot1)

		slot2 = tonumber(slot1[1])
		slot3 = tonumber(slot1[2])

		if not slot3 or slot3 == 0 then
			return false
		end

		return SpWeapon.New({
			id = slot3
		})
	end)
end

slot0_0.hasEquipEquipmentSkin = function(slot0)
	for slot4, slot5 in ipairs(slot0.equipments) do
		if slot5 and slot5:hasSkin() then
			return true
		end
	end

	return false
end

slot0_0.hasCommander = function(slot0)
	return slot0.commanderId and slot0.commanderId ~= 0
end

slot0_0.getCommander = function(slot0)
	return slot0.commanderId
end

slot0_0.setCommander = function(slot0, slot1)
	slot0.commanderId = slot1
end

slot0_0.getSkillIndex = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0:getSkillList()) do
		if slot1 == slot7 then
			return slot6
		end
	end
end

slot0_0.getTactics = function(slot0)
	return 1, "tactics_attack"
end

slot0_0.IsBgmSkin = function(slot0)
	return table.contains(slot0:GetSkinConfig().tag, ShipSkin.WITH_BGM)
end

slot0_0.GetSkinBgm = function(slot0)
	if slot0:IsBgmSkin() then
		return slot0:GetSkinConfig().bgm
	end
end

slot0_0.isIntensifyMax = function(slot0)
	slot1 = intProperties(slot0:getShipProperties())

	if slot0:isBluePrintShip() then
		return true
	end

	for slot5, slot6 in pairs(ShipModAttr.ID_TO_ATTR) do
		if slot0:getModAttrBaseMax(slot6) ~= slot1[slot6] then
			return false
		end
	end

	return true
end

slot0_0.isRemouldable = function(slot0)
	return not slot0:isTestShip() and not slot0:isBluePrintShip() and pg.ship_data_trans[slot0.groupId]
end

slot0_0.isAllRemouldFinish = function(slot0)
	local slot12
	slot1 = pg.ship_data_trans[slot0.groupId]
	slot5 = slot0.groupId

	assert(slot1, "this ship group without remould config:" .. slot5)

	for slot5, slot6 in ipairs(slot1.transform_list) do
		for slot10, slot11 in ipairs(slot6) do
			slot12 = pg.transform_data_template[slot11[2]]

			if #slot12.edit_trans > 0 then
				-- Nothing
			elseif not slot0.transforms[slot11[2]] or slot0.transforms[slot11[2]].level < slot12.max_level then
				return false
			end
		end
	end

	return true
end

slot0_0.isSpecialFilter = function(slot0)
	slot1 = pg.ship_data_statistics[slot0.configId]
	slot5 = slot0.configId

	assert(slot1, "this ship without statistics:" .. slot5)

	for slot5, slot6 in ipairs(slot1.tag_list) do
		if slot6 == "special" then
			return true
		end
	end

	return false
end

slot0_0.hasAvailiableSkin = function(slot0)
	local slot1, slot4
	slot1 = getProxy(ShipSkinProxy)
	slot3 = slot1:getRawData()
	slot4 = 0

	for slot8, slot9 in ipairs(slot1:GetAllSkinForShip(slot0)) do
		if slot0:proposeSkinOwned(slot9) or slot3[slot9.id] or slot1:hasSkin(slot9.id) then
			slot4 = slot4 + 1
		end
	end

	return slot4 > 0
end

slot0_0.hasProposeSkin = function(slot0)
	local slot1
	slot1 = getProxy(ShipSkinProxy)

	for slot6, slot7 in ipairs(slot1:GetAllSkinForShip(slot0)) do
		if slot7.skin_type == ShipSkin.SKIN_TYPE_PROPOSE then
			return true
		end
	end

	for slot7, slot8 in ipairs(slot1:GetShareSkinsForShip(slot0)) do
		if slot8.skin_type == ShipSkin.SKIN_TYPE_PROPOSE then
			return true
		end
	end

	return false
end

slot0_0.HasUniqueSpWeapon = function(slot0)
	return tobool(pg.spweapon_data_statistics.get_id_list_by_unique[slot0:getGroupId()])
end

slot0_0.getAircraftReloadCD = function(slot0)
	local slot1, slot2, slot3, slot4, slot9, slot10
	slot1 = slot0:getConfigTable().base_list
	slot2 = slot0:getConfigTable().default_equip_list
	slot3 = 0
	slot4 = 0

	for slot8 = 1, 3 do
		local slot11_1
		slot9 = slot0:getEquip(slot8)
		slot10 = slot9 and slot9.configId
		slot10 = slot10 or slot2[slot8]
		slot11_1 = Equipment.getConfigData(slot10).type

		if underscore.any(EquipType.AirEquipTypes, function (slot0)
			return slot11_1 == slot0
		end) then
			slot3 = slot3 + Equipment.GetEquipReloadStatic(slot10) * slot1[slot8]
			slot4 = slot4 + slot1[slot8]
		end
	end

	return {
		name = i18n("equip_info_31"),
		type = AttributeType.CD,
		value = slot3 / slot4 * ys.Battle.BattleConfig.AIR_ASSIST_RELOAD_RATIO * pg.bfConsts.PERCENT
	}
end

slot0_0.IsTagShip = function(slot0, slot1)
	return table.contains(slot0:getConfig("tag_list"), slot1)
end

slot0_0.setReMetaSpecialItemVO = function(slot0, slot1)
	slot0.reMetaSpecialItemVO = slot1
end

slot0_0.getReMetaSpecialItemVO = function(slot0, slot1)
	return slot0.reMetaSpecialItemVO
end

slot0_0.getProposeType = function(slot0)
	if slot0:isMetaShip() then
		return "meta"
	elseif slot0:IsXIdol() then
		return "imas"
	else
		return "default"
	end
end

slot0_0.IsXIdol = function(slot0)
	return slot0:getNation() == Nation.IDOL_LINK
end

slot0_0.getSpecificType = function(slot0)
	return pg.ship_data_template[slot0.configId].specific_type
end

slot0_0.GetSpWeapon = function(slot0)
	return slot0.spWeapon
end

slot0_0.UpdateSpWeapon = function(slot0, slot1)
	slot2 = (slot1 and slot1:GetUID() or 0) == (slot0.spWeapon and slot0.spWeapon:GetUID() or 0)
	slot0.spWeapon = slot1

	if slot1 then
		slot1:SetShipId(slot0.id)
	end

	if slot2 then
		pg.m02:sendNotification(EquipmentProxy.SPWEAPONS_UPDATED)
	end
end

slot0_0.CanEquipSpWeapon = function(slot0, slot1)
	slot2, slot3 = slot0:IsSpWeaponForbidden(slot1)

	if slot2 then
		return false, slot3
	end

	return true
end

slot0_0.IsSpWeaponForbidden = function(slot0, slot1)
	local slot4
	if not table.contains(slot1:GetWearableShipTypes(), slot0:getShipType()) then
		return true, i18n("spweapon_tip_group_error")
	end

	slot4 = slot1:GetUniqueGroup()
	slot5 = slot0:getGroupId()

	if slot4 ~= 0 and slot4 ~= slot5 then
		return true, i18n("spweapon_tip_group_error")
	end

	return false
end

slot0_0.GetMapStrikeAnim = function(slot0_1)
	local slot4, slot1_1, slot2_1
	slot1_1 = nil
	slot2_1 = slot0_1:getShipType()
	slot4 = ShipType.GetTeamFromShipType(slot2_1)

	switch(slot4, {
		[TeamType.Main] = function ()
			if ShipType.IsTypeQuZhu(slot2_1) then
				slot1_1 = "SubTorpedoUI"
			elseif ShipType.ContainInLimitBundle(ShipType.BundleAircraftCarrier, slot2_1) then
				slot1_1 = "AirStrikeUI"
			elseif ShipType.ContainInLimitBundle(ShipType.BundleBattleShip, slot2_1) then
				slot1_1 = "CannonUI"
			else
				slot1_1 = "CannonUI"
			end
		end,
		[TeamType.Vanguard] = function ()
			if ShipType.IsTypeQuZhu(slot2_1) then
				slot1_1 = "SubTorpedoUI"
			end
		end,
		[TeamType.Submarine] = function ()
			if slot0_1:getNation() == Nation.MOT then
				slot1_1 = "CannonUI"
			else
				slot1_1 = "SubTorpedoUI"
			end
		end
	})

	return slot1_1
end

slot0_0.IsDefaultSkin = function(slot0)
	local slot1
	slot1 = slot0:getSkinId()

	return slot1 == 0 or slot1 == slot0:getConfig("skin_id")
end

slot0_0.IsMatchKey = function(slot0, slot1_1)
	local slot3
	if not slot1_1 or slot1_1 == "" then
		return true
	end

	slot1_1 = string.lower(string.gsub(slot1_1, "%.", "%%."))
	slot3 = slot0:getName()

	return underscore.any({
		pg._ship_data_statistics[slot0.configId].name,
		slot0:GetDefaultName(),
		slot3
	}, function (slot0)
		return string.find(string.lower(slot0), slot1_1)
	end)
end

slot0_0.IsOwner = function(slot0)
	return tobool(slot0.id)
end

slot0_0.GetUniqueId = function(slot0)
	return slot0.id
end

slot0_0.ShowPropose = function(slot0)
	if not slot0.propose then
		return false
	else
		slot1 = not HXSet.isHxPropose() or slot0:IsOwner() and slot0:GetUniqueId() == getProxy(PlayerProxy):getRawData():GetProposeShipId()

		return slot1
	end
end

slot0_0.GetColorName = function(slot0, slot1)
	slot1 = slot1 or slot0:getName()

	if SettingsConst.GetConfigSettingsActivate(SettingsConst.ShowProposeNameColor) and slot0.propose then
		return setColorStr(slot1, "#FFAACEFF")
	else
		return slot1
	end
end

slot9_0 = {
	effect = {
		"duang_meta_jiehun",
		"duang_6_jiehun_tuzhi",
		"duang_6_jiehun",
		"duang_meta_%s",
		"duang_6"
	},
	frame = {
		"prop4_1",
		"prop%s",
		"prop"
	}
}

slot0_0.GetFrameAndEffect = function(slot0, slot1)
	local slot2, slot3
	slot1 = tobool(slot1)
	slot2, slot3 = nil

	if slot0.propose then
		if slot0:isMetaShip() then
			slot3 = string.format(slot9_0.effect[1])
			slot2 = string.format(slot9_0.frame[1])
		elseif slot0:isBluePrintShip() then
			slot3 = string.format(slot9_0.effect[2])
			slot2 = string.format(slot9_0.frame[2], slot0:rarity2bgPrint())
		else
			slot3 = string.format(slot9_0.effect[3])
			slot2 = string.format(slot9_0.frame[3])
		end

		if not slot0:ShowPropose() then
			slot2 = nil
		end
	elseif slot0:isMetaShip() then
		slot3 = string.format(slot9_0.effect[4], slot0:rarity2bgPrint())
	elseif slot0:getRarity() == ShipRarity.SSR then
		slot3 = string.format(slot9_0.effect[5])
	end

	if slot1 then
		slot3 = slot3 and slot3 .. "_1"
	end

	return slot2, slot3
end

slot0_0.GetRecordPosKey = function(slot0)
	return slot0:getSkinId()
end

slot0_0.GetShipPhantomMark = function(slot0, slot1)
	return ShipPhantom.PackMark(slot0.id, slot1)
end

slot0_0.GetSelectMark = function(slot0)
	return slot0.id
end

return slot0_0
