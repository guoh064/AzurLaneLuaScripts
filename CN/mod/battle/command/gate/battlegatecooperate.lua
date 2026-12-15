local slot0_0
slot0_0 = class("BattleGateCooperate")
ys.Battle.BattleGateCooperate = slot0_0
slot0_0.__name = "BattleGateCooperate"

slot0_0.Entrance = function(slot0, slot1_1)
	local slot8, slot9, slot11, slot12, slot13, slot2_1, slot3_1, slot4_1, slot6_1, slot7_1, slot10_1, slot16_1, slot17_1, slot18_1, slot20_1, slot21_1
	if BeginStageCommand.DockOverload() then
		return
	end

	slot2_1 = slot0.actId
	slot3_1 = getProxy(PlayerProxy)
	slot4_1 = getProxy(BayProxy)
	slot6_1 = pg.battle_cost_template[SYSTEM_HP_SHARE_ACT_BOSS]
	slot7_1 = slot6_1.oil_cost > 0
	slot8 = {}
	slot9 = 0
	slot10_1 = 0
	slot11 = 0
	slot12 = 0
	slot13 = getProxy(FleetProxy):getActivityFleets()[slot2_1][Fleet.REGULAR_FLEET_ID]

	for slot17_1, slot18_1 in ipairs(slot13.ships) do
		slot8[#slot8 + 1] = slot18_1
	end

	slot10_1 = slot13:getStartCost().oil
	slot12 = slot13:GetCostSum().oil
	slot16_1 = slot4_1:getSortShipsByFleet(slot13)
	slot17_1 = slot3_1:getData()

	if slot7_1 and slot17_1.oil < slot12 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot18_1 = slot0.stageId
	slot20_1 = ys.Battle.BattleDataFunction.GetDungeonTmpDataByID(pg.expedition_data_template[slot18_1].dungeon_id).fleet_prefab

	slot1_1.ShipVertify()

	slot21_1 = nil

	if chapter:getPlayType() == ChapterConst.TypeExtra then
		slot21_1 = true
	end

	BeginStageCommand.SendRequest(SYSTEM_HP_SHARE_ACT_BOSS, slot8, {
		slot18_1
	}, function (slot0)
		local slot1
		if slot7_1 then
			slot17_1:consume({
				gold = 0,
				oil = slot10_1
			})
		end

		if slot6_1.enter_energy_cost > 0 and not slot21_1 then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot16_1) do
				slot6:cosumeEnergy(slot1)
				slot4_1:updateShip(slot6)
			end
		end

		slot3_1:updatePlayer(slot17_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			mainFleetId = Fleet.REGULAR_FLEET_ID,
			prefabFleet = slot20_1,
			stageId = slot18_1,
			actId = slot2_1,
			system = SYSTEM_HP_SHARE_ACT_BOSS,
			token = slot0.key
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0_0.Exit = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot6, slot8, slot11, slot13, slot14, slot15, slot16, slot5_1, slot7_1
	if client.CheaterVertify() then
		return
	end

	slot2 = pg.battle_cost_template[SYSTEM_HP_SHARE_ACT_BOSS]
	slot3 = getProxy(FleetProxy)
	slot4 = getProxy(ChapterProxy)
	slot5_1 = ys.Battle.BattleConst.BattleScore.S
	slot6 = 0
	slot7_1 = 0
	slot8 = nil
	slot11 = slot3:getActivityFleets()[slot0_1.actId][slot0_1.mainFleetId]
	slot8 = bayProxy:getSortShipsByFleet(slot11)
	slot7_1 = slot11:getEndCost().oil

	if slot0_1.statistics.submarineAid then
		slot15 = slot3:getActivityFleets()[slot0_1.actId][Fleet.SUBMARINE_FLEET_ID]

		if slot15 then
			for slot20, slot21 in ipairs(bayProxy:getSortShipsByFleet(slot15)) do
				if slot0_1.statistics[slot21.id] then
					table.insert(slot8, slot21)

					slot7_1 = slot7_1 + slot21:getEndBattleExpend()
				end
			end
		else
			originalPrint("finish stage error: can not find submarine fleet.")
		end
	end

	slot13 = client.GeneralPackage(slot0_1, slot8)
	slot14 = {}

	for slot18, slot19 in ipairs(slot0_1.statistics._enemyInfoList) do
		table.insert(slot14, {
			enemy_id = slot19.id,
			damage_taken = slot19.damage,
			total_hp = slot19.totalHp
		})
	end

	slot13.enemy_info = slot14
	slot16 = client

	slot16:SendRequest(slot13, function (slot0)
		local slot1, slot2
		client.addShipsExp(slot0.ship_exp_list, slot0_1.statistics)

		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1, slot2 = client:GeneralLoot(slot0)

		slot0_0.GeneralPlayerCosume(SYSTEM_HP_SHARE_ACT_BOSS, ys.Battle.BattleConst.BattleScore.C < slot5_1, slot7_1, slot0.player_exp)
		client:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = SYSTEM_HP_SHARE_ACT_BOSS,
			statistics = slot0_1.statistics,
			score = slot5_1,
			drops = slot1,
			commanderExps = {},
			result = slot0.result,
			extraDrops = slot2
		})
	end)
end

return slot0_0
