slot0 = class("BattleGateBossRushEX")
ys.Battle.BattleGateBossRushEX = slot0
slot0.__name = "BattleGateBossRushEX"

slot0.Entrance = function(slot0, slot1_1)
	local slot8, slot10, slot11, slot13, slot14, slot17, slot18, slot19, slot21, slot22, slot2_1, slot3_1, slot5_1, slot6_1, slot7_1, slot9_1, slot15_1, slot23_1, slot24_1
	slot2_1 = slot0.actId
	slot3_1 = getProxy(PlayerProxy)
	slot5_1 = getProxy(BayProxy)
	slot6_1 = pg.battle_cost_template[SYSTEM_BOSS_RUSH_EX]
	slot7_1 = slot6_1.oil_cost > 0
	slot8 = 0
	slot9_1 = 0
	slot10 = 0
	slot11 = 0
	slot13 = getProxy(ActivityProxy):getActivityById(slot2_1):GetSeriesData()
	slot14 = slot13:GetStaegLevel() + 1
	slot15_1 = slot13:GetExpeditionIds()[slot14]
	slot17, slot18 = slot13:GetStageFleets(slot13:GetMode(), slot14)
	slot19 = getProxy(FleetProxy):getActivityFleets()[slot2_1]
	slot21 = slot19[slot18]
	slot22 = {}
	slot23_1 = slot5_1:getSortShipsByFleet(slot19[slot17])

	for slot27, slot28 in ipairs(slot23_1) do
		slot22[#slot22 + 1] = slot28.id
	end

	slot24_1 = slot3_1:getRawData()

	if slot7_1 and slot24_1.oil < slot11 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot1_1.ShipVertify()
	BeginStageCommand.SendRequest(SYSTEM_BOSS_RUSH_EX, slot22, {
		slot15_1
	}, function (slot0)
		local slot1
		if slot7_1 then
			slot24_1:consume({
				gold = 0,
				oil = slot9_1
			})
		end

		if slot6_1.enter_energy_cost > 0 then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot23_1) do
				slot6:cosumeEnergy(slot1)
				slot5_1:updateShip(slot6)
			end
		end

		slot1 = slot3_1

		slot1:updatePlayer(slot24_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			prefabFleet = {},
			stageId = slot15_1,
			system = SYSTEM_BOSS_RUSH_EX,
			actId = slot2_1,
			token = slot0.key
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot9_1, slot11_1, slot12_1
	slot2 = pg.battle_cost_template[SYSTEM_BOSS_RUSH_EX]
	slot3_1 = getProxy(FleetProxy)
	slot4_1 = getProxy(BayProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot6_1 = ys.Battle.BattleConst.BattleScore.C < slot5_1
	slot7 = 0
	slot8_1 = {}
	slot9_1 = {}

	(function ()
		local slot0, slot2, slot5, slot6, slot7, slot9, slot10
		slot0 = slot0_1.actId
		slot2 = getProxy(ActivityProxy):getActivityById(slot0):GetSeriesData()
		slot5, slot6 = slot2:GetStageFleets(slot2:GetMode(), slot2:GetStaegLevel() + 1)
		slot7 = slot3_1:getActivityFleets()[slot0]
		slot9 = slot7[slot6]

		slot10 = function(slot0)
			table.insertto(slot9_1, _.values(slot0.commanderIds))
			table.insertto(slot8_1, slot4_1:getSortShipsByFleet(slot0))
		end

		slot10(slot7[slot5])

		if slot0_1.statistics.submarineAid then
			slot10(slot9)
		end
	end)()

	slot11_1 = slot1_1.GeneralPackage(slot0_1, slot8_1)
	slot11_1.commander_id_list = slot9_1

	slot12_1 = function(slot0)
		local slot1, slot3
		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1 = {
			system = SYSTEM_BOSS_RUSH_EX,
			statistics = slot0_1.statistics,
			score = slot5_1,
			result = slot0.result
		}
		slot3 = getProxy(ActivityProxy):getActivityById(slot0_1.actId)

		slot3:GetSeriesData():PassStage(slot1)
		getProxy(ActivityProxy):updateActivity(slot3)
		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, slot1)
	end

	seriesAsync({
		function (slot0_2)
			if slot6_1 then
				slot1_1:SendRequest(slot11_1, function (slot0)
					slot0_2(slot0)
				end)

				return
			end

			slot0_2({})
		end,
		function (slot0, slot1)
			slot12_1(slot1)
		end
	})
end

slot0.GetPreloadList = function(slot0)
	slot1, slot2 = ys.Battle.BattleGateBossRush.GetPreloadList(slot0)

	return slot1, slot2
end

return slot0
