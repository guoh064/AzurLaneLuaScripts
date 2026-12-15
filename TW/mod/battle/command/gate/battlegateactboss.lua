slot0 = class("BattleGateActBoss")
ys.Battle.BattleGateActBoss = slot0
slot0.__name = "BattleGateActBoss"

slot0.Entrance = function(slot0, slot1_1)
	local slot5, slot7, slot13, slot14, slot16, slot17, slot20, slot24, slot2_1, slot3_1, slot4_1, slot8_1, slot9_1, slot11_1, slot12_1, slot15_1, slot18_1, slot19_1, slot21_1, slot26_1, slot28_1
	if BeginStageCommand.DockOverload() then
		return
	end

	slot2_1 = slot0.continuousBattleTimes
	slot3_1 = slot0.totalBattleTimes
	slot4_1 = slot0.actId
	slot5 = getProxy(ActivityProxy):getActivityById(slot4_1)
	slot7 = pg.activity_event_worldboss[slot5:getConfig("config_id")]
	slot8_1 = getProxy(PlayerProxy)
	slot9_1 = getProxy(BayProxy)
	slot11_1 = pg.battle_cost_template[SYSTEM_ACT_BOSS]
	slot12_1 = slot11_1.oil_cost > 0
	slot13 = {}
	slot14 = 0
	slot15_1 = 0
	slot16 = 0
	slot17 = 0
	slot18_1 = slot0.stageId
	slot19_1 = slot0.mainFleetId
	slot20 = getProxy(FleetProxy):getActivityFleets()[slot4_1][slot19_1]
	slot21_1 = slot9_1:getSortShipsByFleet(slot20)

	for slot25, slot26_1 in ipairs(slot21_1) do
		slot13[#slot13 + 1] = slot26_1.id
	end

	slot15_1 = slot20:getStartCost().oil
	slot17 = slot20:GetCostSum().oil
	slot24 = slot7.use_oil_limit[slot19_1]

	if slot5:IsOilLimit(slot18_1) and slot24[1] > 0 then
		slot17 = math.min(slot17, slot24[1])
	end

	slot26_1 = slot8_1:getData()

	if slot12_1 and slot26_1.oil < slot17 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot28_1 = ys.Battle.BattleDataFunction.GetDungeonTmpDataByID(pg.expedition_data_template[slot18_1].dungeon_id).fleet_prefab

	slot1_1.ShipVertify()
	BeginStageCommand.SendRequest(SYSTEM_ACT_BOSS, slot13, {
		slot18_1
	}, function (slot0)
		local slot1
		if slot12_1 then
			slot26_1:consume({
				gold = 0,
				oil = slot15_1
			})
		end

		if slot11_1.enter_energy_cost > 0 then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot21_1) do
				slot6:cosumeEnergy(slot1)
				slot9_1:updateShip(slot6)
			end
		end

		slot1 = slot8_1

		slot1:updatePlayer(slot26_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			mainFleetId = slot19_1,
			actId = slot4_1,
			prefabFleet = slot28_1,
			stageId = slot18_1,
			system = SYSTEM_ACT_BOSS,
			token = slot0.key,
			continuousBattleTimes = slot2_1,
			totalBattleTimes = slot3_1
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot6, slot9, slot10, slot12, slot19, slot20, slot4_1, slot5_1, slot13_1, slot14_1, slot15_1, slot16_1, slot17_1, slot18_1
	slot4_1 = getProxy(BayProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot6 = getProxy(ActivityProxy):getActivityById(slot0_1.actId)
	slot9 = pg.activity_event_worldboss[slot6:getConfig("config_id")].use_oil_limit[slot0_1.mainFleetId]
	slot10 = slot6:IsOilLimit(slot0_1.stageId)
	slot12 = getProxy(FleetProxy):getActivityFleets()[slot0_1.actId]
	slot13_1 = slot12[slot0_1.mainFleetId]
	slot14_1 = nil
	slot15_1 = 0
	slot16_1 = {}
	slot17_1 = {}
	slot18_1 = pg.battle_cost_template[SYSTEM_ACT_BOSS].oil_cost > 0

	slot19 = function(slot0, slot1)
		local slot2
		if slot18_1 then
			slot2 = slot0:getEndCost().oil

			if slot1 > 0 then
				slot2 = math.clamp(slot1 - slot0:getStartCost().oil, 0, slot2)
			end

			slot15_1 = slot15_1 + slot2
		end

		table.insertto(slot16_1, slot4_1:getSortShipsByFleet(slot0))
		table.insertto(slot17_1, slot0.commanderIds)
	end

	slot19(slot13_1, slot10 and slot9[1] or 0)

	if slot0_1.statistics.submarineAid then
		slot14_1 = slot12[slot0_1.mainFleetId + 10]

		if slot14_1 then
			slot19(slot14_1, slot10 and slot9[2] or 0)
		else
			originalPrint("finish stage error: can not find submarin fleet.")
		end
	end

	slot20 = slot1_1.GeneralPackage(slot0_1, slot16_1)
	slot20.commander_id_list = slot17_1

	slot1_1:SendRequest(slot20, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6, slot7
		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics, true)

		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1, slot2 = slot1_1:GeneralLoot(slot0)
		slot3 = ys.Battle.BattleConst.BattleScore.C < slot5_1
		slot4 = slot1_1.GenerateCommanderExp(slot0, slot13_1, slot14_1)

		slot1_1.GeneralPlayerCosume(SYSTEM_ACT_BOSS, slot3, slot15_1, slot0.player_exp)

		slot5 = nil

		if slot3 then
			slot5 = (function ()
				local slot0, slot1
				slot0 = getProxy(ActivityProxy):getActivityById(slot0_1.actId)
				slot1 = slot0_1.stageId

				return slot0.data1KeyValueList[1][slot1] == 1 and slot0.data1KeyValueList[2][slot1] <= 0
			end)()

			slot1_1:sendNotification(GAME.ACT_BOSS_NORMAL_UPDATE, {
				stageId = slot0_1.stageId
			})
		end

		slot6 = {
			system = SYSTEM_ACT_BOSS,
			statistics = slot0_1.statistics,
			score = slot5_1,
			drops = slot1,
			commanderExps = slot4,
			result = slot0.result,
			extraDrops = slot2,
			isLastBonus = slot5
		}

		if PlayerConst.CanDropItem(slot1) then
			slot7 = {}

			for slot11, slot12 in ipairs(slot1) do
				table.insert(slot7, slot12)
			end

			for slot11, slot12 in ipairs(slot2) do
				slot12.riraty = true

				table.insert(slot7, slot12)
			end

			if getProxy(ContextProxy):getCurrentContext():getContextByMediator(ContinuousOperationMediator) then
				getProxy(ChapterProxy):AddActBossRewards(slot7)
			end
		end

		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, slot6)
	end)
end

slot0.GetPreloadList = function(slot0)
	local slot1, slot2, slot6, slot7, slot8, slot9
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

	slot9 = slot7[slot0.mainFleetId + 10]

	if slot9 then
		for slot14, slot15 in ipairs(slot9:getTeamByName(TeamType.Submarine)) do
			table.insert(slot1, slot6:getShipById(slot15))
		end

		for slot14, slot15 in ipairs(slot9:buildBattleBuffList()) do
			table.insert(slot2, slot15)
		end
	end

	slot10, slot11 = slot4.GetPlayerShipResource(slot1, slot0.system)

	for slot15, slot16 in ipairs(slot4.GetCommanderBuffRes(slot2)) do
		table.insert(slot10, slot16)
	end

	return slot10, slot11
end

return slot0
