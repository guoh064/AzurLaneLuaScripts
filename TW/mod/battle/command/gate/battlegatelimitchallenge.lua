local slot0_0
slot0_0 = class("BattleGateLimitChallenge")
ys.Battle.BattleGateLimitChallenge = slot0_0
slot0_0.__name = "BattleGateLimitChallenge"
slot0_0.BattleSystem = SYSTEM_LIMIT_CHALLENGE

slot0_0.Entrance = function(slot0, slot1_1)
	local slot7, slot11, slot12, slot17, slot3_1, slot4_1, slot6_1, slot8_1, slot10_1, slot13_1, slot14_1, slot15_1, slot16_1
	if not slot1_1.LegalFleet(FleetProxy.CHALLENGE_FLEET_ID) then
		return
	end

	slot3_1 = getProxy(PlayerProxy)
	slot4_1 = slot3_1:getData()
	slot6_1 = getProxy(BayProxy)
	slot7 = getProxy(LimitChallengeProxy)
	slot8_1 = slot0.stageId
	slot10_1 = ys.Battle.BattleDataFunction.GetDungeonTmpDataByID(pg.expedition_data_template[slot8_1].dungeon_id).fleet_prefab
	slot11 = getProxy(FleetProxy):getFleetById(FleetProxy.CHALLENGE_FLEET_ID)
	slot12 = {}
	slot13_1 = slot6_1:getSortShipsByFleet(slot11)

	for slot17, slot18 in ipairs(slot13_1) do
		slot12[#slot12 + 1] = slot18.id
	end

	slot14_1 = pg.battle_cost_template[slot0_0.BattleSystem]
	slot15_1 = slot14_1.oil_cost > 0
	slot16_1 = 0
	slot17 = 0

	if slot15_1 then
		slot16_1 = slot11:getStartCost().oil
		slot17 = slot11:GetCostSum().oil
	end

	if slot15_1 and slot4_1.oil < slot17 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot1_1.ShipVertify()
	BeginStageCommand.SendRequest(slot0_0.BattleSystem, slot12, {
		slot8_1
	}, function (slot0)
		local slot1
		if slot15_1 then
			slot4_1:consume({
				gold = 0,
				oil = slot16_1
			})
		end

		if slot14_1.enter_energy_cost > 0 then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot13_1) do
				slot6:cosumeEnergy(slot1)
				slot6_1:updateShip(slot6)
			end
		end

		slot1 = slot3_1

		slot1:updatePlayer(slot4_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			mainFleetId = mainFleetID,
			prefabFleet = slot10_1,
			stageId = slot8_1,
			system = slot0_0.BattleSystem,
			token = slot0.key
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0_0.Exit = function(slot0_1, slot1_1)
	local slot2, slot3, slot13, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1
	slot2 = pg.battle_cost_template[slot0_0.BattleSystem]
	slot3 = getProxy(FleetProxy)
	slot4_1 = getProxy(BayProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot6_1 = 0
	slot7_1 = {}
	slot8_1 = {}
	slot9_1 = slot0_1.stageId
	slot10_1 = slot3:getFleetById(FleetProxy.CHALLENGE_FLEET_ID)
	slot11_1 = nil

	if slot0_1.statistics.submarineAid then
		slot11_1 = slot3:getFleetById(FleetProxy.CHALLENGE_SUB_FLEET_ID)
	end

	(function ()
		local slot0
		slot0 = function(slot0)
			slot6_1 = slot6_1 + slot0:getEndCost().oil

			table.insertto(slot8_1, _.values(slot0.commanderIds))
			table.insertto(slot7_1, slot4_1:getSortShipsByFleet(slot0))
		end

		slot0(slot10_1)

		if slot0_1.statistics.submarineAid then
			slot0(slot11_1)
		end
	end)()

	slot13 = slot1_1.GeneralPackage(slot0_1, slot7_1)
	slot13.commander_id_list = slot8_1

	slot1_1:SendRequest(slot13, function (slot0)
		local slot1, slot2, slot3, slot4
		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics, true)

		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1, slot2 = slot1_1:GeneralLoot(slot0)
		slot3 = ys.Battle.BattleConst.BattleScore.C < slot5_1
		slot4 = slot1_1.GenerateCommanderExp(slot0, slot10_1, slot11_1)

		slot1_1.GeneralPlayerCosume(slot0_0.BattleSystem, slot3, slot6_1, slot0.player_exp)
		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = slot0_0.BattleSystem,
			statistics = slot0_1.statistics,
			score = slot5_1,
			drops = slot1,
			commanderExps = slot4,
			result = slot0.result,
			extraDrops = slot2
		})

		if slot3 then
			getProxy(LimitChallengeProxy):setPassTime(LimitChallengeConst.GetChallengeIDByStageID(slot9_1), slot0_1.statistics._totalTime)
		end
	end)
end

slot0_0.GetPreloadList = function(slot0)
	local slot1, slot2, slot8, slot9, slot10, slot14
	slot1 = {}
	slot2 = {}
	slot3 = nil
	slot4 = ys.Battle.BattleResourceManager.GetInstance()
	slot7 = getProxy(FleetProxy)
	slot8 = slot7:getFleetById(FleetProxy.CHALLENGE_FLEET_ID)
	slot9 = slot7:getFleetById(FleetProxy.CHALLENGE_SUB_FLEET_ID)
	slot10 = getProxy(BayProxy)

	if slot8 then
		for slot15, slot16 in ipairs(slot8:GetRawShipIds()) do
			table.insert(slot1, slot10:getShipById(slot16))
		end

		slot2 = slot8:buildBattleBuffList()
	end

	if slot9 then
		for slot15, slot16 in ipairs(slot9:GetRawShipIds()) do
			table.insert(slot1, slot10:getShipById(slot16))
		end

		for slot15, slot16 in ipairs(slot9:buildBattleBuffList()) do
			table.insert(slot2, slot16)
		end
	end

	slot11, slot12 = slot4.GetPlayerShipResource(slot1, slot0.system)

	for slot16, slot17 in ipairs(slot4.GetCommanderBuffRes(slot2)) do
		table.insert(slot11, slot17)
	end

	slot14 = AcessWithinNull(pg.expedition_constellation_challenge_template[LimitChallengeConst.GetChallengeIDByStageID(slot0.stageId)], "buff_id")

	if slot14 then
		for slot18, slot19 in ipairs(slot14) do
			slot23 = {}

			for slot23, slot24 in ipairs(ys.Battle.BattleDataFunction.GetResFromBuff(slot19.ID, slot19.LV, slot23)) do
				table.insert(slot11, slot24)
			end
		end
	end

	return slot11, slot12
end

return slot0_0
