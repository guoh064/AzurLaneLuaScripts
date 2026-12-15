slot0 = class("BattleGateDuel")
ys.Battle.BattleGateDuel = slot0
slot0.__name = "BattleGateDuel"

slot0.Entrance = function(slot0, slot1_1)
	local slot9, slot11, slot14, slot15, slot17, slot18, slot22, slot2_1, slot5_1, slot6_1, slot8_1, slot12_1, slot13_1, slot16_1, slot20_1, slot21_1
	slot2_1 = slot0.mainFleetId

	if not slot1_1.LegalFleet(slot0.mainFleetId) then
		return
	end

	if not getProxy(MilitaryExerciseProxy):getSeasonInfo():canExercise() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("exercise_count_insufficient"))

		return
	end

	slot5_1 = getProxy(PlayerProxy)
	slot6_1 = getProxy(BayProxy)
	slot8_1, slot9 = nil
	slot8_1 = slot0.rivalId
	slot11 = getProxy(MilitaryExerciseProxy):getRivalById(slot8_1)
	slot12_1 = pg.battle_cost_template[SYSTEM_DUEL]
	slot13_1 = slot12_1.oil_cost > 0
	slot14 = {}
	slot15 = 0
	slot16_1 = 0
	slot17 = 0
	slot18 = 0
	slot20_1 = slot6_1:getSortShipsByFleet(getProxy(FleetProxy):getFleetById(slot2_1))

	for slot24, slot25 in ipairs(slot20_1) do
		slot14[#slot14 + 1] = slot25.id
	end

	slot21_1 = slot5_1:getData()

	if slot13_1 and slot21_1.oil < slot18 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot22 = 0

	for slot26, slot27 in ipairs(slot11.mainShips) do
		slot22 = slot22 + slot27.level
	end

	for slot26, slot27 in ipairs(slot11.vanguardShips) do
		slot22 = slot22 + slot27.level
	end

	RivalLevelVertiry = slot22

	slot1_1.ShipVertify()
	BeginStageCommand.SendRequest(SYSTEM_DUEL, slot14, {
		slot8_1
	}, function (slot0)
		local slot1, slot3
		if slot13_1 then
			slot21_1:consume({
				gold = 0,
				oil = slot16_1
			})
		end

		if slot12_1.enter_energy_cost > 0 then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot20_1) do
				slot6:cosumeEnergy(slot1)
				slot6_1:updateShip(slot6)
			end
		end

		slot1 = ys.Battle.BattleConfig.ARENA_LIST
		slot3 = slot5_1

		slot3:updatePlayer(slot21_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			mainFleetId = slot2_1,
			prefabFleet = {},
			stageId = slot1[math.random(#slot1)],
			system = SYSTEM_DUEL,
			rivalId = slot8_1,
			token = slot0.key,
			mode = mode
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot7, slot8, slot5_1, slot6_1
	slot2 = pg.battle_cost_template[SYSTEM_DUEL]
	slot3 = getProxy(FleetProxy)
	slot4 = getProxy(BayProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot6_1 = 0
	slot7 = {}
	slot8 = slot3:getFleetById(slot0_1.mainFleetId)
	slot6_1 = slot8:getEndCost().oil

	slot1_1:SendRequest(slot1_1.GeneralPackage(slot0_1, slot4:getSortShipsByFleet(slot8)), function (slot0)
		local slot1, slot2
		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics, false)

		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1, slot2 = slot1_1:GeneralLoot(slot0)

		slot1_1.GeneralPlayerCosume(SYSTEM_DUEL, ys.Battle.BattleConst.BattleScore.C < slot5_1, slot6_1, slot0.player_exp, exFlag)
		getProxy(MilitaryExerciseProxy):reduceExerciseCount()
		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = SYSTEM_DUEL,
			statistics = slot0_1.statistics,
			score = slot5_1,
			drops = slot1,
			commanderExps = {},
			result = slot0.result,
			extraDrops = slot2
		})
	end)
end

slot0.GetPreloadList = function(slot0)
	local slot1
	slot1 = {}
	slot2 = nil

	for slot10, slot11 in ipairs(getProxy(BayProxy):getShipsByFleet(getProxy(FleetProxy):getFleetById(slot0.mainFleetId))) do
		table.insert(slot1, slot11)
	end

	for slot13, slot14 in ipairs(getProxy(MilitaryExerciseProxy):getRivalById(slot0.rivalId):getShips()) do
		table.insert(slot1, slot14)
	end

	slot11, slot12 = ys.Battle.BattleResourceManager.GetInstance().GetPlayerShipResource(slot1, slot0.system)

	return slot11, slot12
end

return slot0
