slot0 = class("BattleGateBossSingleVariable")
ys.Battle.BattleGateBossSingleVariable = slot0
slot0.__name = "BattleGateBossSingleVariable"

slot0.Entrance = function(slot0_1, slot1_1)
	local slot8, slot11, slot12, slot15, slot17, slot2_1, slot3_1, slot5_1, slot6_1, slot7_1, slot9_1, slot10_1, slot13_1, slot16_1, slot19_1
	if BeginStageCommand.DockOverload() then
		return
	end

	slot2_1 = slot0_1.actId
	slot3_1 = getProxy(PlayerProxy)
	slot5_1 = getProxy(BayProxy)
	slot6_1 = pg.battle_cost_template[SYSTEM_BOSS_SINGLE_VARIABLE]
	slot7_1 = slot6_1.oil_cost > 0
	slot8 = getProxy(ActivityProxy):getActivityById(slot2_1)
	slot9_1 = slot0_1.stageId
	slot10_1 = slot0_1.mainFleetId
	slot11 = getProxy(FleetProxy):getActivityFleets()[slot2_1][slot10_1]
	slot12 = {}
	slot13_1 = slot5_1:getSortShipsByFleet(slot11)

	for slot17, slot18 in ipairs(slot13_1) do
		slot12[#slot12 + 1] = slot18.id
	end

	slot15 = 0
	slot16_1 = slot3_1:getRawData()
	slot17 = math.min(slot11:GetCostSum().oil, slot8:GetEnemyDataByStageId(slot9_1):GetOilLimit()[1])

	if slot7_1 and slot16_1.oil < slot17 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot1_1.ShipVertify()

	slot19_1 = slot11:getStartCost().oil

	BeginStageCommand.SendRequest(SYSTEM_BOSS_SINGLE_VARIABLE, slot12, {
		slot9_1,
		slot0_1.variableBuffList
	}, function (slot0)
		local slot1
		if slot7_1 then
			slot16_1:consume({
				gold = 0,
				oil = slot19_1
			})
		end

		if slot6_1.enter_energy_cost > 0 then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot13_1) do
				slot6:cosumeEnergy(slot1)
				slot5_1:updateShip(slot6)
			end
		end

		slot1 = slot3_1

		slot1:updatePlayer(slot16_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			mainFleetId = slot10_1,
			prefabFleet = {},
			stageId = slot9_1,
			system = SYSTEM_BOSS_SINGLE_VARIABLE,
			actId = slot2_1,
			token = slot0.key,
			variableBuffList = slot0_1.variableBuffList,
			continuousBattleTimes = slot0_1.continuousBattleTimes,
			totalBattleTimes = slot0_1.totalBattleTimes,
			useVariableTicket = slot0_1.useVariableTicket
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot6, slot8, slot10, slot17, slot18, slot4_1, slot5_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1, slot16_1
	slot4_1 = getProxy(BayProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot6 = getProxy(ActivityProxy):getActivityById(slot0_1.actId)
	slot8 = slot6:GetEnemyDataByStageId(slot0_1.stageId):GetOilLimit()
	slot10 = getProxy(FleetProxy):getActivityFleets()[slot0_1.actId]
	slot11_1 = slot10[slot0_1.mainFleetId]
	slot12_1 = nil
	slot13_1 = 0
	slot14_1 = {}
	slot15_1 = {}
	slot16_1 = pg.battle_cost_template[SYSTEM_BOSS_SINGLE_VARIABLE].oil_cost > 0

	slot17 = function(slot0, slot1)
		local slot2
		if slot16_1 then
			slot2 = slot0:getEndCost().oil

			if slot1 > 0 then
				slot2 = math.clamp(slot1 - slot0:getStartCost().oil, 0, slot2)
			end

			slot13_1 = slot13_1 + slot2
		end

		table.insertto(slot14_1, slot4_1:getSortShipsByFleet(slot0))
		table.insertto(slot15_1, slot0.commanderIds)
	end

	slot17(slot11_1, slot8[1] or 0)

	if slot0_1.statistics.submarineAid then
		slot12_1 = slot10[slot0_1.mainFleetId + Fleet.MEGA_SUBMARINE_FLEET_OFFSET]

		if slot12_1 then
			slot17(slot12_1, slot8[2] or 0)
		else
			originalPrint("finish stage error: can not find submarin fleet.")
		end
	end

	slot18 = slot1_1.GeneralPackage(slot0_1, slot14_1)
	slot18.commander_id_list = slot15_1

	if slot6.data1 > 0 and slot0_1.useVariableTicket == 1 then
		slot18.extra_param = 1
	else
		slot18.extra_param = 0
	end

	slot1_1:SendRequest(slot18, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6
		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics, true)

		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1, slot2 = slot1_1:GeneralLoot(slot0)
		slot3 = ys.Battle.BattleConst.BattleScore.C < slot5_1
		slot4 = slot1_1.GenerateCommanderExp(slot0, slot11_1, slot12_1)

		slot1_1.GeneralPlayerCosume(SYSTEM_BOSS_SINGLE_VARIABLE, slot3, slot13_1, slot0.player_exp)

		if slot3 then
			slot5 = getProxy(ActivityProxy):getActivityById(slot0_1.actId)

			slot5:AddPassStage(slot5:GetEnemyDataByStageId(slot0_1.stageId):GetExpeditionId())
			getProxy(ActivityProxy):updateActivity(slot5)

			if slot0_1.useVariableTicket == 1 then
				slot5.data1 = math.max(slot5.data1 - 1, 0)
			end
		end

		slot5 = {
			system = SYSTEM_BOSS_SINGLE_VARIABLE,
			statistics = slot0_1.statistics,
			score = slot5_1,
			result = slot0.result,
			drops = slot1,
			commanderExps = slot4,
			extraDrops = slot2
		}

		if PlayerConst.CanDropItem(slot1) then
			slot6 = {}

			for slot10, slot11 in ipairs(slot1) do
				table.insert(slot6, slot11)
			end

			for slot10, slot11 in ipairs(slot2) do
				slot11.riraty = true

				table.insert(slot6, slot11)
			end

			if getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator) then
				getProxy(ChapterProxy):AddBossSingleRewards(slot6)
			end
		end

		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, slot5)
	end)
end

slot0.GetPreloadList = function(slot0)
	local slot1, slot2, slot4, slot6, slot7, slot8, slot9, slot14
	slot1 = {}
	slot2 = {}
	slot3 = nil
	slot4 = ys.Battle.BattleResourceManager.GetInstance()
	slot6 = getProxy(BayProxy)
	slot7 = getProxy(FleetProxy):getActivityFleets()[slot0.actId]
	slot8 = slot7[slot0.mainFleetId]

	if slot8 then
		for slot13, slot14 in ipairs(slot8.ships) do
			table.insert(slot1, slot6:getShipById(slot14))
		end

		for slot13, slot14 in ipairs(slot8:buildBattleBuffList()) do
			table.insert(slot2, slot14)
		end
	end

	slot9 = slot7[slot0.mainFleetId + Fleet.MEGA_SUBMARINE_FLEET_OFFSET]

	if slot9 then
		for slot14, slot15 in ipairs(slot9:getTeamByName(TeamType.Submarine)) do
			table.insert(slot1, slot6:getShipById(slot15))
		end

		for slot14, slot15 in ipairs(slot9:buildBattleBuffList()) do
			table.insert(slot2, slot15)
		end
	end

	slot10, slot11 = slot4.GetPlayerShipResource(slot1, slot0.system)
	slot16 = slot0.stageId

	for slot16, slot17 in ipairs(slot4.GetResFromBuffIDList(getProxy(ActivityProxy):getActivityById(slot0.actId):GetBuffIdsByStageId(slot16))) do
		table.insert(slot10, slot17)
	end

	slot13 = pg.strategy_data_template
	slot14 = {}

	for slot18, slot19 in ipairs(slot0.variableBuffList) do
		table.insert(slot14, slot13[slot19].buff_id)
	end

	for slot18, slot19 in ipairs(slot4.GetResFromBuffIDList(slot14)) do
		table.insert(slot10, slot19)
	end

	for slot18, slot19 in ipairs(slot4.GetCommanderBuffRes(slot2)) do
		table.insert(slot10, slot19)
	end

	return slot10, slot11
end

return slot0
