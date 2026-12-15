local slot0_0
slot0_0 = class("Fleet", import(".BaseVO"))
slot0_0.C_TEAM_NAME = {
	vanguard = i18n("word_vanguard_fleet"),
	main = i18n("word_main_fleet"),
	submarine = i18n("word_sub_fleet")
}
slot0_0.DEFAULT_NAME = {
	i18n("ship_formationUI_fleetName1"),
	i18n("ship_formationUI_fleetName2"),
	i18n("ship_formationUI_fleetName3"),
	i18n("ship_formationUI_fleetName4"),
	i18n("ship_formationUI_fleetName5"),
	i18n("ship_formationUI_fleetName6"),
	[11] = i18n("ship_formationUI_fleetName11"),
	[12] = i18n("ship_formationUI_fleetName12"),
	[101] = i18n("ship_formationUI_exercise_fleetName"),
	[102] = i18n("ship_formationUI_fleetName_challenge"),
	[103] = i18n("ship_formationUI_fleetName_challenge_sub")
}
slot0_0.DEFAULT_NAME_FOR_DOCKYARD = {
	i18n("ship_formationUI_fleetName1"),
	i18n("ship_formationUI_fleetName2"),
	i18n("ship_formationUI_fleetName3"),
	i18n("ship_formationUI_fleetName4"),
	i18n("ship_formationUI_fleetName5"),
	i18n("ship_formationUI_fleetName6"),
	[11] = i18n("ship_formationUI_fleetName1"),
	[12] = i18n("ship_formationUI_fleetName2"),
	[101] = i18n("ship_formationUI_exercise_fleetName"),
	[102] = i18n("ship_formationUI_fleetName_challenge"),
	[103] = i18n("ship_formationUI_fleetName_challenge_sub")
}
slot0_0.DEFAULT_NAME_BOSS_ACT = {
	i18n("ship_formationUI_fleetName_easy"),
	i18n("ship_formationUI_fleetName_normal"),
	i18n("ship_formationUI_fleetName_hard"),
	i18n("ship_formationUI_fleetName_extra"),
	i18n("ship_formationUI_fleetName_sp"),
	[11] = i18n("ship_formationUI_fleetName_easy_ss"),
	[12] = i18n("ship_formationUI_fleetName_normal_ss"),
	[13] = i18n("ship_formationUI_fleetName_hard_ss"),
	[14] = i18n("ship_formationUI_fleetName_extra_ss"),
	[15] = i18n("ship_formationUI_fleetName_sp_ss")
}
slot0_0.DEFAULT_NAME_BOSS_SINGLE_ACT = {
	i18n("ship_formationUI_fleetName_easy"),
	i18n("ship_formationUI_fleetName_normal"),
	i18n("ship_formationUI_fleetName_hard"),
	i18n("ship_formationUI_fleetName_sp"),
	i18n("ship_formationUI_fleetName_extra"),
	[11] = i18n("ship_formationUI_fleetName_easy_ss"),
	[12] = i18n("ship_formationUI_fleetName_normal_ss"),
	[13] = i18n("ship_formationUI_fleetName_hard_ss"),
	[14] = i18n("ship_formationUI_fleetName_sp_ss"),
	[15] = i18n("ship_formationUI_fleetName_extra_ss")
}
slot0_0.DEFAULT_NAME_BOSS_SINGLE_VARIABLE_ACT = {
	i18n("ship_formationUI_fleetName_1"),
	i18n("ship_formationUI_fleetName_2"),
	i18n("ship_formationUI_fleetName_3"),
	i18n("ship_formationUI_fleetName_4"),
	i18n("ship_formationUI_fleetName_5"),
	i18n("ship_formationUI_fleetName_6"),
	i18n("ship_formationUI_fleetName_7"),
	i18n("ship_formationUI_fleetName_8"),
	i18n("ship_formationUI_fleetName_9"),
	i18n("ship_formationUI_fleetName_10"),
	i18n("ship_formationUI_fleetName_11"),
	i18n("ship_formationUI_fleetName_12"),
	i18n("ship_formationUI_fleetName_13")
}
slot0_0.DEFAULT_ELITE_NAME = {
	i18n("ship_formationUI_fleetName1"),
	i18n("ship_formationUI_fleetName2"),
	i18n("ship_formationUI_fleetName11"),
	i18n("ship_formationUI_fleetName13")
}
slot0_0.REGULAR_FLEET_ID = 1
slot0_0.REGULAR_FLEET_NUMS = 6
slot0_0.SUBMARINE_FLEET_ID = 11
slot0_0.SUBMARINE_FLEET_NUMS = 4
slot0_0.MEGA_SUBMARINE_FLEET_OFFSET = 100

slot0_0.Ctor = function(slot0, slot1)
	local slot2, slot3
	slot0.id = slot1.id
	slot0.name = slot1.name or ""
	slot0.defaultName = slot0_0.DEFAULT_NAME[slot0.id]

	slot0:updateShips(slot1.ship_list)

	slot0.commanderIds = {}
	slot2 = ipairs
	slot3 = slot1.commanders or {}

	for slot5, slot6 in slot2(slot3) do
		slot0.commanderIds[slot6.pos] = slot6.id
	end

	slot0.skills = {}

	slot0:updateCommanderSkills()
end

slot0_0.SeparateOut = function(slot0_1)
	return {
		id = slot0_1.id,
		name = slot0_1.name,
		ship_list = underscore.to_array(slot0_1.ships),
		commanders = underscore(slot0_1.commanderIds):chain():keys():map(function (slot0)
			return {
				pos = slot0,
				id = slot0_1.commanderIds[slot0]
			}
		end):value()
	}
end

slot0_0.isUnlock = function(slot0)
	local slot3, slot4, slot5
	slot2 = getProxy(ChapterProxy)
	slot3 = ({
		nil,
		nil,
		404,
		504,
		604,
		704
	})[slot0.id]

	if slot3 then
		slot5 = slot2
		slot4 = slot2.getChapterById(slot5, slot3)

		return slot4 and slot4:isClear(), i18n("formation_chapter_lock", string.sub(tostring(slot3), 1, 1), slot0.id)
	end

	return true
end

slot0_0.containShip = function(slot0, slot1)
	return table.contains(slot0.ships, slot1.id)
end

slot0_0.isFirstFleet = function(slot0)
	return slot0.id == slot0_0.REGULAR_FLEET_ID
end

slot0_0.outputCommanders = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.commanderIds) do
		assert(slot6, "id is nil")
		table.insert(slot1, {
			pos = slot5,
			id = slot6
		})
	end

	return slot1
end

slot0_0.clearCommanders = function(slot0)
	slot0.commanderIds = {}

	slot0:updateCommanderSkills()
end

slot0_0.getCommanders = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.commanderIds) do
		slot1[slot5] = getProxy(CommanderProxy):getCommanderById(slot6)
	end

	return slot1
end

slot0_0.getCommanderByPos = function(slot0, slot1)
	return slot0:getCommanders()[slot1]
end

slot0_0.updateCommanderByPos = function(slot0, slot1, slot2)
	if slot2 then
		slot0.commanderIds[slot1] = slot2.id
	else
		slot0.commanderIds[slot1] = nil
	end

	slot0:updateCommanderSkills()
end

slot0_0.getCommandersAddition = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in pairs(CommanderConst.PROPERTIES) do
		slot7 = 0

		for slot11, slot12 in pairs(slot0:getCommanders()) do
			slot7 = slot7 + slot12:getAbilitysAddition()[slot6]
		end

		if slot7 > 0 then
			table.insert(slot1, {
				attrName = slot6,
				value = slot7
			})
		end
	end

	return slot1
end

slot0_0.getCommandersTalentDesc = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0:getCommanders()) do
		for slot11, slot12 in pairs(slot6:getTalentsDesc()) do
			if slot1[slot11] then
				slot1[slot11].value = slot1[slot11].value + slot12.value
			else
				slot1[slot11] = {
					name = slot11,
					value = slot12.value,
					type = slot12.type
				}
			end
		end
	end

	return slot1
end

slot0_0.findCommanderBySkillId = function(slot0, slot1_1)
	for slot6, slot7 in pairs(slot0:getCommanders()) do
		if _.any(slot7:getSkills(), function (slot0)
			return _.any(slot0:getTacticSkill(), function (slot0)
				return slot0 == slot1_1
			end)
		end) then
			return slot7
		end
	end
end

slot0_0.updateCommanderSkills = function(slot0)
	local slot1, slot2
	slot1 = #slot0.skills

	while slot1 > 0 do
		slot2 = slot0.skills[slot1]

		if not slot0:findCommanderBySkillId(slot2.id) and slot2:GetSystem() == FleetSkill.SystemCommanderNeko then
			table.remove(slot0.skills, slot1)
		end

		slot1 = slot1 - 1
	end

	for slot6, slot7 in pairs(slot0:getCommanders()) do
		for slot11, slot12 in ipairs(slot7:getSkills()) do
			for slot16, slot17 in ipairs(slot12:getTacticSkill()) do
				table.insert(slot0.skills, FleetSkill.New(FleetSkill.SystemCommanderNeko, slot17))
			end
		end
	end
end

slot0_0.buildBattleBuffList = function(slot0)
	local slot1, slot4, slot11, slot16, slot17
	slot1 = {}
	slot2, slot3 = FleetSkill.triggerSkill(slot0, FleetSkill.TypeBattleBuff)

	if slot2 and #slot2 > 0 then
		slot4 = {}

		for slot8, slot9 in ipairs(slot2) do
			slot11 = slot0:findCommanderBySkillId(slot3[slot8].id)
			slot4[slot11] = slot4[slot11] or {}

			table.insert(slot4[slot11], slot9)
		end

		for slot8, slot9 in pairs(slot4) do
			table.insert(slot1, {
				slot8,
				slot9
			})
		end
	end

	for slot8, slot9 in pairs(slot0:getCommanders()) do
		for slot14, slot15 in ipairs(slot9:getTalents()) do
			slot16 = slot15:getBuffsAddition()

			if #slot16 > 0 then
				slot17 = nil

				for slot21, slot22 in ipairs(slot1) do
					if slot22[1] == slot9 then
						slot17 = slot22[2]

						break
					end
				end

				if not slot17 then
					slot17 = {}

					table.insert(slot1, {
						slot9,
						slot17
					})
				end

				for slot21, slot22 in ipairs(slot16) do
					table.insert(slot17, slot22)
				end
			end
		end
	end

	return slot1
end

slot0_0.getSkills = function(slot0)
	return slot0.skills
end

slot0_0.getShipIds = function(slot0)
	local slot1
	slot1 = {}

	for slot6, slot7 in ipairs({
		slot0.mainShips,
		slot0.vanguardShips,
		slot0.subShips
	}) do
		for slot11, slot12 in ipairs(slot7) do
			table.insert(slot1, slot12)
		end
	end

	return slot1
end

slot0_0.GetRawShipIds = function(slot0)
	return slot0.ships
end

slot0_0.GetRawCommanderIds = function(slot0)
	return slot0.commanderIds
end

slot0_0.findSkills = function(slot0, slot1_1)
	return _.filter(slot0:getSkills(), function (slot0)
		return slot0:GetType() == slot1_1
	end)
end

slot0_0.updateShips = function(slot0, slot1)
	local slot8
	slot0.ships = {}
	slot0.vanguardShips = {}
	slot0.mainShips = {}
	slot0.subShips = {}
	slot2 = getProxy(BayProxy)

	for slot6, slot7 in ipairs(slot1) do
		slot8 = slot2:getShipById(slot7)

		if slot8 then
			slot0:insertShip(slot8, nil, slot8:getTeamType())
		end
	end
end

slot0_0.switchShip = function(slot0, slot1, slot2, slot3)
	local slot5
	slot4 = slot0:getTeamByName(slot1)
	slot5 = slot4[slot3]
	slot4[slot3] = slot4[slot2]
	slot4[slot2] = slot5
end

slot0_0.getShipPos = function(slot0, slot1)
	local slot2
	if not slot1 then
		return
	end

	slot2 = slot1:getTeamType()

	return table.indexof(slot0:getTeamByName(slot2), slot1.id) or -1, slot2
end

slot0_0.getTeamByName = function(slot0, slot1)
	if slot1 == TeamType.Vanguard then
		return slot0.vanguardShips
	elseif slot1 == TeamType.Main then
		return slot0.mainShips
	elseif slot1 == TeamType.Submarine then
		return slot0.subShips
	end
end

slot0_0.CanInsertShip = function(slot0, slot1, slot2)
	if slot0:isFull() or slot0:containShip(slot1) or not slot1:isAvaiable() or TeamType.GetTeamShipMax(slot2) <= #slot0:getTeamByName(slot2) then
		return false
	end

	return true
end

slot0_0.insertShip = function(slot0, slot1, slot2, slot3)
	local slot4
	if not slot0:CanInsertShip(slot1, slot3) then
		errorMsg("fleet insert error")
		pg.TipsMgr.GetInstance():ShowTips("fleet insert error")
	else
		slot4 = slot0:getTeamByName(slot3)
		slot2 = slot2 or #slot4 + 1

		table.insert(slot4, slot2, slot1.id)
		table.insert(slot0.ships, (slot3 == TeamType.Main and #slot0.vanguardShips or 0) + slot2, slot1.id)
	end
end

slot0_0.canRemove = function(slot0, slot1)
	slot2, slot3 = slot0:getShipPos(slot1)

	if slot2 > 0 and #(slot0:getTeamByName(slot3) or {}) == 1 and slot0:isFirstFleet() then
		return false
	else
		return true
	end
end

slot0_0.isRegularFleet = function(slot0)
	return slot0_0.SUBMARINE_FLEET_ID <= slot0.id and slot0.id < slot0_0.SUBMARINE_FLEET_ID + slot0_0.SUBMARINE_FLEET_NUMS or slot0_0.REGULAR_FLEET_ID <= slot0.id and slot0.id < slot0_0.REGULAR_FLEET_ID + slot0_0.REGULAR_FLEET_NUMS
end

slot0_0.isSubmarineFleet = function(slot0)
	return slot0_0.SUBMARINE_FLEET_ID <= slot0.id and slot0.id < slot0_0.SUBMARINE_FLEET_ID + slot0_0.SUBMARINE_FLEET_NUMS
end

slot0_0.isPVPFleet = function(slot0)
	return slot0.id == FleetProxy.PVP_FLEET_ID
end

slot0_0.getFleetType = function(slot0)
	assert(false)
end

slot0_0.removeShip = function(slot0, slot1)
	local slot2
	assert(slot0:containShip(slot1), "ship are not in fleet")

	slot2 = slot1.id

	for slot6, slot7 in ipairs(slot0.ships) do
		if slot7 == slot2 then
			table.remove(slot0.ships, slot6)

			break
		end
	end

	for slot6, slot7 in ipairs(slot0.vanguardShips) do
		if slot7 == slot2 then
			return table.remove(slot0.vanguardShips, slot6), TeamType.Vanguard
		end
	end

	for slot6, slot7 in ipairs(slot0.mainShips) do
		if slot7 == slot2 then
			return table.remove(slot0.mainShips, slot6), TeamType.Main
		end
	end

	for slot6, slot7 in ipairs(slot0.subShips) do
		if slot7 == slot2 then
			return table.remove(slot0.subShips, slot6), TeamType.Submarine
		end
	end

	return nil
end

slot0_0.isFull = function(slot0)
	local slot1
	slot1 = slot0:getFleetType()

	if slot1 == FleetType.Normal then
		assert(#slot0.vanguardShips <= TeamType.VanguardMax and #slot0.mainShips <= TeamType.MainMax)

		return #slot0.vanguardShips == TeamType.VanguardMax and #slot0.mainShips == TeamType.MainMax
	elseif slot1 == FleetType.Submarine then
		assert(#slot0.subShips <= TeamType.SubmarineMax)

		return #slot0.subShips == TeamType.SubmarineMax
	end

	return false
end

slot0_0.isEmpty = function(slot0)
	return #slot0.ships == 0
end

slot0_0.isCommanderEmpty = function(slot0)
	for slot4, slot5 in pairs(slot0.commanderIds) do
		if slot5 and slot5 ~= 0 then
			return false
		end
	end

	return true
end

slot0_0.isLegalToFight = function(slot0)
	local slot1
	slot1 = slot0:getFleetType()

	if slot1 == FleetType.Normal then
		if #slot0.vanguardShips == 0 then
			return TeamType.Vanguard, 1
		elseif #slot0.mainShips == 0 then
			return TeamType.Main, 1
		end
	elseif slot1 == FleetType.Submarine and #slot0.subShips == 0 then
		return TeamType.Submarine, 1
	end

	return true
end

slot0_0.getSkillNum = function(slot0)
	local slot2, slot5, slot23
	slot2 = {}

	for slot6, slot7 in pairs({
		"zhupao",
		"yulei",
		"fangkongpao",
		"jianzaiji"
	}) do
		slot2[slot7] = 0
	end

	slot4 = getProxy(BayProxy):getRawData()
	slot5 = ys.Battle.BattleConst.EquipmentType

	for slot9, slot10 in ipairs(slot0.ships) do
		for slot14, slot15 in ipairs(slot4[slot10]:getActiveEquipments()) do
			if slot15 > 0 then
				for slot21, slot22 in ipairs(Equipment.New({
					id = slot15
				}):getConfig("weapon_id")) do
					if slot22 > 0 then
						slot23 = pg.weapon_property[slot22].type

						if slot23 == slot5.POINT_HIT_AND_LOCK then
							slot2.zhupao = slot2.zhupao + 1
						elseif slot23 == slot5.TORPEDO or slot23 == slot5.MANUAL_TORPEDO then
							slot2.yulei = slot2.yulei + 1
						elseif slot23 == slot5.ANTI_AIR then
							slot2.fangkongpao = slot2.fangkongpao + 1
						elseif slot23 == slot5.INTERCEPT_AIRCRAFT then
							slot2.jianzaiji = slot2.jianzaiji + 1
						end
					end
				end
			end
		end
	end

	return slot2
end

slot0_0.GetPropertiesSum = function(slot0)
	local slot1
	slot1 = {
		cannon = 0,
		antiAir = 0,
		air = 0,
		torpedo = 0
	}
	slot2 = getProxy(BayProxy):getRawData()

	for slot6, slot7 in ipairs(slot0.ships) do
		slot8 = slot2[slot7]:getProperties(slot0:getCommanders())
		slot1.cannon = slot1.cannon + math.floor(slot8.cannon)
		slot1.torpedo = slot1.torpedo + math.floor(slot8.torpedo)
		slot1.antiAir = slot1.antiAir + math.floor(slot8.antiaircraft)
		slot1.air = slot1.air + math.floor(slot8.air)
	end

	return slot1
end

slot0_0.GetCostSum = function(slot0)
	local slot1, slot3
	slot1 = {
		gold = 0,
		oil = 0
	}
	slot2 = slot0:getStartCost()
	slot3 = slot0:getEndCost()

	if slot0:getFleetType() == FleetType.Submarine then
		slot1.oil = slot3.oil
	else
		slot1.oil = slot2.oil + slot3.oil
	end

	return slot1
end

slot0_0.getStartCost = function(slot0)
	local slot1
	slot1 = {
		gold = 0,
		oil = 0
	}
	slot2 = getProxy(BayProxy):getRawData()

	for slot6, slot7 in ipairs(slot0.ships) do
		slot1.oil = slot1.oil + slot2[slot7]:getStartBattleExpend()
	end

	return slot1
end

slot0_0.getEndCost = function(slot0)
	local slot1
	slot1 = {
		gold = 0,
		oil = 0
	}
	slot2 = getProxy(BayProxy):getRawData()

	for slot6, slot7 in ipairs(slot0.ships) do
		slot1.oil = slot1.oil + slot2[slot7]:getEndBattleExpend()
	end

	return slot1
end

slot0_0.GetGearScoreSum = function(slot0, slot1)
	local slot3
	slot2 = nil
	slot2 = (slot1 ~= nil or slot0.ships) and slot0:getTeamByName(slot1)
	slot3 = 0
	slot4 = getProxy(BayProxy):getRawData()

	for slot8, slot9 in ipairs(slot2) do
		slot3 = slot3 + slot4[slot9]:getShipCombatPower(slot0:getCommanders())
	end

	return slot3
end

slot0_0.GetEnergyStatus = function(slot0)
	local slot2, slot5, slot1_1, slot3_1, slot4_1
	slot1_1 = false
	slot2 = ""
	slot3_1 = ""
	slot4_1 = getProxy(BayProxy)

	slot5 = function(slot0)
		local slot5
		for slot4 = 1, 3 do
			if slot0[slot4] then
				slot5 = slot4_1:getShipById(slot0[slot4])

				if slot5.energy == Ship.ENERGY_LOW then
					slot1_1 = true
					slot3_1 = slot3_1 .. "「" .. slot5:getConfig("name") .. "」"
				end
			end
		end
	end

	slot5(slot0.mainShips)
	slot5(slot0.vanguardShips)
	slot5(slot0.subShips)

	if slot1_1 then
		slot2 = slot0:GetName()
	end

	return slot1_1, i18n("ship_energy_low_warn", slot2, slot3_1)
end

slot0_0.genRobotDataString = function(slot0)
	local slot2, slot3
	slot2 = getProxy(BayProxy):getRawData()
	slot3 = "99999,"

	for slot7 = 1, 3 do
		if slot0.vanguardShips[slot7] and slot0.vanguardShips[slot7] > 0 then
			slot11 = slot2[slot0.vanguardShips[slot7]].level
			slot12 = ",\"{"
			slot3 = slot3 .. slot2[slot0.vanguardShips[slot7]].configId .. "," .. slot11 .. slot12

			for slot11, slot12 in pairs(slot2[slot0.vanguardShips[slot7]]:getActiveEquipments()) do
				slot3 = slot3 .. (slot12 and slot12.id or 0)

				if slot11 < 5 then
					slot3 = slot3 .. ","
				end
			end

			slot3 = slot3 .. "}\","
		else
			slot3 = slot3 .. "" .. "," .. "" .. ",{" .. "},"
		end
	end

	for slot7 = 1, 3 do
		if slot0.mainShips[slot7] and slot0.mainShips[slot7] > 0 then
			slot11 = slot2[slot0.mainShips[slot7]].level
			slot12 = ",\"{"
			slot3 = slot3 .. slot2[slot0.mainShips[slot7]].configId .. "," .. slot11 .. slot12

			for slot11, slot12 in pairs(slot2[slot0.mainShips[slot7]]:getActiveEquipments()) do
				slot3 = slot3 .. (slot12 and slot12.id or 0)

				if slot11 < 5 then
					slot3 = slot3 .. ","
				end
			end

			slot3 = slot3 .. "}\","
		else
			slot3 = slot3 .. "" .. "," .. "" .. ",{" .. "},"
		end
	end

	return slot3 .. math.floor(slot0:GetGearScoreSum(TeamType.Vanguard) + slot0:GetGearScoreSum(TeamType.Main)) .. ","
end

slot0_0.getIndex = function(slot0)
	if slot0_0.SUBMARINE_FLEET_ID <= slot0.id and slot0.id < slot0_0.SUBMARINE_FLEET_ID + slot0_0.SUBMARINE_FLEET_NUMS then
		return slot0.id - slot0_0.SUBMARINE_FLEET_ID + 1
	elseif slot0_0.REGULAR_FLEET_ID <= slot0.id and slot0.id < slot0_0.REGULAR_FLEET_ID + slot0_0.REGULAR_FLEET_NUMS then
		return slot0.id - slot0_0.REGULAR_FLEET_ID + 1
	end

	return slot0.id
end

slot0_0.getShipCount = function(slot0)
	return #slot0.ships
end

slot0_0.avgLevel = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.ships) do
		slot1 = getProxy(BayProxy):getShipById(slot6).level + slot1
	end

	return math.floor(slot1 / #slot0.ships)
end

slot0_0.clearFleet = function(slot0)
	slot2 = getProxy(BayProxy)

	for slot6, slot7 in ipairs(Clone(slot0.ships)) do
		slot0:removeShip(slot2:getShipById(slot7))
	end
end

slot0_0.EnergyCheck = function(slot0, slot1, slot2_1, slot3, slot4)
	local slot5, slot6, slot7
	slot4 = slot4 or "ship_energy_low_warn"
	slot5 = {}

	for slot9, slot10 in ipairs(slot0) do
		if slot10.energy == Ship.ENERGY_LOW then
			table.insert(slot5, slot10)
		end
	end

	if #slot5 > 0 then
		slot6 = ""
		slot5 = _.map(slot5, function (slot0)
			return "「" .. slot0:getConfig("name") .. "」"
		end)

		if PLATFORM_CODE ~= PLATFORM_US or #slot5 == 1 then
			for slot10, slot11 in ipairs(slot5) do
				slot6 = slot6 .. slot11
			end
		else
			if slot4 == "ship_energy_low_warn_no_exp" or slot4 == "ship_energy_low_warn" or slot4 == "ship_energy_low_desc" then
				slot4 = "multiple_" .. slot4
			end

			for slot10 = 1, #slot5 - 2 do
				slot6 = slot6 .. slot5[slot10] .. ", "
			end

			slot6 = slot6 .. slot5[#slot5 - 1] .. " and " .. slot5[#slot5]
		end

		existCall(slot3, false)

		slot7 = pg.MsgboxMgr.GetInstance()

		slot7:ShowMsgBox({
			content = i18n(slot4, slot1, slot6),
			onYes = function ()
				slot2_1(true)
			end,
			onNo = function ()
				slot2_1(false)
			end
		})
	else
		existCall(slot3, true)
		slot2_1(true)
	end
end

slot0_0.getFleetAirDominanceValue = function(slot0)
	local slot3, slot1_1, slot2_1
	slot1_1 = getProxy(BayProxy)
	slot2_1 = slot0:getCommanders()
	slot3 = 0

	for slot7, slot8 in ipairs(slot0.ships) do
		slot3 = (function (slot0, slot1)
			return slot0 + calcAirDominanceValue(slot1_1:getShipById(slot1), slot2_1)
		end)(slot3, slot8)
	end

	return slot3
end

slot0_0.RemoveUnusedItems = function(slot0)
	local slot4
	slot2 = getProxy(BayProxy)

	for slot6, slot7 in ipairs(Clone(slot0.ships)) do
		if not slot2:getShipById(slot7) then
			slot0:removeShipById(slot7)
		end
	end

	slot3 = getProxy(CommanderProxy)
	slot4 = {}

	for slot8, slot9 in pairs(slot0.commanderIds) do
		if not slot3:getCommanderById(slot9) then
			table.insert(slot4, slot8)
		end
	end

	if #slot4 > 0 then
		for slot8, slot9 in pairs(slot4) do
			slot0.commanderIds[slot9] = nil
		end

		slot0.skills = {}

		slot0:updateCommanderSkills()
	end
end

slot0_0.removeShipById = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.ships) do
		if slot6 == slot1 then
			table.remove(slot0.ships, slot5)

			break
		end
	end

	for slot5, slot6 in ipairs(slot0.vanguardShips) do
		if slot6 == slot1 then
			return table.remove(slot0.vanguardShips, slot5), TeamType.Vanguard
		end
	end

	for slot5, slot6 in ipairs(slot0.mainShips) do
		if slot6 == slot1 then
			return table.remove(slot0.mainShips, slot5), TeamType.Main
		end
	end

	for slot5, slot6 in ipairs(slot0.subShips) do
		if slot6 == slot1 then
			return table.remove(slot0.subShips, slot5), TeamType.Submarine
		end
	end
end

slot0_0.HaveShipsInEvent = function(slot0)
	slot1 = getProxy(BayProxy):getRawData()

	for slot5, slot6 in ipairs(slot0.ships) do
		if slot1[slot6]:getFlag("inEvent") then
			return true, i18n("elite_disable_ship_escort")
		end
	end
end

slot0_0.GetFleetSonarRange = function(slot0)
	local slot2, slot4, slot5, slot6, slot12, slot13, slot14
	slot1 = getProxy(BayProxy)
	slot2 = 0
	slot3 = 0
	slot4 = 0
	slot5 = 0
	slot6 = ys.Battle.BattleConfig

	for slot10, slot11 in ipairs(slot0.ships) do
		slot12 = slot1:getShipById(slot11)

		if slot12 then
			slot13 = slot12:getShipType()
			slot14 = slot6.VAN_SONAR_PROPERTY[slot13]

			if slot14 then
				slot2 = math.max(slot2, Mathf.Clamp((slot12:getShipProperties()[AttributeType.AntiSub] or 0) / slot14.a - slot14.b, slot14.minRange, slot14.maxRange))
			end

			if table.contains(ShipType.MainShipType, slot13) then
				slot5 = slot5 + (slot12:getShipProperties()[AttributeType.AntiSub] or 0)
			end

			for slot18, slot19 in ipairs(slot12:getActiveEquipments()) do
				if slot19 then
					slot4 = slot4 + (slot19:getConfig("equip_parameters").range or 0)
				end
			end
		end
	end

	if slot2 ~= 0 then
		slot7 = slot6.MAIN_SONAR_PROPERTY
		slot3 = slot4 + Mathf.Clamp(slot5 / slot7.a, slot7.minRange, slot7.maxRange)
	end

	return slot2 + slot3
end

slot0_0.getInvestSums = function(slot0_1)
	local slot1_1
	slot1_1 = getProxy(BayProxy)

	return math.pow(_.reduce(slot0_1.ships, 0, function (slot0, slot1)
		local slot3
		slot3 = slot1_1:getShipById(slot1):getProperties(slot0_1:getCommanders())

		return slot0 + slot3[AttributeType.Air] + slot3[AttributeType.Dodge]
	end), 0.6666666666666666)
end

slot0_0.ExistActNpcShip = function(slot0)
	local slot7
	slot1 = getProxy(BayProxy)

	for slot5, slot6 in ipairs(slot0.ships) do
		slot7 = slot1:RawGetShipById(slot6)

		if slot7 and slot7:isActivityNpc() then
			return true
		end
	end

	return false
end

slot0_0.GetName = function(slot0)
	return noEmptyStr(slot0.name) or slot0_0.DEFAULT_NAME[slot0.id]
end

slot0_0.ChangeToElite = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1:getFleetType()
	slot2_1 = {
		id = slot0_1.id,
		[TeamType.FormShips] = {},
		[TeamType.FormCommander] = {
			0,
			0
		}
	}

	for slot6, slot7 in pairs(slot0_1.commanderIds) do
		slot2_1[TeamType.FormCommander][slot6] = slot7
	end

	switch(slot1, {
		[FleetType.Normal] = function ()
			slot2_1[TeamType.FormShips] = table.mergeArray(slot0_1.mainShips, slot0_1.vanguardShips)
		end,
		[FleetType.Submarine] = function ()
			slot2_1[TeamType.FormShips] = underscore.to_array(slot0_1.subShips)
		end,
		[FleetType.Support] = function ()
			slot2_1[TeamType.FormShips] = underscore.to_array(slot0_1.mainShips)
		end
	})

	return slot2_1, slot1
end

slot0_0.allClear = function(slot0)
	slot0:clearFleet()
	slot0:clearCommanders()
end

slot0_0.isAllEmpty = function(slot0)
	return slot0:isEmpty() and slot0:isCommanderEmpty()
end

return slot0_0
