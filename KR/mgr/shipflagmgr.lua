local slot1, slot0_0, slot2_0
pg = pg or {}
slot0_0 = pg
slot0_0.ShipFlagMgr = singletonClass("ShipFlagMgr")
slot1 = slot0_0.ShipFlagMgr

slot1.Init = function(slot0, slot1)
	slot0.flagDic = {}
	slot0.extraInfo = {}

	for slot5, slot6 in ipairs(ShipStatus.flagList) do
		slot0.flagDic[slot6] = {}
	end

	print("initializing ShipFlagMgr manager...")
	slot1()
end

slot2_0 = {
	inChapter = function ()
		local slot1
		slot1 = getProxy(ChapterProxy):getActiveChapter()

		return slot1 and _.map(slot1:getShips(), function (slot0)
			return slot0.id
		end) or {}
	end,
	inFleet = function ()
		return getProxy(FleetProxy):getAllShipIds(true)
	end
}

slot2_0.inElite = function()
	local slot0, slot1, slot2, slot8, slot9, slot10, slot11
	slot0 = {}
	slot1 = getProxy(ChapterProxy)
	slot2 = getProxy(ActivityProxy)

	if not slot1.mapEliteFleetCache then
		return {}, {}
	end

	for slot6, slot7 in pairs(slot1.mapEliteFleetCache) do
		slot9 = ChapterProxy.FormationToChapters[slot6]
		slot8 = checkExist(slot9, {
			1
		})
		slot9 = slot8 and slot0_0.chapter_template[slot8].map

		if not slot9 then
			-- Nothing
		else
			slot10 = slot0_0.expedition_data_by_map[slot9].on_activity
			slot10 = slot10 or 0

			if slot10 == 0 or checkExist(slot2:getActivityById(slot10), {
				"isEnd"
			}) == false then
				slot11 = {}

				for slot15, slot16 in ipairs({
					slot7[FleetType.Normal],
					slot7[FleetType.Submarine]
				}) do
					for slot20, slot21 in ipairs(slot16) do
						table.insertto(slot11, slot21[TeamType.FormShips])
					end
				end

				slot0[slot6] = slot11
			end
		end
	end

	return _.flatten(_.values(slot0)), slot0
end

slot2_0.inSupport = function()
	local slot0, slot1, slot2, slot8, slot9, slot10, slot11
	slot0 = {}
	slot1 = getProxy(ChapterProxy)
	slot2 = getProxy(ActivityProxy)

	if not slot1.mapEliteFleetCache then
		return {}, {}
	end

	for slot6, slot7 in pairs(slot1.mapEliteFleetCache) do
		slot9 = ChapterProxy.FormationToChapters[slot6]
		slot8 = checkExist(slot9, {
			1
		})
		slot9 = slot8 and slot0_0.chapter_template[slot8].map

		if not slot9 then
			-- Nothing
		else
			slot10 = slot0_0.expedition_data_by_map[slot9].on_activity
			slot10 = slot10 or 0

			if slot10 == 0 or checkExist(slot2:getActivityById(slot10), {
				"isEnd"
			}) == false then
				slot11 = {}

				for slot15, slot16 in ipairs(slot7[FleetType.Support]) do
					table.insertto(slot11, slot16[TeamType.FormShips])
				end

				slot0[slot6] = slot11
			end
		end
	end

	return _.flatten(_.values(slot0)), slot0
end

slot2_0.inActivity = function()
	local slot0
	slot0 = {}

	for slot5, slot6 in pairs(getProxy(FleetProxy):getActivityFleets()) do
		slot0[slot5] = _.flatten(_.map(_.values(slot6), function (slot0)
			return slot0.ships
		end))
	end

	return _.flatten(_.values(slot0)), slot0
end

slot2_0.inPvP = function()
	local slot1
	slot1 = getProxy(FleetProxy):getFleetById(FleetProxy.PVP_FLEET_ID)

	return slot1 and slot1:getShipIds() or {}
end

slot2_0.inChallenge = function()
	slot0 = getProxy(FleetProxy)
	slot3 = slot0:getFleetById(FleetProxy.CHALLENGE_FLEET_ID):getShipIds()

	table.insertto(slot3, slot0:getFleetById(FleetProxy.CHALLENGE_SUB_FLEET_ID):getShipIds())

	return slot3
end

slot2_0.inExercise = function()
	return getProxy(MilitaryExerciseProxy):getExerciseFleet():getShipIds()
end

slot2_0.inEvent = function()
	return getProxy(EventProxy):getActiveShipIds()
end

slot2_0.inClass = function()
	return getProxy(NavalAcademyProxy):GetShipIDs()
end

slot2_0.inTactics = function()
	return _.map(underscore.values(getProxy(NavalAcademyProxy):getStudents()), function (slot0)
		return slot0 and slot0.shipId
	end)
end

slot2_0.inBackyard = function()
	return getProxy(DormProxy):getRawData():GetShipIds()
end

slot2_0.inAdmiral = function()
	return getProxy(PlayerProxy):getRawData().characters
end

slot2_0.inWorld = function()
	local slot0
	slot0 = nowWorld()

	if slot0.type == World.TypeBase then
		return underscore.to_array(slot0.baseShipIds)
	else
		return _.map(slot0:GetShips(), function (slot0)
			return slot0.id
		end)
	end
end

slot2_0.isActivityNpc = function()
	return getProxy(BayProxy).activityNPCShipIds
end

slot2_0.inGuildEvent = function()
	local slot0
	slot0 = getProxy(GuildProxy):getRawData()

	if slot0 then
		return slot0:GetMissionAndAssultFleetShips()
	else
		return {}
	end
end

slot2_0.inGuildBossEvent = function()
	local slot0
	slot0 = getProxy(GuildProxy):getRawData()

	if slot0 then
		return slot0:GetBossMissionShips()
	else
		return {}
	end
end

slot1.MarkShipsFlag = function(slot0, slot1, slot2, slot3)
	for slot7, slot8 in ipairs(slot2) do
		slot0.flagDic[slot1][slot8] = true
	end

	if slot3 then
		slot0.extraInfo[slot1] = slot3
	end
end

slot1.GetShipFlag = function(slot0, slot1_1, slot2, slot3)
	slot3 = defaultValue(slot3, true)

	if type(slot3) == "boolean" then
		return slot0.flagDic[slot2][slot1_1] == slot3
	elseif type(slot3) == "number" then
		if slot2 == "inElite" then
			return _.any(slot0.extraInfo[slot2][slot3] or {}, function (slot0)
				return slot0 == slot1_1
			end)
		elseif slot2 == "inActivity" then
			return _.any(slot0.extraInfo[slot2][slot3] or {}, function (slot0)
				return slot0 == slot1_1
			end)
		elseif slot2 == "inSupport" then
			return _.any(slot0.extraInfo[slot2][slot3] or {}, function (slot0)
				return slot0 == slot1_1
			end)
		else
			assert(false, "flagName:" .. slot2 .. " type error")
		end
	else
		assert(false, "info type error")
	end
end

slot1.FilterShips = function(slot0, slot1, slot2)
	local slot3
	slot2 = slot2 or underscore.keys(getProxy(BayProxy):getRawData())
	slot3 = {}

	for slot7, slot8 in ipairs(slot2) do
		for slot12, slot13 in pairs(slot1) do
			if slot13 and slot0:GetShipFlag(slot8, slot12, slot13) then
				slot3[slot8] = true

				break
			end
		end
	end

	return _.keys(slot3)
end

slot1.UpdateFlagShips = function(slot0, slot1)
	slot0.flagDic[slot1] = {}

	slot0:MarkShipsFlag(slot1, slot2_0[slot1]())
end

slot1.ClearShipsFlag = function(slot0, slot1)
	slot0.flagDic[slot1] = {}
end

slot1.DebugPrint = function(slot0, slot1)
	warning("id:" .. slot1 .. " flags:")

	for slot5, slot6 in ipairs(ShipStatus.flagList) do
		if slot0.flagDic[slot6][slot1] then
			warning(slot6)
		end
	end
end

return slot1
