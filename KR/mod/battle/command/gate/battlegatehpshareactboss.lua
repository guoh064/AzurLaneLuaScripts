slot0 = class("BattleGateHPShareActBoss")
ys.Battle.BattleGateHPShareActBoss = slot0
slot0.__name = "BattleGateHPShareActBoss"

slot0.Entrance = function(slot0, slot1_1)
	local slot3, slot5, slot11, slot12, slot14, slot15, slot18, slot22, slot2_1, slot6_1, slot7_1, slot9_1, slot10_1, slot13_1, slot16_1, slot17_1, slot19_1, slot24_1, slot26_1, slot28_1
	if BeginStageCommand.DockOverload() then
		return
	end

	slot2_1 = slot0.actId
	slot3 = getProxy(ActivityProxy):getActivityById(slot2_1)
	slot5 = pg.activity_event_worldboss[slot3:getConfig("config_id")]
	slot6_1 = getProxy(PlayerProxy)
	slot7_1 = getProxy(BayProxy)
	slot9_1 = pg.battle_cost_template[SYSTEM_HP_SHARE_ACT_BOSS]
	slot10_1 = slot9_1.oil_cost > 0
	slot11 = {}
	slot12 = 0
	slot13_1 = 0
	slot14 = 0
	slot15 = 0
	slot16_1 = slot0.stageId
	slot17_1 = slot0.mainFleetId
	slot18 = getProxy(FleetProxy):getActivityFleets()[slot2_1][slot17_1]
	slot19_1 = slot7_1:getSortShipsByFleet(slot18)

	for slot23, slot24_1 in ipairs(slot19_1) do
		slot11[#slot11 + 1] = slot24_1.id
	end

	slot13_1 = slot18:getStartCost().oil
	slot15 = slot18:GetCostSum().oil
	slot22 = slot5.use_oil_limit[slot17_1]

	if slot3:IsOilLimit(slot16_1) and slot22[1] > 0 then
		slot15 = math.min(slot15, slot22[1])
	end

	slot24_1 = slot6_1:getData()
	slot26_1 = pg.activity_event_worldboss[pg.activity_template[slot2_1].config_id].ticket

	if slot6_1:getRawData():getResource(slot26_1) <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noTicket"))

		return
	end

	if slot10_1 and slot24_1.oil < slot15 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot28_1 = ys.Battle.BattleDataFunction.GetDungeonTmpDataByID(pg.expedition_data_template[slot16_1].dungeon_id).fleet_prefab

	slot1_1.ShipVertify()
	BeginStageCommand.SendRequest(SYSTEM_HP_SHARE_ACT_BOSS, slot11, {
		slot16_1
	}, function (slot0)
		local slot2
		if slot10_1 then
			slot24_1:consume({
				gold = 0,
				oil = slot13_1
			})
		end

		slot24_1:consume({
			[id2res(slot26_1)] = 1
		})

		if slot9_1.enter_energy_cost > 0 then
			slot2 = pg.gameset.battle_consume_energy.key_value

			for slot6, slot7 in ipairs(slot19_1) do
				slot7:cosumeEnergy(slot2)
				slot7_1:updateShip(slot7)
			end
		end

		slot2 = slot6_1

		slot2:updatePlayer(slot24_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			mainFleetId = slot17_1,
			actId = slot2_1,
			prefabFleet = slot28_1,
			stageId = slot16_1,
			system = SYSTEM_HP_SHARE_ACT_BOSS,
			token = slot0.key
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot3, slot9, slot10, slot12, slot19, slot20, slot21, slot4_1, slot5_1, slot6_1, slot13_1, slot14_1, slot15_1, slot16_1, slot17_1, slot18_1
	slot3 = getProxy(FleetProxy)
	slot4_1 = getProxy(BayProxy)
	slot5_1 = ys.Battle.BattleConst.BattleScore.S
	slot0_1.statistics._battleScore = slot5_1
	slot6_1 = getProxy(ActivityProxy):getActivityById(slot0_1.actId)
	slot9 = pg.activity_event_worldboss[slot6_1:getConfig("config_id")].use_oil_limit[slot0_1.mainFleetId]
	slot10 = slot6_1:IsOilLimit(slot0_1.stageId)
	slot12 = slot3:getActivityFleets()[slot0_1.actId]
	slot13_1 = slot12[slot0_1.mainFleetId]
	slot14_1 = nil
	slot15_1 = 0
	slot16_1 = {}
	slot17_1 = {}
	slot18_1 = pg.battle_cost_template[SYSTEM_HP_SHARE_ACT_BOSS].oil_cost > 0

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
	slot21 = {}

	for slot25, slot26 in ipairs(slot0_1.statistics._enemyInfoList) do
		table.insert(slot21, {
			enemy_id = slot26.id,
			damage_taken = slot26.damage,
			total_hp = slot26.totalHp
		})
	end

	slot20.enemy_info = slot21

	slot1_1:SendRequest(slot20, function (slot0)
		local slot1, slot2, slot4
		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics, true)

		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1, slot2 = slot1_1:GeneralLoot(slot0)
		slot4 = slot1_1.GenerateCommanderExp(slot0, slot13_1, slot14_1)

		slot1_1.GeneralPlayerCosume(SYSTEM_HP_SHARE_ACT_BOSS, ys.Battle.BattleConst.BattleScore.C < slot5_1, slot15_1, slot0.player_exp)
		slot6_1:AddStage(slot0_1.stageId)
		getProxy(ActivityProxy):updateActivity(slot6_1)
		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = SYSTEM_HP_SHARE_ACT_BOSS,
			statistics = slot0_1.statistics,
			score = slot5_1,
			drops = slot1,
			commanderExps = slot4,
			result = slot0.result,
			extraDrops = slot2
		})
	end)
end

slot0.GetPreloadList = function(slot0)
	slot1, slot2 = ys.Battle.BattleGateActBoss.GetPreloadList(slot0)

	return slot1, slot2
end

return slot0
