local slot4, slot5, slot0_0, slot1_0
slot0_0 = class("IndexConst")

slot0_0.Flags2Bits = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0) do
		slot1 = bit.bor(slot1, bit.lshift(1, slot6))
	end

	return slot1
end

slot0_0.FlagRange2Bits = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6 = slot0, slot1 do
		slot2 = bit.bor(slot2, bit.lshift(1, slot6))
	end

	return slot2
end

slot0_0.ToggleBits = function(slot0, slot1, slot2_1, slot3)
	local slot4, slot5, slot6, slot7
	slot4 = slot0
	slot5 = bit.lshift(1, slot3)

	if slot2_1 then
		slot6 = bit.lshift(1, slot2_1)
		slot7 = _.reduce(slot1, 0, function (slot0, slot1)
			return slot0 + (slot1 ~= slot2_1 and bit.lshift(1, slot1) or 0)
		end)

		if slot5 == slot6 then
			slot4 = slot6
		else
			if bit.band(slot4, slot6) > 0 then
				slot4 = slot4 - slot6
			end

			if bit.band(slot4, slot5) > 0 then
				slot5 = -slot5
			end

			slot4 = slot4 + slot5

			if slot4 == slot7 or slot4 == 0 then
				slot4 = slot6
			end
		end
	else
		if bit.band(slot4, slot5) > 0 then
			slot5 = -slot5
		end

		slot4 = slot4 + slot5
	end

	return slot4
end

slot0_0.SingleToggleBits = function(slot0, slot1, slot2, slot3)
	local slot5
	slot5 = bit.lshift(1, slot3)

	return (slot0 ~= slot5 or bit.lshift(1, slot2)) and slot5
end

slot0_0.StrLShift = function(slot0, slot1)
	slot2 = ""

	for slot6 = 1, slot1 do
		slot0 = slot0 .. "0"
	end

	return slot0 .. slot2
end

slot0_0.StrAnd = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = ""
	slot3 = string.len(slot0)
	slot4 = string.len(slot1)
	slot3 = slot4 < slot3 and slot0 or slot1
	slot4 = slot3 == slot0 and slot1 or slot0
	slot5 = string.len(slot3)
	slot6 = string.len(slot4)

	for slot10 = 1, slot6 do
		slot2 = string.sub(slot4, slot10, slot10) == "1" and string.sub(slot3, slot5 - slot6 + slot10, slot5 - slot6 + slot10) == "1" and slot2 .. "1" or slot2 .. "0"
	end

	slot7 = ""

	for slot11 = 1, slot5 - slot6 do
		slot7 = slot7 .. "0"
	end

	return slot7 .. slot2
end

slot0_0.StrOr = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = ""
	slot3 = string.len(slot0)
	slot4 = string.len(slot1)
	slot3 = slot4 < slot3 and slot0 or slot1
	slot4 = slot3 == slot0 and slot1 or slot0
	slot5 = string.len(slot3)
	slot6 = string.len(slot4)

	for slot10 = 1, slot6 do
		slot2 = (string.sub(slot4, slot10, slot10) == "1" or string.sub(slot3, slot5 - slot6 + slot10, slot5 - slot6 + slot10) == "1") and slot2 .. "1" or slot2 .. "0"
	end

	return string.sub(slot3, 1, slot5 - slot6) .. slot2
end

slot0_0.Flags2Str = function(slot0)
	local slot1
	slot1 = ""

	for slot5, slot6 in ipairs(slot0) do
		slot1 = slot0_0.StrOr(slot1, slot0_0.StrLShift("1", slot6))
	end

	return slot1
end

slot0_0.FlagRange2Str = function(slot0, slot1)
	local slot2
	slot2 = ""

	for slot6 = slot0, slot1 do
		slot2 = slot0_0.StrOr(slot2, slot0_0.StrLShift("1", slot6))
	end

	return slot2
end

slot0_0.ToggleStr = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9
	slot4 = slot0
	slot5 = slot0_0.StrLShift("1", slot3)

	if slot2 then
		slot6 = slot0_0.StrLShift("1", slot2)
		slot7 = ""

		for slot11, slot12 in ipairs(slot1) do
			if slot12 ~= slot2 then
				slot7 = slot0_0.StrOr(slot7, slot0_0.StrLShift("1", slot12))
			end
		end

		if slot5 == slot6 or slot4 == slot7 then
			slot4 = slot6
		else
			if string.find(slot0_0.StrAnd(slot4, slot6), "1") ~= nil then
				slot4 = slot5
			else
				slot8 = slot0_0.StrOr(slot4, slot5)
				slot9 = string.len(slot8) - slot3
				slot4 = string.sub(slot8, 1, slot9 - 1) .. (string.find(slot0_0.StrAnd(slot4, slot5), "1") ~= nil and "0" or "1") .. string.sub(slot8, slot9 + 1)
			end

			if slot4 == slot7 or string.find(slot4, "1") == nil then
				slot4 = slot6
			end
		end
	else
		slot6 = slot0_0.StrOr(slot4, slot5)
		slot7 = string.len(slot6) - slot3
		slot4 = string.sub(slot6, 1, slot7 - 1) .. (string.find(slot0_0.StrAnd(slot4, slot5), "1") ~= nil and "0" or "1") .. string.sub(slot6, slot7 + 1)
	end

	return slot4
end

slot0_0.BitAll = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0) do
		slot1 = bit.bor(slot6, slot1)
	end

	return slot1
end

slot0_0.EquipmentTypeSmallCannon = bit.lshift(1, 0)
slot0_0.EquipmentTypeMediumCannon = bit.lshift(1, 1)
slot0_0.EquipmentTypeBigCannon = bit.lshift(1, 2)
slot0_0.EquipmentTypeWarshipTorpedo = bit.lshift(1, 3)
slot0_0.EquipmentTypeSubmaraineTorpedo = bit.lshift(1, 4)
slot0_0.EquipmentTypeAntiAircraft = bit.lshift(1, 5)
slot0_0.EquipmentTypeFighter = bit.lshift(1, 6)
slot0_0.EquipmentTypeBomber = bit.lshift(1, 7)
slot0_0.EquipmentTypeTorpedoBomber = bit.lshift(1, 8)
slot0_0.EquipmentTypeEquip = bit.lshift(1, 9)
slot0_0.EquipmentTypeOther = bit.lshift(1, 10)
slot0_0.EquipmentTypeIndexs = {
	slot0_0.EquipmentTypeSmallCannon,
	slot0_0.EquipmentTypeMediumCannon,
	slot0_0.EquipmentTypeBigCannon,
	slot0_0.EquipmentTypeWarshipTorpedo,
	slot0_0.EquipmentTypeSubmaraineTorpedo,
	slot0_0.EquipmentTypeAntiAircraft,
	slot0_0.EquipmentTypeFighter,
	slot0_0.EquipmentTypeBomber,
	slot0_0.EquipmentTypeTorpedoBomber,
	slot0_0.EquipmentTypeEquip,
	slot0_0.EquipmentTypeOther
}
slot0_0.EquipmentTypeAll = slot0_0.BitAll(slot0_0.EquipmentTypeIndexs)

table.insert(slot0_0.EquipmentTypeIndexs, 1, slot0_0.EquipmentTypeAll)

slot0_0.filterEquipByType = function(slot0, slot1)
	if not slot1 or slot1 == slot0_0.EquipmentTypeAll then
		return true
	end

	for slot5 = 2, #EquipmentSortCfg.index do
		if bit.band(bit.lshift(1, slot5 - 2), slot1) > 0 and table.contains(EquipmentSortCfg.index[slot5].types, slot0:getConfig("type")) then
			return true
		end
	end

	return false
end

slot0_0.EquipmentTypeNames = {
	"word_equipment_all",
	"word_equipment_small_cannon",
	"word_equipment_medium_cannon",
	"word_equipment_big_cannon",
	"word_equipment_warship_torpedo",
	"word_equipment_submarine_torpedo",
	"word_equipment_antiaircraft",
	"word_equipment_fighter",
	"word_equipment_bomber",
	"word_equipment_torpedo_bomber",
	"word_equipment_equip",
	"word_equipment_special"
}
slot0_0.EquipCampUS = bit.lshift(1, 0)
slot0_0.EquipCampEN = bit.lshift(1, 1)
slot0_0.EquipCampJP = bit.lshift(1, 2)
slot0_0.EquipCampDE = bit.lshift(1, 3)
slot0_0.EquipCampCN = bit.lshift(1, 4)
slot0_0.EquipCampITA = bit.lshift(1, 5)
slot0_0.EquipCampSN = bit.lshift(1, 6)
slot0_0.EquipCampFR = bit.lshift(1, 7)
slot0_0.EquipCampMNF = bit.lshift(1, 8)
slot0_0.EquipCampMOT = bit.lshift(1, 9)
slot0_0.EquipCampLINK = bit.lshift(1, 10)
slot0_0.EquipCampOther = bit.lshift(1, 11)
slot0_0.EquipCampIndexs = {
	slot0_0.EquipCampUS,
	slot0_0.EquipCampEN,
	slot0_0.EquipCampJP,
	slot0_0.EquipCampDE,
	slot0_0.EquipCampCN,
	slot0_0.EquipCampITA,
	slot0_0.EquipCampSN,
	slot0_0.EquipCampFR,
	slot0_0.EquipCampMNF,
	slot0_0.EquipCampMOT,
	slot0_0.EquipCampLINK,
	slot0_0.EquipCampOther
}
slot0_0.EquipCampNames = {
	"word_shipNation_all",
	"word_shipNation_baiYing",
	"word_shipNation_huangJia",
	"word_shipNation_chongYing",
	"word_shipNation_tieXue",
	"word_shipNation_dongHuang",
	"word_shipNation_saDing",
	"word_shipNation_beiLian",
	"word_shipNation_ziyou",
	"word_shipNation_weixi",
	"word_shipNation_mot",
	"word_shipNation_link",
	"word_shipNation_other"
}
slot0_0.EquipCampAll = slot0_0.BitAll(slot0_0.EquipCampIndexs)

table.insert(slot0_0.EquipCampIndexs, 1, slot0_0.EquipCampAll)

slot0_0.filterEquipByCamp = function(slot0, slot1)
	if not slot1 or slot1 == slot0_0.EquipmentTypeAll then
		return true
	end

	for slot5 = 2, #EquipmentSortCfg.campIndex do
		if bit.band(bit.lshift(1, slot5 - 2), slot1) > 0 then
			for slot11, slot12 in ipairs(EquipmentSortCfg.campIndex[slot5].types) do
				if slot12 == Nation.LINK then
					if Nation.LINK <= slot0:getNation() then
						return true
					end
				elseif slot12 == slot0:getNation() then
					return true
				end
			end
		end
	end

	return false
end

slot0_0.EquipProperty_Cannon = bit.lshift(1, 0)
slot0_0.EquipProperty_Air = bit.lshift(1, 1)
slot0_0.EquipProperty_Dodge = bit.lshift(1, 2)
slot0_0.EquipProperty_AntiAircraft = bit.lshift(1, 3)
slot0_0.EquipProperty_Torpedo = bit.lshift(1, 4)
slot0_0.EquipProperty_Reload = bit.lshift(1, 5)
slot0_0.EquipProperty_Durability = bit.lshift(1, 6)
slot0_0.EquipProperty_Antisub = bit.lshift(1, 7)
slot0_0.EquipProperty_Oxy = bit.lshift(1, 8)
slot0_0.EquipProperty_Speed = bit.lshift(1, 9)
slot0_0.EquipProperty_Hit = bit.lshift(1, 10)
slot0_0.EquipProperty_Luck = bit.lshift(1, 11)
slot0_0.EquipPropertyIndexs = {
	slot0_0.EquipProperty_Cannon,
	slot0_0.EquipProperty_Air,
	slot0_0.EquipProperty_Dodge,
	slot0_0.EquipProperty_AntiAircraft,
	slot0_0.EquipProperty_Torpedo,
	slot0_0.EquipProperty_Reload,
	slot0_0.EquipProperty_Durability,
	slot0_0.EquipProperty_Antisub,
	slot0_0.EquipProperty_Oxy,
	slot0_0.EquipProperty_Speed,
	slot0_0.EquipProperty_Hit,
	slot0_0.EquipProperty_Luck
}
slot0_0.EquipPropertyAll = slot0_0.BitAll(slot0_0.EquipPropertyIndexs)

table.insert(slot0_0.EquipPropertyIndexs, 1, slot0_0.EquipPropertyAll)

slot0_0.EquipPropertyNames = {
	"sort_attribute",
	"attribute_cannon",
	"attribute_air",
	"attribute_dodge",
	"attribute_antiaircraft",
	"attribute_torpedo",
	"attribute_reload",
	"attribute_durability",
	"attribute_antisub",
	"attribute_oxy_max",
	"attribute_speed",
	"attribute_hit",
	"attribute_luck"
}

slot0_0.filterEquipByProperty = function(slot0, slot1)
	local slot2, slot3, slot14
	slot2 = {}

	if slot0:getConfig("attribute_1") then
		table.insert(slot2, slot0:getConfig("attribute_1"))
	end

	if slot0:getConfig("attribute_2") then
		table.insert(slot2, slot0:getConfig("attribute_2"))
	end

	if slot0:getConfig("attribute_3") then
		table.insert(slot2, slot0:getConfig("attribute_3"))
	end

	slot3 = 0

	for slot7, slot8 in ipairs(slot1) do
		if not slot8 or slot8 == slot0_0.EquipPropertyAll then
			slot3 = slot3 + 1
		else
			for slot12 = 2, #EquipmentSortCfg.propertyIndex do
				if bit.band(bit.lshift(1, slot12 - 2), slot8) > 0 then
					slot14 = EquipmentSortCfg.propertyIndex[slot12].types

					for slot18 = #slot2, 1, -1 do
						if table.contains(slot14, slot2[slot18]) then
							slot3 = slot3 + 1

							table.remove(slot2, slot18)

							break
						end
					end
				end
			end
		end
	end

	return slot3 >= #slot1
end

slot0_0.EquipAmmoChuanjia = bit.lshift(1, 0)
slot0_0.EquipAmmoGaobao = bit.lshift(1, 1)
slot0_0.EquipAmmoTongchangDan = bit.lshift(1, 2)
slot0_0.EquipAmmoQita = bit.lshift(1, 3)
slot0_0.EquipAmmoIndexs_1 = {
	slot0_0.EquipAmmoChuanjia,
	slot0_0.EquipAmmoGaobao,
	slot0_0.EquipAmmoTongchangDan,
	slot0_0.EquipAmmoQita
}
slot0_0.EquipAmmoAll_1 = slot0_0.BitAll(slot0_0.EquipAmmoIndexs_1)

table.insert(slot0_0.EquipAmmoIndexs_1, 1, slot0_0.EquipAmmoAll_1)

slot0_0.EquipAmmoIndexs_1_Names = {
	"attribute_ammo",
	"equip_ammo_type_1",
	"equip_ammo_type_2",
	"equip_ammo_type_3",
	"word_shipType_other"
}

slot0_0.filterEquipAmmo1 = function(slot0, slot1)
	if not slot1 or slot1 == slot0_0.EquipAmmoAll_1 then
		return true
	end

	for slot5 = 2, #EquipmentSortCfg.ammoIndex1 do
		if bit.band(bit.lshift(1, slot5 - 2), slot1) > 0 and table.contains(EquipmentSortCfg.ammoIndex1[slot5].types, slot0:getConfig("ammo")) then
			return true
		end
	end

	return false
end

slot0_0.EquipAmmoShengdao = bit.lshift(1, 0)
slot0_0.EquipAmmoTongchang = bit.lshift(1, 1)
slot0_0.EquipAmmoIndexs_2 = {
	slot0_0.EquipAmmoShengdao,
	slot0_0.EquipAmmoTongchang
}
slot0_0.EquipAmmoAll_2 = slot0_0.BitAll(slot0_0.EquipAmmoIndexs_2)

table.insert(slot0_0.EquipAmmoIndexs_2, 1, slot0_0.EquipAmmoAll_2)

slot0_0.EquipAmmoIndexs_2_Names = {
	"attribute_ammo",
	"equip_ammo_type_4",
	"equip_ammo_type_5"
}

slot0_0.filterEquipAmmo2 = function(slot0, slot1)
	if not slot1 or slot1 == slot0_0.EquipAmmoAll_2 then
		return true
	end

	for slot5 = 2, #EquipmentSortCfg.ammoIndex2 do
		if bit.band(bit.lshift(1, slot5 - 2), slot1) > 0 and table.contains(EquipmentSortCfg.ammoIndex2[slot5].types, slot0:getConfig("ammo")) then
			return true
		end
	end

	return false
end

slot0_0.EquipmentRarity1 = bit.lshift(1, 0)
slot0_0.EquipmentRarity2 = bit.lshift(1, 1)
slot0_0.EquipmentRarity3 = bit.lshift(1, 2)
slot0_0.EquipmentRarity4 = bit.lshift(1, 3)
slot0_0.EquipmentRarity5 = bit.lshift(1, 4)
slot0_0.EquipmentRarityIndexs = {
	slot0_0.EquipmentRarity1,
	slot0_0.EquipmentRarity2,
	slot0_0.EquipmentRarity3,
	slot0_0.EquipmentRarity4,
	slot0_0.EquipmentRarity5
}
slot0_0.EquipmentRarityAll = slot0_0.BitAll(slot0_0.EquipmentRarityIndexs)

table.insert(slot0_0.EquipmentRarityIndexs, 1, slot0_0.EquipmentRarityAll)

slot0_0.RarityNames = {
	"index_all",
	"index_rare2",
	"index_rare3",
	"index_rare4",
	"index_rare5",
	"index_rare6"
}

slot0_0.filterEquipByRarity = function(slot0, slot1)
	if not slot1 or slot1 == slot0_0.EquipmentRarityAll then
		return true
	end

	return bit.band(bit.lshift(1, math.max(slot0:getConfig("rarity") - 2, 0)), slot1) > 0
end

slot0_0.EquipmentExtraNames = {
	"index_without_limit",
	"index_equip",
	"index_strengthen",
	"index_reform"
}
slot0_0.EquipmentExtraEquiping = bit.lshift(1, 0)
slot0_0.EquipmentExtraStrengthen = bit.lshift(1, 1)
slot0_0.EquipmentExtraTransform = bit.lshift(1, 2)
slot0_0.EquipmentExtraIndexs = {
	slot0_0.EquipmentExtraEquiping,
	slot0_0.EquipmentExtraStrengthen,
	slot0_0.EquipmentExtraTransform
}
slot0_0.EquipmentExtraNone = 0
slot4 = slot0_0.EquipmentExtraNone

table.insert(slot0_0.EquipmentExtraIndexs, 1, slot4)

slot0_0.filterEquipByExtra = function(slot0, slot1)
	local slot2
	slot1 = slot1 or 0

	if bit.band(slot1, slot0_0.EquipmentExtraEquiping) > 0 and not slot0.shipId then
		return false
	end

	if bit.band(slot1, slot0_0.EquipmentExtraStrengthen) > 0 then
		slot2 = pg.equip_data_template[slot0.id]

		if not slot2 or not slot2.next or slot2.next == 0 then
			return false
		end
	end

	if bit.band(slot1, slot0_0.EquipmentExtraTransform) > 0 then
		slot2 = EquipmentProxy.EquipTransformTargetDict[Equipment.GetEquipRootStatic(slot0.id)]

		if not slot2 or not slot2.targets then
			return false
		end
	end

	return true
end

slot0_0.DisplayEquipSkinSort = 6
slot0_0.DisplayEquipSkinIndex = 7
slot0_0.DisplayEquipSkinTheme = 8
slot0_0.EquipSkinSortType = 1
slot0_0.EquipSkinSortTypes = {
	slot0_0.EquipSkinSortType
}
slot0_0.EquipSkinSortNames = {
	i18n("word_equipskin_type")
}
slot0_0.EquipSkinIndexAll = 1
slot0_0.EquipSkinIndexCannon = 2
slot0_0.EquipSkinIndexTarpedo = 3
slot0_0.EquipSkinIndexAircraft = 4
slot0_0.EquipSkinIndexAux = 5
slot0_0.EquipSkinIndexTypes = {
	slot0_0.EquipSkinIndexAll,
	slot0_0.EquipSkinIndexCannon,
	slot0_0.EquipSkinIndexTarpedo,
	slot0_0.EquipSkinIndexAircraft,
	slot0_0.EquipSkinIndexAux
}
slot0_0.EquipSkinIndexNames = {
	i18n("word_equipskin_all"),
	i18n("word_equipskin_cannon"),
	i18n("word_equipskin_tarpedo"),
	i18n("word_equipskin_aircraft"),
	i18n("word_equipskin_aux")
}
slot0_0.EquipSkinThemeAll = 1
slot0_0.EquipSkinThemeEnd = nil
slot0_0.EquipSkinThemeTypes = {
	slot0_0.EquipSkinThemeAll
}

for slot4, slot5 in ipairs(pg.equip_skin_theme_template.all) do
	table.insert(slot0_0.EquipSkinThemeTypes, slot4 + slot0_0.EquipSkinThemeAll)

	if slot4 == #pg.equip_skin_theme_template.all then
		slot0_0.EquipSkinThemeEnd = slot4 + slot0_0.EquipSkinThemeAll + 1
	end
end

slot0_0.EquipSkinThemeNames = {
	i18n("word_equipskin_all")
}

for slot4, slot5 in ipairs(pg.equip_skin_theme_template.all) do
	table.insert(slot0_0.EquipSkinThemeNames, pg.equip_skin_theme_template[slot5].name)
end

slot0_0.filterEquipSkinByIndex = function(slot0, slot1)
	local slot2, slot3, slot4
	if not slot1 then
		return true
	end

	if bit.band(slot1, bit.lshift(1, slot0_0.EquipSkinIndexAll)) > 0 then
		return true
	end

	slot2 = {}
	slot3 = {
		1,
		2,
		3,
		4,
		5
	}

	for slot7, slot8 in ipairs(slot0_0.EquipSkinIndexTypes) do
		if bit.band(slot1, bit.lshift(1, slot8)) > 0 then
			for slot14, slot15 in ipairs(EquipmentSortCfg.skinIndex[slot3[slot8]].types) do
				table.insert(slot2, slot15)
			end
		end
	end

	slot4 = pg.equip_skin_template

	if slot0.count > 0 and slot0.isSkin then
		for slot10, slot11 in pairs(slot4[slot0.id].equip_type) do
			if table.contains(slot2, slot11) then
				return true
			end
		end
	end
end

slot0_0.filterEquipSkinByTheme = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	if not slot1 then
		return true
	end

	if string.find(slot0_0.StrAnd(slot1, slot0_0.StrLShift("1", slot0_0.EquipSkinThemeAll)), "1") ~= nil then
		return true
	end

	slot2 = pg.equip_skin_template
	slot3 = pg.equip_skin_theme_template

	if slot0.count > 0 and slot0.isSkin then
		slot4 = slot0.id
		slot5 = slot2[slot4].themeid
		slot6 = nil

		for slot10, slot11 in ipairs(slot0_0.EquipSkinThemeTypes) do
			if string.find(slot0_0.StrAnd(slot1, slot0_0.StrLShift("1", slot10)), "1") ~= nil and table.contains(slot3[slot3[pg.equip_skin_theme_template.all[slot11 - 1]].id].ids, slot4) then
				return true
			end
		end
	end
end

slot0_0.SpWeaponTypeQvZhu = bit.lshift(1, 0)
slot0_0.SpWeaponTypeQingXvn = bit.lshift(1, 1)
slot0_0.SpWeaponTypeZhongXvn = bit.lshift(1, 2)
slot0_0.SpWeaponTypeZhanLie = bit.lshift(1, 3)
slot0_0.SpWeaponTypeHangMu = bit.lshift(1, 4)
slot0_0.SpWeaponTypeWeiXiu = bit.lshift(1, 5)
slot0_0.SpWeaponTypeQianTing = bit.lshift(1, 6)
slot0_0.SpWeaponTypeQiTa = bit.lshift(1, 7)
slot0_0.SpWeaponTypeIndexs = {
	slot0_0.SpWeaponTypeQvZhu,
	slot0_0.SpWeaponTypeQingXvn,
	slot0_0.SpWeaponTypeZhongXvn,
	slot0_0.SpWeaponTypeZhanLie,
	slot0_0.SpWeaponTypeHangMu,
	slot0_0.SpWeaponTypeWeiXiu,
	slot0_0.SpWeaponTypeQianTing,
	slot0_0.SpWeaponTypeQiTa
}
slot0_0.SpWeaponTypeAll = slot0_0.BitAll(slot0_0.SpWeaponTypeIndexs)

table.insert(slot0_0.SpWeaponTypeIndexs, 1, slot0_0.SpWeaponTypeAll)

slot0_0.filterSpWeaponByType = function(slot0, slot1)
	local slot2_1
	if not slot1 or slot1 == slot0_0.SpWeaponTypeAll then
		return true
	end

	slot2_1 = slot0:GetWearableShipTypes()

	for slot6 = 0, #slot0_0.SpWeaponTypeIndexs - 2 do
		if bit.band(bit.lshift(1, slot6), slot1) > 0 and _.any(ShipIndexCfg.type[4 + slot6].types, function (slot0)
			return table.contains(slot2_1, slot0)
		end) then
			return true
		end
	end

	return false
end

slot0_0.SpWeaponTypeNames = {
	"word_equipment_all",
	"spweapon_ui_index_shipType_quZhu",
	"spweapon_ui_index_shipType_qinXun",
	"spweapon_ui_index_shipType_zhongXun",
	"spweapon_ui_index_shipType_zhanLie",
	"spweapon_ui_index_shipType_hangMu",
	"spweapon_ui_index_shipType_weiXiu",
	"spweapon_ui_index_shipType_qianTing",
	"spweapon_ui_index_shipType_other"
}
slot0_0.SpWeaponRarityNames = {
	"index_all",
	"index_rare3",
	"index_rare4",
	"index_rare5"
}
slot0_0.SpWeaponRarity1 = bit.lshift(1, 0)
slot0_0.SpWeaponRarity2 = bit.lshift(1, 1)
slot0_0.SpWeaponRarity3 = bit.lshift(1, 2)
slot0_0.SpWeaponRarityIndexs = {
	slot0_0.SpWeaponRarity1,
	slot0_0.SpWeaponRarity2,
	slot0_0.SpWeaponRarity3
}
slot0_0.SpWeaponRarityAll = slot0_0.BitAll(slot0_0.SpWeaponRarityIndexs)
slot4 = slot0_0.SpWeaponRarityAll

table.insert(slot0_0.SpWeaponRarityIndexs, 1, slot4)

slot0_0.filterSpWeaponByRarity = function(slot0, slot1)
	if not slot1 or slot1 == slot0_0.SpWeaponRarityAll then
		return true
	end

	return bit.band(bit.lshift(1, math.max(slot0:GetRarity() - 2, 0)), slot1) > 0
end

slot0_0.LABEL_COUNT = 9
slot0_0.ECodeLabelNames = {}
slot0_0.ECodeLabelIndexs = {}

for slot4 = 1, slot0_0.LABEL_COUNT do
	slot5 = bit.lshift(1, slot4 - 1)

	table.insert(slot0_0.ECodeLabelNames, "equip_share_label_" .. slot4)
	table.insert(slot0_0.ECodeLabelIndexs, slot5)
end

slot1_0 = slot0_0.BitAll(slot0_0.ECodeLabelIndexs)

table.insert(slot0_0.ECodeLabelNames, 1, "index_all")
table.insert(slot0_0.ECodeLabelIndexs, 1, slot1_0)

slot0_0.filterEquipCodeByLable = function(slot0, slot1)
	if not slot1 or slot1 == slot1_0 then
		return true
	end

	for slot5, slot6 in ipairs(slot0:GetLabels()) do
		if bit.band(bit.lshift(1, slot6 - 1), slot1) > 0 then
			return true
		end
	end

	return false
end

return slot0_0
