slot0 = class("BattleGateSubRoutine")
ys.Battle.BattleGateSubRoutine = slot0
slot0.__name = "BattleGateSubRoutine"

slot0.Entrance = function(slot0, slot1_1)
	local slot7, slot8, slot10, slot11, slot12, slot2_1, slot3_1, slot5_1, slot6_1, slot9_1, slot13_1, slot16_1, slot17_1, slot18_1, slot20_1
	if not slot1_1.LegalFleet(slot0.mainFleetId) then
		return
	end

	if BeginStageCommand.DockOverload() then
		return
	end

	slot2_1 = getProxy(PlayerProxy)
	slot3_1 = getProxy(BayProxy)
	slot5_1 = pg.battle_cost_template[SYSTEM_SUB_ROUTINE]
	slot6_1 = slot5_1.oil_cost > 0
	slot7 = {}
	slot8 = 0
	slot9_1 = 0
	slot10 = 0
	slot11 = 0
	slot12 = getProxy(FleetProxy):getFleetById(slot0.mainFleetId)
	slot13_1 = slot3_1:getShipByTeam(slot12, TeamType.Submarine)

	for slot17_1, slot18_1 in ipairs(slot13_1) do
		slot7[#slot7 + 1] = slot18_1.id
	end

	slot9_1 = slot12:getStartCost().oil
	slot11 = slot12:GetCostSum().oil
	slot16_1 = slot2_1:getData()

	if slot6_1 and slot16_1.oil < slot11 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot17_1 = slot0.mainFleetId
	slot18_1 = slot0.stageId
	slot20_1 = ys.Battle.BattleDataFunction.GetDungeonTmpDataByID(pg.expedition_data_template[slot18_1].dungeon_id).fleet_prefab

	slot1_1.ShipVertify()
	BeginStageCommand.SendRequest(SYSTEM_SUB_ROUTINE, slot7, {
		slot18_1
	}, function (slot0)
		local slot1
		if slot6_1 then
			slot16_1:consume({
				gold = 0,
				oil = slot9_1
			})
		end

		if slot5_1.enter_energy_cost > 0 and not exFlag then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot13_1) do
				slot6:cosumeEnergy(slot1)
				slot3_1:updateShip(slot6)
			end
		end

		slot1 = slot2_1

		slot1:updatePlayer(slot16_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			mainFleetId = slot17_1,
			prefabFleet = slot20_1,
			stageId = slot18_1,
			system = SYSTEM_SUB_ROUTINE,
			token = slot0.key
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot7, slot8, slot5_1, slot6_1
	slot2 = pg.battle_cost_template[SYSTEM_SUB_ROUTINE]
	slot3 = getProxy(FleetProxy)
	slot4 = getProxy(BayProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot6_1 = 0
	slot7 = {}
	slot8 = slot3:getFleetById(slot0_1.mainFleetId)
	slot6_1 = slot8:getEndCost().oil

	slot1_1:SendRequest(slot1_1.GeneralPackage(slot0_1, slot4:getSortShipsByFleet(slot8)), function (slot0)
		local slot1, slot2, slot3, slot4
		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics, true)

		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1, slot2 = slot1_1:GeneralLoot(slot0)
		slot3 = ys.Battle.BattleConst.BattleScore.C < slot5_1

		slot1_1.GeneralPlayerCosume(SYSTEM_SUB_ROUTINE, slot3, slot6_1, slot0.player_exp, exFlag)

		slot4 = getProxy(DailyLevelProxy)

		if slot3 then
			slot4.data[slot4.dailyLevelId] = (slot4.data[slot4.dailyLevelId] or 0) + 1
		end

		if slot5_1 == ys.Battle.BattleConst.BattleScore.S then
			slot4:AddQuickStage(slot0_1.stageId)
		end

		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = SYSTEM_SUB_ROUTINE,
			statistics = slot0_1.statistics,
			score = slot5_1,
			drops = slot1,
			commanderExps = {},
			result = slot0.result,
			extraDrops = slot2
		})
	end)
end

return slot0
