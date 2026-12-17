local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0 = class("NewBattleResultDataExtender")

slot0.NeedCloseCamera = function(slot0)
	return slot0 ~= SYSTEM_BOSS_RUSH and slot0 ~= SYSTEM_BOSS_RUSH_EX and slot0 ~= SYSTEM_BOSS_RUSH_COLLABRATE and slot0 ~= SYSTEM_ACT_BOSS and slot0 ~= SYSTEM_WORLD_BOSS and slot0 ~= SYSTEM_BOSS_SINGLE and slot0 ~= SYSTEM_BOSS_SINGLE_VARIABLE
end

slot0.NeedVibrate = function(slot0)
	local slot1
	slot1 = SettingsConst.GetConfigSettingsActivate(SettingsConst.VibrateOnAutoBattle)

	return ys.Battle.BattleState.IsAutoBotActive() and slot1 and not slot0
end

slot0.NeedHelpMessage = function(slot0, slot1)
	if (slot0 == SYSTEM_SCENARIO or slot0 == SYSTEM_ROUTINE or slot0 == SYSTEM_SUB_ROUTINE or slot0 == SYSTEM_DUEL) and slot1 <= 0 then
		return true
	end

	return false
end

slot0.GetAutoSkipFlag = function(slot0, slot1)
	if slot1 == SYSTEM_SCENARIO or slot1 == SYSTEM_SCENARIO_SUB_STRIKE then
		return getProxy(ChapterProxy):GetChapterAutoFlag(getProxy(ChapterProxy):getActiveChapter().id) == 1
	elseif slot1 == SYSTEM_WORLD then
		return nowWorld().isAutoFight
	elseif slot1 == SYSTEM_TEST then
		return tobool(InDebugBattleLoop)
	end

	return slot0.autoSkipFlag or false
end

slot0.GetExpBuffs = function(slot0)
	slot1 = nil

	if slot0 == SYSTEM_SCENARIO or slot0 == SYSTEM_ROUTINE or slot0 == SYSTEM_ACT_BOSS or slot0 == SYSTEM_HP_SHARE_ACT_BOSS or slot0 == SYSTEM_SUB_ROUTINE or slot0 == SYSTEM_WORLD or slot0 == SYSTEM_BOSS_SINGLE or slot0 == SYSTEM_BOSS_SINGLE_VARIABLE then
		slot1 = _.detect(BuffHelper.GetBuffsByActivityType(ActivityConst.ACTIVITY_TYPE_BUFF), function (slot0)
			return slot0:getConfig("benefit_type") == "rookie_battle_exp"
		end)
	end

	return slot1
end

slot0.GetShipBuffs = function(slot0)
	slot1 = nil

	if slot0 == SYSTEM_SCENARIO or slot0 == SYSTEM_ROUTINE or slot0 == SYSTEM_ACT_BOSS or slot0 == SYSTEM_HP_SHARE_ACT_BOSS or slot0 == SYSTEM_SUB_ROUTINE or slot0 == SYSTEM_WORLD or slot0 == SYSTEM_BOSS_SINGLE or slot0 == SYSTEM_BOSS_SINGLE_VARIABLE then
		slot1 = getProxy(ActivityProxy):getBuffShipList()
	end

	return slot1
end

slot1_0 = function()
	local slot0, slot1, slot5
	slot0 = {}
	slot1 = getProxy(ChapterProxy):getActiveChapter()
	slot2 = slot1.fleet
	slot4 = slot2[TeamType.Vanguard]

	for slot8, slot9 in ipairs(slot2[TeamType.Main]) do
		table.insert(slot0, slot9)
	end

	for slot8, slot9 in ipairs(slot4) do
		table.insert(slot0, slot9)
	end

	slot5 = _.detect(slot1.fleets, function (slot0)
		return slot0:getFleetType() == FleetType.Submarine
	end)

	if slot5 then
		for slot10, slot11 in ipairs(slot5:getShipsByTeam(TeamType.Submarine, true)) do
			table.insert(slot0, slot11)
		end
	end

	return slot0
end

slot2_0 = function()
	local slot0, slot2, slot6
	slot0 = {}
	slot2 = nowWorld():GetActiveMap()
	slot3 = slot2:GetFleet()
	slot5 = slot3:GetTeamShipVOs(TeamType.Vanguard, true)

	for slot9, slot10 in ipairs(slot3:GetTeamShipVOs(TeamType.Main, true)) do
		table.insert(slot0, slot10)
	end

	for slot9, slot10 in ipairs(slot5) do
		table.insert(slot0, slot10)
	end

	slot6 = slot2:GetSubmarineFleet()

	if slot6 then
		for slot11, slot12 in ipairs(slot6:GetTeamShipVOs(TeamType.Submarine, true)) do
			table.insert(slot0, slot12)
		end
	end

	return slot0
end

slot3_0 = function(slot0)
	return getProxy(BayProxy):getShipsByFleet(nowWorld():GetBossProxy():GetFleet(slot0.bossId))
end

slot4_0 = function(slot0)
	local slot3
	slot1 = getProxy(FleetProxy):getActivityFleets()[slot0.actId]
	slot3 = getProxy(BayProxy):getShipsByFleet(slot1[slot0.mainFleetId])

	for slot9, slot10 in ipairs(getProxy(BayProxy):getShipsByFleet(slot1[slot0.mainFleetId + 10])) do
		table.insert(slot3, slot10)
	end

	return slot3
end

slot5_0 = function(slot0)
	local slot3
	slot1 = getProxy(FleetProxy):getActivityFleets()[slot0.actId]
	slot3 = getProxy(BayProxy):getShipsByFleet(slot1[slot0.mainFleetId])

	for slot9, slot10 in ipairs(getProxy(BayProxy):getShipsByFleet(slot1[slot0.mainFleetId + 100])) do
		table.insert(slot3, slot10)
	end

	return slot3
end

slot6_0 = function()
	local slot0, slot3
	slot0 = {}
	slot3 = getProxy(GuildProxy):getRawData():GetActiveEvent():GetBossMission()

	for slot8, slot9 in ipairs(slot3:GetMainFleet():GetShips()) do
		table.insert(slot0, slot9.ship)
	end

	for slot9, slot10 in ipairs(slot3:GetSubFleet():GetShips()) do
		table.insert(slot0, slot10.ship)
	end

	return slot0
end

slot7_0 = function(slot0)
	slot1 = slot0.actId
	slot3 = getProxy(ActivityProxy):getActivityById(slot1):GetSeriesData()

	assert(slot3)

	return getProxy(BayProxy):getShipsByFleet(getProxy(FleetProxy):getActivityFleets()[slot1][slot3:GetStageFleets(slot3:GetMode(), slot3:GetStaegLevel())])
end

slot8_0 = function(slot0)
	slot1 = {}

	table.insertto(slot1, getProxy(BayProxy):getShipsByFleet(getProxy(FleetProxy):getFleetById(FleetProxy.CHALLENGE_FLEET_ID)))
	table.insertto(slot1, getProxy(BayProxy):getShipsByFleet(getProxy(FleetProxy):getFleetById(FleetProxy.CHALLENGE_SUB_FLEET_ID)))

	return slot1
end

slot9_0 = function(slot0)
	return getProxy(BayProxy):getShipsByFleet(getProxy(FleetProxy):getFleetById(slot0.mainFleetId))
end

slot0.GetNewMainShips = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.system
	slot2 = {}

	if slot1 == SYSTEM_SCENARIO then
		slot2 = slot1_0()
	elseif slot1 == SYSTEM_WORLD then
		slot2 = slot2_0()
	elseif slot1 == SYSTEM_WORLD_BOSS then
		slot2 = slot3_0(slot0)
	elseif slot1 == SYSTEM_HP_SHARE_ACT_BOSS or slot1 == SYSTEM_ACT_BOSS or slot1 == SYSTEM_ACT_BOSS_SP or slot1 == SYSTEM_BOSS_EXPERIMENT or slot1 == SYSTEM_BOSS_SINGLE then
		slot2 = slot4_0(slot0)
	elseif slot1 == SYSTEM_BOSS_SINGLE_VARIABLE then
		slot2 = slot5_0(slot0)
	elseif slot1 == SYSTEM_GUILD then
		slot2 = slot6_0()
	elseif slot1 == SYSTEM_BOSS_RUSH or slot1 == SYSTEM_BOSS_RUSH_COLLABRATE or slot1 == SYSTEM_BOSS_RUSH_EX then
		slot2 = slot7_0(slot0)
	elseif slot1 ~= SYSTEM_DODGEM and slot1 ~= SYSTEM_SUBMARINE_RUN and slot1 ~= SYSTEM_REWARD_PERFORM and slot1 ~= SYSTEM_AIRFIGHT and slot1 ~= SYSTEM_SCENARIO_SUB_STRIKE and slot1 ~= SYSTEM_CARDPUZZLE then
		if slot1 == SYSTEM_CHALLENGE then
			-- Nothing
		elseif slot1 == SYSTEM_LIMIT_CHALLENGE then
			slot2 = slot8_0(slot0)
		else
			slot2 = slot9_0(slot0)
		end
	end

	slot3 = {}

	for slot7, slot8 in ipairs(slot2) do
		slot3[slot8.id] = slot8
	end

	return slot3
end

return slot0
