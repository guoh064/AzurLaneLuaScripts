local slot0_0
slot0_0 = class("FleetSkill", import(".BaseVO"))
slot0_0.SystemCommanderNeko = 1
slot0_0.TypeMoveSpeed = "move_speed"
slot0_0.TypeHuntingLv = "hunt_lv"
slot0_0.TypeAmbushDodge = "ambush_dodge"
slot0_0.TypeAirStrikeDodge = "airfight_doge"
slot0_0.TypeStrategy = "strategy"
slot0_0.TypeBattleBuff = "battle_buff"
slot0_0.TypeAttack = "attack"
slot0_0.TypeTorpedoPowerUp = "torpedo_power_up"
slot0_0.TriggerDDHead = "dd_head"
slot0_0.TriggerAroundEnemy = "around_enemy"
slot0_0.TriggerVanCount = "vang_count"
slot0_0.TriggerNekoPos = "pos"
slot0_0.TriggerAroundLand = "around_land"
slot0_0.TriggerAroundCombatAlly = "around_combat_ally"
slot0_0.TriggerShipCount = "count"
slot0_0.TriggerInSubTeam = "insubteam"

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.system = slot1
	slot0.id = slot2
	slot0.configId = slot0.id
end

slot0_0.GetSystem = function(slot0)
	return slot0.system
end

slot0_0.bindConfigTable = function(slot0)
	if slot0:GetSystem() == slot0_0.SystemCommanderNeko then
		return pg.commander_skill_effect_template
	end

	assert(false, "Do not support exception.")
end

slot0_0.GetType = function(slot0)
	if slot0:GetSystem() == slot0_0.SystemCommanderNeko then
		return slot0:getConfig("effect_type")
	end

	assert(false, "Do not support exception.")
end

slot0_0.GetArgs = function(slot0)
	if slot0:GetSystem() == slot0_0.SystemCommanderNeko then
		return slot0:getConfig("args")
	end

	assert(false, "Do not support exception.")
end

slot0_0.GetTriggers = function(slot0)
	if slot0:GetSystem() == slot0_0.SystemCommanderNeko then
		return slot0:getConfig("condition")
	end

	assert(false, "Do not support exception.")
end

slot0_0.triggerSkill = function(slot0_1, slot1)
	local slot2
	slot2 = _.filter(slot0_1:findSkills(slot1), function (slot0_2)
		return _.any(slot0_2:GetTriggers(), function (slot0)
			return slot0[1] == FleetSkill.TriggerInSubTeam and slot0[2] == 1
		end) == (slot0_1:getFleetType() == FleetType.Submarine) and _.all(slot0_2:GetTriggers(), function (slot0)
			return slot0_0.NoneChapterFleetCheck(slot0_1, slot0_2, slot0)
		end)
	end)

	return _.reduce(slot2, nil, function (slot0, slot1)
		slot3 = slot1:GetArgs()

		if slot1:GetType() == FleetSkill.TypeBattleBuff then
			slot0 = slot0 or {}

			table.insert(slot0, slot3[1])

			return slot0
		end
	end), slot2
end

slot0_0.NoneChapterFleetCheck = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot5
	slot3 = slot2_1[1]
	slot4 = getProxy(BayProxy)

	if slot3 == FleetSkill.TriggerDDHead then
		slot5 = slot4:getShipByTeam(slot0, TeamType.Vanguard)

		return #slot5 > 0 and ShipType.IsTypeQuZhu(slot5[1]:getShipType())
	elseif slot3 == FleetSkill.TriggerVanCount then
		slot5 = slot4:getShipByTeam(slot0, TeamType.Vanguard)

		return slot2_1[2] <= #slot5 and #slot5 <= slot2_1[3]
	elseif slot3 == FleetSkill.TriggerShipCount then
		slot5 = _.filter(slot4:getShipsByFleet(slot0), function (slot0)
			return table.contains(slot2_1[2], slot0:getShipType())
		end)

		return slot2_1[3] <= #slot5 and #slot5 <= slot2_1[4]
	elseif slot3 == FleetSkill.TriggerNekoPos then
		slot5 = slot0:findCommanderBySkillId(slot1.id)

		for slot9, slot10 in pairs(slot0:getCommanders()) do
			if slot5.id == slot10.id and slot9 == slot2_1[2] then
				return true
			end
		end
	elseif slot3 == FleetSkill.TriggerInSubTeam then
		return true
	else
		return false
	end
end

slot0_0.triggerMirrorSkill = function(slot0_1, slot1)
	local slot2
	slot2 = _.filter(slot0_1:findSkills(slot1), function (slot0_2)
		return _.any(slot0_2:GetTriggers(), function (slot0)
			return slot0[1] == FleetSkill.TriggerInSubTeam and slot0[2] == 1
		end) == (slot0_1:getFleetType() == FleetType.Submarine) and _.all(slot0_2:GetTriggers(), function (slot0)
			return slot0_0.MirrorFleetCheck(slot0_1, slot0_2, slot0)
		end)
	end)

	return _.reduce(slot2, nil, function (slot0, slot1)
		slot3 = slot1:GetArgs()

		if slot1:GetType() == FleetSkill.TypeBattleBuff then
			slot0 = slot0 or {}

			table.insert(slot0, slot3[1])

			return slot0
		end
	end), slot2
end

slot0_0.MirrorFleetCheck = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot5
	slot3 = slot2_1[1]
	slot4 = getProxy(BayProxy)

	if slot3 == FleetSkill.TriggerDDHead then
		slot5 = slot0:getShipsByTeam(TeamType.Vanguard, false)

		return #slot5 > 0 and ShipType.IsTypeQuZhu(slot5[1]:getShipType())
	elseif slot3 == FleetSkill.TriggerVanCount then
		slot5 = slot0:getShipsByTeam(TeamType.Vanguard, false)

		return slot2_1[2] <= #slot5 and #slot5 <= slot2_1[3]
	elseif slot3 == FleetSkill.TriggerShipCount then
		slot5 = _.filter(slot0:getShips(false), function (slot0)
			return table.contains(slot2_1[2], slot0:getShipType())
		end)

		return slot2_1[3] <= #slot5 and #slot5 <= slot2_1[4]
	elseif slot3 == FleetSkill.TriggerNekoPos then
		slot5 = slot0:findCommanderBySkillId(slot1.id)

		for slot9, slot10 in pairs(slot0:getCommanders()) do
			if slot5.id == slot10.id and slot9 == slot2_1[2] then
				return true
			end
		end
	elseif slot3 == FleetSkill.TriggerInSubTeam then
		return true
	else
		return false
	end
end

slot0_0.GuildBossTriggerSkill = function(slot0_1, slot1)
	local slot2
	slot2 = _.filter(slot0_1:findSkills(slot1), function (slot0_2)
		return _.any(slot0_2:GetTriggers(), function (slot0)
			return slot0[1] == FleetSkill.TriggerInSubTeam and slot0[2] == 1
		end) == (slot0_1:getFleetType() == FleetType.Submarine) and _.all(slot0_2:GetTriggers(), function (slot0)
			return slot0_0.GuildBossFleetCheck(slot0_1, slot0_2, slot0)
		end)
	end)

	return _.reduce(slot2, nil, function (slot0, slot1)
		slot3 = slot1:GetArgs()

		if slot1:GetType() == FleetSkill.TypeBattleBuff then
			slot0 = slot0 or {}

			table.insert(slot0, slot3[1])

			return slot0
		end
	end), slot2
end

slot0_0.GuildBossFleetCheck = function(slot0, slot1, slot2_1)
	local slot3, slot4
	slot3 = slot2_1[1]

	if slot3 == FleetSkill.TriggerDDHead then
		slot4 = slot0:GetTeamTypeShips(TeamType.Vanguard)

		return #slot4 > 0 and ShipType.IsTypeQuZhu(slot4[1]:getShipType())
	elseif slot3 == FleetSkill.TriggerVanCount then
		slot4 = slot0:GetTeamTypeShips(TeamType.Vanguard)

		return slot2_1[2] <= #slot4 and #slot4 <= slot2_1[3]
	elseif slot3 == FleetSkill.TriggerShipCount then
		slot4 = _.filter(slot0:GetShips(), function (slot0)
			return table.contains(slot2_1[2], slot0.ship:getShipType())
		end)

		return slot2_1[3] <= #slot4 and #slot4 <= slot2_1[4]
	elseif slot3 == FleetSkill.TriggerNekoPos then
		slot4 = slot0:findCommanderBySkillId(slot1.id)

		for slot8, slot9 in pairs(slot0:getCommanders()) do
			if slot4.id == slot9.id and slot8 == slot2_1[2] then
				return true
			end
		end
	elseif slot3 == FleetSkill.TriggerInSubTeam then
		return true
	else
		return false
	end
end

return slot0_0
