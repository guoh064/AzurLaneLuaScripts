local slot0_0, slot1_0
slot0_0 = class("AttributeType")
slot0_0.Durability = "durability"
slot0_0.Cannon = "cannon"
slot0_0.Torpedo = "torpedo"
slot0_0.AntiAircraft = "antiaircraft"
slot0_0.AntiSub = "antisub"
slot0_0.Air = "air"
slot0_0.Reload = "reload"
slot0_0.ArmorType = "armor_type"
slot0_0.Armor = "armor"
slot0_0.Hit = "hit"
slot0_0.Speed = "speed"
slot0_0.Luck = "luck"
slot0_0.Dodge = "dodge"
slot0_0.Expend = "expend"
slot0_0.Intimacy = "intimacy"
slot0_0.AirDominate = "AirDominate"
slot0_0.Damage = "damage"
slot0_0.CD = "cd"
slot0_0.Healthy = "healthy"
slot0_0.Speciality = "speciality"
slot0_0.Range = "range"
slot0_0.Angle = "angle"
slot0_0.Scatter = "scatter"
slot0_0.Ammo = "ammo"
slot0_0.HuntingRange = "hunting_range"
slot0_0.AirDurability = "AirDurability"
slot0_0.AntiSiren = "anti_siren"
slot0_0.Corrected = "corrected"
slot0_0.OxyMax = "oxy_max"
slot0_0.OxyCost = "oxy_cost"
slot0_0.OxyRecovery = "oxy_recovery"
slot0_0.OxyRecoverySurface = "oxy_recovery_surface"
slot0_0.OxyRecoveryBench = "oxy_recovery_bench"
slot0_0.OxyAttackDuration = "attack_duration"
slot0_0.OxyRaidDistance = "raid_distance"
slot0_0.SonarRange = "sonarRange"
slot0_0.Tactics = "tactics"
slot0_0.WorldPower = "world_power"

slot0_0.Type2Name = function(slot0)
	return i18n("attribute_" .. slot0)
end

slot0_0.eliteConditionTip = {
	cannon = "elite_condition_cannon",
	antiaircraft = "elite_condition_antiaircraft",
	reload = "elite_condition_reload",
	torpedo = "elite_condition_torpedo",
	durability = "elite_condition_durability",
	air = "elite_condition_air",
	fleet_totle_level = "elite_condition_fleet_totle_level",
	dodge = "elite_condition_dodge",
	antisub = "elite_condition_antisub",
	level = "elite_condition_level"
}
slot1_0 = {
	[0] = "common_compare_equal",
	"common_compare_larger",
	"common_compare_not_less_than",
	[-1.0] = "common_compare_smaller",
	[-2.0] = "common_compare_not_more_than"
}

slot0_0.eliteConditionCompareTip = function(slot0)
	return i18n(slot1_0[slot0])
end

slot0_0.EliteCondition2Name = function(slot0, ...)
	return i18n(slot0_0.eliteConditionTip[slot0], ...)
end

slot0_0.EliteConditionCompare = function(slot0, slot1, slot2)
	if slot0 == 0 then
		return slot1 == slot2
	elseif slot0 == 1 then
		return slot2 < slot1
	elseif slot0 == -1 then
		return slot1 < slot2
	elseif slot0 == 2 then
		return slot2 <= slot1
	elseif slot0 == -2 then
		return slot1 <= slot2
	else
		assert(false, "compare type error")
	end
end

slot0_0.attrNameTable = {
	[slot0_0.Durability] = "maxHP",
	[slot0_0.Cannon] = "cannonPower",
	[slot0_0.Torpedo] = "torpedoPower",
	[slot0_0.AntiAircraft] = "antiAirPower",
	[slot0_0.AntiSub] = "antiSubPower",
	[slot0_0.Air] = "airPower",
	[slot0_0.Reload] = "loadSpeed",
	[slot0_0.Hit] = "attackRating",
	[slot0_0.Speed] = "speed",
	[slot0_0.Luck] = "luck",
	[slot0_0.Dodge] = "dodgeRate",
	[slot0_0.OxyMax] = "oxyMax",
	[slot0_0.OxyCost] = "oxyCost",
	[slot0_0.OxyRecovery] = "oxyRecovery",
	[slot0_0.OxyRecoveryBench] = "oxyRecoveryBench",
	[slot0_0.OxyRecoverySurface] = "oxyRecoverySurface",
	[slot0_0.OxyAttackDuration] = "oxyAtkDuration",
	[slot0_0.OxyRaidDistance] = "raidDist"
}

slot0_0.ConvertBattleAttrName = function(slot0)
	if slot0_0.attrNameTable[slot0] then
		return slot0_0.attrNameTable[slot0]
	else
		return slot0
	end
end

slot0_0.PrimalAttr = {
	velocity = true,
	loadSpeed = true,
	antiSubPower = true,
	antiAirPower = true,
	dodgeRate = true,
	airPower = true,
	attackRating = true,
	cannonPower = true,
	torpedoPower = true
}

slot0_0.IsPrimalBattleAttr = function(slot0)
	return slot0_0.PrimalAttr[slot0]
end

return slot0_0
