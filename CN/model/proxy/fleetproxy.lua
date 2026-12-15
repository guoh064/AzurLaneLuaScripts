local slot0_0
slot0_0 = class("FleetProxy", import(".NetProxy"))
slot0_0.FLEET_ADDED = "fleet added"
slot0_0.FLEET_UPDATED = "fleet updated"
slot0_0.FLEET_RENAMED = "fleet renamed"
slot0_0.PVP_FLEET_ID = 101
slot0_0.CHALLENGE_FLEET_ID = 102
slot0_0.CHALLENGE_SUB_FLEET_ID = 103

slot0_0.register = function(slot0_1)
	slot0_1.extraFleets = {}
	slot0_1.activityFleetData = {}

	slot0_1:on(12101, function (slot0)
		local slot4, slot6
		slot0_1.data = {}

		for slot4, slot5 in ipairs(slot0.group_list) do
			slot6 = slot0_0.CreateFleet(slot5)

			slot6:display("loaded")

			slot0_1.data[slot6.id] = slot6

			slot0_1:CommanderManualTaskProgressAdd(slot6)
		end

		for slot4 = 1, FormationUI.MAX_FLEET_NUM do
			if not slot0_1.data[slot4] then
				slot0_1.data[slot4] = slot0_0.CreateFleet({
					name = "",
					id = slot4,
					ship_list = {},
					commanders = {}
				})
			end
		end

		slot4 = ""

		for slot4, slot5 in pairs({
			[slot0_0.PVP_FLEET_ID] = "",
			[slot0_0.CHALLENGE_FLEET_ID] = "",
			[slot0_0.CHALLENGE_SUB_FLEET_ID] = slot4
		}) do
			if not slot0_1.data[slot4] then
				slot0_1.data[slot4] = slot0_0.CreateFleet({
					id = slot4,
					name = slot5,
					ship_list = {},
					commanders = {}
				})
			end
		end

		for slot4, slot5 in ipairs({
			slot0_0.CHALLENGE_FLEET_ID,
			slot0_0.CHALLENGE_SUB_FLEET_ID
		}) do
			slot0_1.extraFleets[slot5] = slot0_1.data[slot5]
			slot0_1.data[slot5] = nil
		end

		if LOCK_SUBMARINE then
			for slot4, slot5 in pairs(slot0_1.data) do
				if slot5.id == 11 or slot5.id == 12 then
					slot0_1.data[slot4] = nil
				end
			end
		end

		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inFleet")
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inPvP")
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inChallenge")
	end)
	slot0_1:on(12106, function (slot0)
		local slot1
		slot1 = slot0_0.CreateFleet(slot0.group)

		if slot0_1.data[slot1.id] then
			slot0_1:updateFleet(slot1)
		else
			slot0_1:addFleet(slot1)
		end
	end)
end

slot0_0.CreateFleet = function(slot0)
	local slot1, slot2
	slot1 = slot0.id
	slot2 = CreateShell(slot0)
	slot2.fleetType = FleetType.Normal

	if Fleet.REGULAR_FLEET_ID <= slot1 and slot1 < Fleet.REGULAR_FLEET_ID + Fleet.REGULAR_FLEET_NUMS then
		if slot1 == Fleet.REGULAR_FLEET_ID then
			slot2.saveLastShipFlag = true
		end
	elseif Fleet.SUBMARINE_FLEET_ID <= slot1 and slot1 < Fleet.SUBMARINE_FLEET_ID + Fleet.SUBMARINE_FLEET_NUMS then
		slot2.fleetType = FleetType.Submarine
	elseif slot1 == FleetProxy.PVP_FLEET_ID then
		slot2.saveLastShipFlag = true
	elseif slot1 == FleetProxy.CHALLENGE_FLEET_ID then
		-- Nothing
	elseif slot1 == FleetProxy.CHALLENGE_SUB_FLEET_ID then
		slot2.fleetType = FleetType.Submarine
	end

	return TypedFleet.New(slot2)
end

slot0_0.addFleet = function(slot0, slot1)
	assert(isa(slot1, Fleet), "should be an instance of Fleet")
	assert(slot0.data[slot1.id] == nil, "fleet already exist, use updateFleet() instead")

	slot0.data[slot1.id] = slot1:clone()

	slot0.data[slot1.id]:display("added")
	pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inFleet")
	pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inPvP")
	slot0.facade:sendNotification(slot0_0.FLEET_ADDED, slot1:clone())
end

slot0_0.updateFleet = function(slot0, slot1)
	assert(isa(slot1, Fleet), "should be an instance of Fleet")

	if slot0.data[slot1.id] ~= nil then
		slot0.data[slot1.id] = slot1:clone()

		slot0.data[slot1.id]:display("updated")
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inFleet")
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inPvP")
		slot0:CommanderManualTaskProgressAdd(slot1)
	elseif slot0.extraFleets[slot1.id] ~= nil then
		slot0.extraFleets[slot1.id] = slot1

		slot0.extraFleets[slot1.id]:display("updated")
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inChallenge")
	else
		assert(false, "fleet should exist")
	end

	slot0.facade:sendNotification(slot0_0.FLEET_UPDATED, slot1.id)
end

slot0_0.saveEdittingFleet = function(slot0)
	if slot0.editSrcCache == nil then
		slot0.editSrcCache = Clone(slot0.data)
	end

	if slot0.EdittingFleet ~= nil then
		slot0.data[slot0.EdittingFleet.id] = slot0.EdittingFleet

		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inFleet")
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inPvP")
	end
end

slot0_0.commitEdittingFleet = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	if slot0_1.EdittingFleet ~= nil then
		table.insert(slot2, function (slot0_2)
			slot0_1.facade:sendNotification(GAME.UPDATE_FLEET, {
				fleet = slot0_1.EdittingFleet,
				callback = function ()
					slot0_1.editSrcCache = nil
					slot0_1.EdittingFleet = nil

					slot0_2()
				end
			})
		end)
	end

	seriesAsync(slot2, function ()
		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.abortEditting = function(slot0)
	if slot0.editSrcCache then
		slot0.data = slot0.editSrcCache
		slot0.editSrcCache = nil
	end

	slot0.EdittingFleet = nil
end

slot0_0.syncFleet = function(slot0)
	for slot4, slot5 in ipairs(slot0.data) do
		slot0.facade:sendNotification(GAME.UPDATE_FLEET, {
			fleet = slot5
		})
	end
end

slot0_0.getCount = function(slot0)
	return table.getCount(slot0.data)
end

slot0_0.getFleetById = function(slot0, slot1)
	if slot0.data[slot1] ~= nil then
		return slot0.data[slot1]:clone()
	end

	if slot0.extraFleets[slot1] then
		return slot0.extraFleets[slot1]
	end

	return nil
end

slot0_0.getAllShipIds = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot0.data) do
		if not slot1 or slot7:isRegularFleet() then
			for slot11, slot12 in ipairs(slot7.ships) do
				table.insert(slot2, slot12)
			end
		end
	end

	return slot2
end

slot0_0.getFirstFleetShipCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.data[1].ships) do
		slot1 = slot1 + 1
	end

	return slot1
end

slot0_0.GetRegularFleets = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		if slot6:isRegularFleet() then
			slot1[slot5] = Clone(slot6)
		end
	end

	return slot1
end

slot0_0.inPvPFleet = function(slot0, slot1)
	if slot0.data[FleetProxy.PVP_FLEET_ID]:containShip(slot1) then
		return true
	end

	return false
end

slot0_0.GetRegularFleetByShip = function(slot0, slot1)
	slot5 = Ship

	assert(isa(slot1, slot5), "should be an instance of Ship")

	for slot5, slot6 in pairs(slot0.data) do
		if slot6:isRegularFleet() and slot6:containShip(slot1) then
			return slot6:clone()
		end
	end

	return nil
end

slot0_0.renameFleet = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:getFleetById(slot1)

	assert(slot3 ~= nil, "fleet should exist")

	slot3.name = slot2

	slot0:updateFleet(slot3)
	slot0.facade:sendNotification(slot0_0.FLEET_RENAMED, slot3:clone())
end

slot0_0.getCommandersInFleet = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		if slot6:isRegularFleet() then
			for slot10, slot11 in pairs(slot6:getCommanders()) do
				table.insert(slot1, slot11.id)
			end
		end
	end

	return slot1
end

slot0_0.getCommanders = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		if slot6:isRegularFleet() then
			for slot10, slot11 in pairs(slot6:getCommanders()) do
				table.insert(slot1, {
					fleetId = slot6.id,
					pos = slot10,
					commanderId = slot11.id
				})
			end
		end
	end

	return slot1
end

slot0_0.GetExtraCommanders = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.extraFleets) do
		for slot10, slot11 in pairs(slot6:getCommanders()) do
			table.insert(slot1, {
				fleetId = slot6.id,
				pos = slot10,
				commanderId = slot11.id
			})
		end
	end

	return slot1
end

slot0_0.getActivityFleets = function(slot0)
	return slot0.activityFleetData
end

slot0_0.addActivityFleet = function(slot0, slot1_1, slot2)
	local slot3, slot4, slot5, slot6, slot9, slot10, slot11, slot12, slot13, slot15, slot16, slot7_1, slot8_1
	slot3 = slot1_1.id

	if not slot0.activityFleetData[slot3] then
		slot0.activityFleetData[slot3] = {}
	end

	slot4 = slot0.activityFleetData[slot3]
	slot5 = getProxy(BayProxy)
	slot6, slot7_1 = nil
	slot8_1 = pg.activity_template[slot3]

	slot9 = function()
		local slot1_2
		if slot7_1 then
			return slot7_1
		end

		slot1_2 = slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB and CollabrateBossRushSeriesData or BossRushSeriesData
		slot7_1 = _.map(slot1_1:GetActiveSeriesIds(), function (slot0)
			return table.lastof(slot1_2.New({
				id = slot0,
				actId = slot1_1.id
			}):GetFleetIds())
		end)

		return slot7_1
	end

	for slot13, slot14 in ipairs(slot2) do
		slot15 = CreateShell(slot14)

		if slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSSRUSH then
			slot15.fleetType = table.contains(slot9(), slot14.id) and FleetType.Submarine or FleetType.Normal
		elseif slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2 then
			slot15.fleetType = Fleet.SUBMARINE_FLEET_ID <= slot14.id and FleetType.Submarine or FleetType.Normal
		elseif slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSSSINGLE then
			slot15.fleetType = Fleet.SUBMARINE_FLEET_ID <= slot14.id and FleetType.Submarine or FleetType.Normal
		elseif slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE then
			slot15.fleetType = Fleet.MEGA_SUBMARINE_FLEET_OFFSET <= slot14.id and FleetType.Submarine or FleetType.Normal
		elseif slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB then
			slot15.fleetType = table.contains(slot9(), slot14.id) and FleetType.Submarine or FleetType.Normal
		else
			slot15.fleetType = Fleet.isSubmarineFleet({
				id = slot14.id
			}) and FleetType.Submarine or FleetType.Normal
		end

		slot16 = TypedFleet.New(slot15)
		slot4[slot16.id] = slot16

		for slot20, slot21 in ipairs(slot14.ship_list) do
			if not slot5:RawGetShipById(slot21) then
				slot6 = true

				break
			end
		end
	end

	if slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSSRUSH then
		slot13 = "config_data"

		for slot13, slot14 in ipairs(slot1_1:getConfig(slot13)) do
			slot15 = BossRushSeriesData.New({
				id = slot14,
				actId = slot1_1.id
			})
			slot16 = slot15:GetFleetIds()[1]

			if not slot15:IsSingleFight() and slot4[slot16] and not slot4[slot16]:isAllEmpty() then
				slot4[slot16]:allClear()

				slot6 = true
			end
		end
	end

	if slot6 then
		slot0:commitActivityFleet(slot3)
	end

	slot10, slot11 = nil

	if slot8_1.type == ActivityConst.ACTIVITY_TYPE_CHALLENGE then
		slot10 = 2
		slot11 = 2
	elseif slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2 then
		slot10 = 0
		slot11 = 0
	elseif slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSSRUSH then
		slot10 = 0
		slot11 = 0
	elseif slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSSSINGLE then
		slot10 = 0
		slot11 = 0
	elseif slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE then
		slot10 = 0
		slot11 = 0
	elseif slot8_1.type == ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB then
		slot10 = 0
		slot11 = 0
	end

	slot12 = 0

	while slot10 > slot12 do
		slot12 = slot12 + 1

		if slot4[slot12] == nil then
			slot4[slot12] = TypedFleet.New({
				id = slot12,
				ship_list = {},
				fleetType = FleetType.Normal
			})
		end
	end

	slot12 = 0

	while slot11 > slot12 do
		slot13 = Fleet.SUBMARINE_FLEET_ID + slot12

		if slot4[slot13] == nil then
			slot4[slot13] = TypedFleet.New({
				id = slot13,
				ship_list = {},
				fleetType = FleetType.Submarine
			})
		end

		slot12 = slot12 + 1
	end

	pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inActivity")
end

slot0_0.updateActivityFleet = function(slot0, slot1, slot2, slot3)
	slot0.activityFleetData[slot1][slot2] = slot3

	pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inActivity")
end

slot0_0.commitActivityFleet = function(slot0, slot1)
	slot0.editSrcCache = nil
	slot0.EdittingFleet = nil

	slot0.facade:sendNotification(GAME.EDIT_ACTIVITY_FLEET, {
		actID = slot1,
		fleets = slot0.activityFleetData[slot1]
	})
end

slot0_0.checkActivityFleet = function(slot0, slot1)
	for slot6, slot7 in pairs(slot0.activityFleetData[slot1]) do
		if slot6 < Fleet.SUBMARINE_FLEET_ID and slot7:isLegalToFight() == true then
			return true
		end
	end

	return false
end

slot0_0.removeActivityFleetCommander = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.activityFleetData) do
		for slot10, slot11 in pairs(slot6) do
			slot12 = false

			for slot17, slot18 in pairs(slot11:GetRawCommanderIds()) do
				if slot1 == slot18 then
					slot11:updateCommanderByPos(slot17, nil)
					slot11:updateCommanderSkills()
					slot0:updateActivityFleet(slot5, slot10, slot11)
					slot0:commitActivityFleet(slot5)

					slot12 = true

					break
				end
			end

			if slot12 then
				break
			end
		end
	end
end

slot0_0.recommendActivityFleet = function(slot0, slot1_1, slot2)
	local slot7, slot8, slot4_1, slot5_1, slot6_1
	slot4_1 = slot0:getActivityFleets()[slot1_1][slot2]
	slot5_1 = getProxy(BayProxy)

	slot6_1 = function(slot0, slot1)
		local slot6, slot7
		slot6 = slot1
		slot7 = slot1_1

		for slot6, slot7 in ipairs(slot5_1:getActivityRecommendShips(slot0, slot4_1.ships, slot6, slot7)) do
			slot4_1:insertShip(slot7, nil, slot7:getTeamType())
		end
	end

	slot7 = function(slot0)
		local slot1, slot2
		slot1 = TeamType.VanguardMax - #slot0.vanguardShips
		slot2 = TeamType.MainMax - #slot0.mainShips

		if slot1 > 0 then
			slot6_1(ShipType.VanguardShipType, slot1)
		end

		if slot2 > 0 then
			slot6_1(ShipType.MainShipType, slot2)
		end
	end

	slot8 = function(slot0)
		if not slot0:isFull() then
			slot6_1(ShipType.SubShipType, TeamType.SubmarineMax - #slot0.subShips)
		end
	end

	if getProxy(ActivityProxy):getActivityById(slot1_1):getConfig("type") == ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE then
		if Fleet.MEGA_SUBMARINE_FLEET_OFFSET <= slot2 then
			slot8(slot4_1)
		else
			slot7(slot4_1)
		end
	elseif Fleet.SUBMARINE_FLEET_ID <= slot2 then
		slot8(slot4_1)
	else
		slot7(slot4_1)
	end

	slot0:updateActivityFleet(slot1_1, slot2, slot4_1)
end

slot0_0.GetBossRushFleets = function(slot0, slot1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = {}
	slot4_1 = slot0:getActivityFleets()[slot1]

	table.Foreach(slot2_1, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0 == #slot2_1

		if not slot4_1[slot1] then
			slot4_1[slot1] = TypedFleet.New({
				id = slot1,
				ship_list = {},
				fleetType = slot2 and FleetType.Submarine or FleetType.Normal
			})
		end

		slot3 = slot4_1[slot1]

		slot3:RemoveUnusedItems()

		slot3_1[slot0] = slot3
	end)

	return slot3_1
end

slot0_0.IsBossRushFleetsEmpty = function(slot0, slot1, slot2)
	local slot3_1
	slot3_1 = slot0:getActivityFleets()[slot1]

	return underscore.all(slot2, function (slot0)
		return not slot3_1[slot0]
	end)
end

slot0_0.CommanderManualTaskProgressAdd = function(slot0, slot1)
	local slot2, slot3, slot4, slot11
	slot2 = getProxy(CommanderManualProxy)
	slot3 = slot1:isLegalToFight()

	if slot3 == true and TeamType.VanguardMax <= #slot1.vanguardShips then
		slot2:TaskProgressAdd(2013, 1)

		slot4 = {
			ShipType.QuZhu,
			ShipType.QingXun,
			ShipType.ZhongXun
		}

		for slot8, slot9 in ipairs(slot1.vanguardShips) do
			slot11 = getProxy(BayProxy):getShipById(slot9):getConfig("type")

			if table.contains(slot4, slot11) then
				table.removebyvalue(slot4, slot11)
			end
		end

		if #slot4 == 0 then
			slot2:TaskProgressAdd(2014, 1)
		end
	end

	if slot3 == true and TeamType.MainMax <= #slot1.mainShips then
		slot2:TaskProgressAdd(2015, 1)

		slot4 = {
			ShipType.ZhengHang,
			ShipType.ZhanLie,
			ShipType.ZhanLie
		}

		for slot8, slot9 in ipairs(slot1.mainShips) do
			slot11 = getProxy(BayProxy):getShipById(slot9):getConfig("type")

			if table.contains(slot4, slot11) then
				table.removebyvalue(slot4, slot11)
			end
		end

		if #slot4 == 0 then
			slot2:TaskProgressAdd(2016, 1)
		end
	end

	if slot3 == true and slot1:GetGearScoreSum() > 1000 then
		slot2:TaskProgressAdd(2017, 1)
	end

	if slot3 == true and slot1:getFleetType() == FleetType.Submarine then
		slot2:TaskProgressAdd(2018, 1)
	end

	if slot3 == true and not slot1:isFirstFleet() and not slot1:isSubmarineFleet() then
		slot2:TaskProgressAdd(2019, 1)
	end
end

return slot0_0
