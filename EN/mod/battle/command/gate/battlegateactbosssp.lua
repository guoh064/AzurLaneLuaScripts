local slot0_0
slot0_0 = class("BattleGateActBossSP")
ys.Battle.BattleGateActBossSP = slot0_0
slot0_0.__name = "BattleGateActBossSP"
slot0_0.BattleSystem = SYSTEM_ACT_BOSS_SP

slot0_0.Entrance = function(slot0, slot1_1)
	local slot13, slot14, slot19, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot9_1, slot11_1, slot12_1, slot15_1, slot16_1, slot17_1, slot18_1
	if BeginStageCommand.DockOverload() then
		return
	end

	slot2_1 = slot0.actId
	slot3_1 = getProxy(ActivityProxy):getActivityById(slot2_1)
	slot4_1 = getProxy(PlayerProxy)
	slot5_1 = slot4_1:getData()
	slot6_1 = getProxy(BayProxy)
	slot8_1 = getProxy(ActivityProxy):GetActivityBossRuntime(slot2_1).buffIds
	slot9_1 = slot0.stageId
	slot11_1 = ys.Battle.BattleDataFunction.GetDungeonTmpDataByID(pg.expedition_data_template[slot9_1].dungeon_id).fleet_prefab
	slot12_1 = slot0.mainFleetId
	slot13 = getProxy(FleetProxy):getActivityFleets()[slot2_1][slot12_1]
	slot14 = {}
	slot15_1 = slot6_1:getSortShipsByFleet(slot13)

	for slot19, slot20 in ipairs(slot15_1) do
		slot14[#slot14 + 1] = slot20.id
	end

	slot16_1 = pg.battle_cost_template[slot0_0.BattleSystem]
	slot17_1 = slot16_1.oil_cost > 0
	slot18_1 = 0
	slot19 = 0

	if slot17_1 then
		slot18_1 = slot13:getStartCost().oil
		slot19 = slot13:GetCostSum().oil
	end

	if slot5_1.oil < slot19 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot1_1.ShipVertify()
	BeginStageCommand.SendRequest(slot0_0.BattleSystem, slot14, {
		slot9_1,
		slot8_1
	}, function (slot0)
		local slot1
		if slot17_1 then
			slot5_1:consume({
				gold = 0,
				oil = slot18_1
			})
		end

		if slot16_1.enter_energy_cost > 0 then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot15_1) do
				slot6:cosumeEnergy(slot1)
				slot6_1:updateShip(slot6)
			end
		end

		slot4_1:updatePlayer(slot5_1)

		slot3_1 = getProxy(ActivityProxy):getActivityById(slot2_1)

		slot3_1:UpdateHistoryBuffs(slot8_1)

		slot1 = getProxy(ActivityProxy)

		slot1:updateActivity(slot3_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			mainFleetId = slot12_1,
			actId = slot2_1,
			prefabFleet = slot11_1,
			stageId = slot9_1,
			system = slot0_0.BattleSystem,
			token = slot0.key
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0_0.Exit = function(slot0_1, slot1_1)
	local slot8, slot12, slot17, slot18, slot4_1, slot5_1, slot10_1, slot11_1, slot13_1, slot14_1, slot15_1, slot16_1
	slot4_1 = getProxy(BayProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot8 = pg.activity_event_worldboss[getProxy(ActivityProxy):getActivityById(slot0_1.actId):getConfig("config_id")]
	slot10_1 = getProxy(FleetProxy):getActivityFleets()[slot0_1.actId]
	slot11_1 = slot10_1[slot0_1.mainFleetId]
	slot12 = nil
	slot13_1 = 0
	slot14_1 = {}
	slot15_1 = {}
	slot16_1 = pg.battle_cost_template[slot0_0.BattleSystem].oil_cost > 0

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

	slot17(slot11_1, 0)

	if slot0_1.statistics.submarineAid then
		slot12 = slot10_1[slot0_1.mainFleetId + 10]

		if slot12 then
			slot17(slot12, 0)
		else
			originalPrint("finish stage error: can not find submarin fleet.")
		end
	end

	slot18 = slot1_1.GeneralPackage(slot0_1, slot14_1)
	slot18.commander_id_list = slot15_1

	slot1_1:SendRequest(slot18, function (slot0)
		local slot1, slot2, slot4
		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics, true)

		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1, slot2 = slot1_1:GeneralLoot(slot0)
		slot4 = slot1_1.GenerateCommanderExp(slot0, slot11_1, slot10_1[slot0_1.mainFleetId + 10])

		slot1_1.GeneralPlayerCosume(slot0_0.BattleSystem, ys.Battle.BattleConst.BattleScore.C < slot5_1, slot13_1, slot0.player_exp)
		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = slot0_0.BattleSystem,
			statistics = slot0_1.statistics,
			score = slot5_1,
			drops = slot1,
			commanderExps = slot4,
			result = slot0.result,
			extraDrops = slot2
		})
	end)
end

slot0_0.GetPreloadList = function(slot0)
	slot1, slot2 = ys.Battle.BattleGateActBoss.GetPreloadList(slot0)
	slot4 = getProxy(ActivityProxy)

	for slot9, slot10 in ipairs(ys.Battle.BattleResourceManager.GetInstance().GetResFromBuffIDList(_.map(slot4:GetActivityBossRuntime(slot0.actId).buffIds, function (slot0)
		return ActivityBossBuff.New({
			configId = slot0
		}):GetBuffID()
	end))) do
		table.insert(slot1, slot10)
	end

	return slot1, slot2
end

return slot0_0
