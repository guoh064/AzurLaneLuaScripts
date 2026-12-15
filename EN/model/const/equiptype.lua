local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0_0 = class("EquipType")
slot0_0.CannonQuZhu = 1
slot0_0.CannonQingXun = 2
slot0_0.CannonZhongXun = 3
slot0_0.CannonZhanlie = 4
slot0_0.Torpedo = 5
slot0_0.AntiAircraft = 6
slot0_0.FighterAircraft = 7
slot0_0.TorpedoAircraft = 8
slot0_0.BomberAircraft = 9
slot0_0.Equipment = 10
slot0_0.CannonZhongXun2 = 11
slot0_0.SeaPlane = 12
slot0_0.SubmarineTorpedo = 13
slot0_0.Sonar = 14
slot0_0.AntiSubAircraft = 15
slot0_0.Helicopter = 17
slot0_0.Goods = 18
slot0_0.Missile = 20
slot0_0.RangedAntiAircraft = 21
slot0_0.AmmoType_1 = 1
slot0_0.AmmoType_2 = 2
slot0_0.AmmoType_3 = 3
slot0_0.AmmoType_4 = 4
slot0_0.AmmoType_5 = 5
slot0_0.AmmoType_6 = 6
slot0_0.AmmoType_7 = 7
slot0_0.AmmoType_8 = 8
slot0_0.AmmoType_8 = 9
slot0_0.AmmoType_8 = 10
slot0_0.CannonEquipTypes = {
	slot0_0.CannonQuZhu,
	slot0_0.CannonQingXun,
	slot0_0.CannonZhongXun,
	slot0_0.CannonZhanlie,
	slot0_0.CannonZhongXun2
}
slot0_0.AirProtoEquipTypes = {
	slot0_0.FighterAircraft,
	slot0_0.TorpedoAircraft,
	slot0_0.BomberAircraft
}
slot0_0.AirEquipTypes = {
	slot0_0.FighterAircraft,
	slot0_0.TorpedoAircraft,
	slot0_0.BomberAircraft,
	slot0_0.SeaPlane
}
slot0_0.AirExtendEquipTypes = {
	slot0_0.FighterAircraft,
	slot0_0.TorpedoAircraft,
	slot0_0.BomberAircraft,
	slot0_0.SeaPlane,
	slot0_0.AntiSubAircraft,
	slot0_0.Helicopter
}
slot0_0.AirDomainEquip = {
	slot0_0.FighterAircraft,
	slot0_0.TorpedoAircraft,
	slot0_0.BomberAircraft,
	slot0_0.SeaPlane
}
slot0_0.TorpedoEquipTypes = {
	slot0_0.Torpedo,
	slot0_0.SubmarineTorpedo
}
slot0_0.DeviceEquipTypes = {
	slot0_0.Equipment,
	slot0_0.AntiSubAircraft,
	slot0_0.Sonar,
	slot0_0.Helicopter,
	slot0_0.Goods
}
slot0_0.AircraftSkinType = {
	slot0_0.FighterAircraft,
	slot0_0.TorpedoAircraft,
	slot0_0.BomberAircraft,
	slot0_0.SeaPlane,
	slot0_0.AntiSubAircraft
}
slot1_0 = {
	i18n("word_primary_weapons"),
	i18n("word_sub_cannons"),
	i18n("word_torpedo"),
	i18n("word_air_defense_artillery"),
	i18n("word_shipboard_aircraft"),
	i18n("word_device"),
	i18n("word_submarine_torpedo"),
	i18n("wrod_sub_weapons"),
	i18n("word_main_cannons"),
	i18n("word_cannon"),
	i18n("word_equipment_aircraft"),
	i18n("word_fighter"),
	i18n("word_bomber"),
	i18n("word_attacker"),
	i18n("word_seaplane"),
	i18n("word_equipment"),
	i18n("word_missile")
}
slot2_0 = {
	"cannon",
	"cannon",
	"cannon",
	"cannon",
	"torpedo",
	"antiair",
	"fighter",
	"attacker",
	"bomber",
	"equipment",
	"cannon",
	"seaplane",
	"torpedo",
	"equipment",
	"equipment",
	nil,
	"equipment",
	"equipment",
	nil,
	"missile",
	"antiair"
}

slot0_0.Type2Name = function(slot0)
	return pg.equip_data_by_type[slot0].type_name
end

slot0_0.Type2Name2 = function(slot0)
	return pg.equip_data_by_type[slot0].type_name2
end

slot0_0.type2Tag = function(slot0)
	if not slot0_0.tagPrints then
		slot0_0.tagPrints = {
			"4",
			"4",
			"4",
			"4",
			"5",
			"6",
			"7",
			"8",
			"9",
			"10",
			"4",
			"12",
			"5",
			"10",
			"13",
			nil,
			"14",
			"15",
			nil,
			"16",
			"6"
		}
	end

	return slot0_0.tagPrints[slot0]
end

slot0_0.getCompareGroup = function(slot0)
	return pg.equip_data_by_type[Equipment.getConfigData(slot0).type].compare_group
end

slot0_0.type2Title = function(slot0, slot1)
	if slot1 <= 4 then
		return slot1_0[slot0]
	elseif slot1 == slot0_0.Torpedo then
		return slot1_0[3]
	elseif slot1 == slot0_0.AntiAircraft or slot1 == slot0_0.RangedAntiAircraft then
		return slot1_0[4]
	elseif slot1 >= 7 and slot1 <= 9 or slot1 == slot0_0.SeaPlane then
		return slot0_0.Type2Name(slot1)
	elseif slot1 == slot0_0.Equipment or slot1 == slot0_0.AntiSubAircraft then
		return slot1_0[6]
	elseif slot1 == slot0_0.SubmarineTorpedo then
		return slot1_0[7]
	elseif slot1 == slot0_0.Missile then
		return slot1_0[17]
	end
end

slot3_0 = {
	1,
	2,
	3,
	4,
	11
}
slot4_0 = {
	7,
	8,
	9,
	12
}
slot5_0 = {
	1,
	2
}
slot6_0 = {
	10,
	14,
	15,
	17,
	18
}

slot7_0 = function(slot0)
	if _.all(slot0, function (slot0)
		return table.contains(slot6_0, slot0)
	end) then
		return "equipment"
	elseif _.all(slot0, function (slot0)
		return table.contains(slot3_0, slot0)
	end) then
		return "main_cannons"
	elseif #slot0 == 1 then
		return slot2_0[slot0[1]]
	elseif #slot0 > 1 then
		if _.all(slot0, function (slot0)
			return table.contains(slot4_0, slot0)
		end) then
			return "equipment_aircraft"
		else
			return "primary_weapons"
		end
	end

	return ""
end

slot8_0 = function(slot0, slot1)
	if _.all(slot1, function (slot0)
		return table.contains(slot3_0, slot0)
	end) and _.is_equal(slot0, slot1) then
		return "main_cannons"
	elseif _.all(slot0, function (slot0)
		return table.contains(slot6_0, slot0)
	end) then
		return "equipment"
	elseif _.all(slot0, function (slot0)
		return table.contains(slot5_0, slot0)
	end) then
		return "sub_cannons"
	elseif #slot0 == 1 then
		return slot2_0[slot0[1]]
	elseif #slot0 > 1 then
		if _.all(slot0, function (slot0)
			return table.contains(slot4_0, slot0)
		end) then
			return "equipment_aircraft"
		else
			return "sub_weapons"
		end
	end

	return ""
end

slot9_0 = function(slot0)
	if _.all(slot0, function (slot0)
		return table.contains(slot6_0, slot0)
	end) then
		return "equipment"
	elseif #slot0 == 2 and table.contains(slot0, EquipType.AntiAircraft) and table.contains(slot0, EquipType.RangedAntiAircraft) then
		return "antiair"
	elseif _.all(slot0, function (slot0)
		return table.contains(slot5_0, slot0)
	end) then
		return "sub_cannons"
	elseif #slot0 == 1 then
		return slot2_0[slot0[1]]
	elseif #slot0 > 1 then
		if _.all(slot0, function (slot0)
			return table.contains(slot4_0, slot0)
		end) then
			return "equipment_aircraft"
		else
			return "sub_weapons"
		end
	end

	return ""
end

slot0_0.Types2Title = function(slot0, slot1)
	local slot2, slot3
	slot2 = pg.ship_data_template[slot1]
	slot3 = slot2["equip_" .. slot0]

	if slot0 == 1 then
		return slot7_0(slot3)
	elseif slot0 == 2 then
		return slot8_0(slot3, slot2.equip_1)
	elseif slot0 == 3 then
		return slot9_0(slot3)
	elseif slot0 == 4 or slot0 == 5 then
		return slot2_0[slot3[1]]
	end
end

slot0_0.LabelToName = function(slot0)
	if slot0 == "antiair" then
		slot0 = "air_defense_artillery"
	elseif slot0 == "equipment" then
		slot0 = "device"
	end

	return i18n("word_" .. slot0)
end

return slot0_0
