slot0 = class("BattleGateBossRush")
ys.Battle.BattleGateBossRush = slot0
slot0.__name = "BattleGateBossRush"

slot0.Entrance = function(slot0_1, slot1_1)
	local slot9, slot10, slot13, slot14, slot15, slot16, slot17, slot18, slot21, slot2_1, slot3_1, slot5_1, slot6_1, slot7_1, slot11_1, slot19_1, slot20_1, slot22_1
	slot2_1 = slot0_1.actId
	slot3_1 = getProxy(PlayerProxy)
	slot5_1 = getProxy(BayProxy)
	slot6_1 = pg.battle_cost_template[SYSTEM_BOSS_RUSH]
	slot7_1 = slot6_1.oil_cost > 0
	slot9 = getProxy(ActivityProxy):getActivityById(slot2_1):GetSeriesData()
	slot10 = slot9:GetStaegLevel() + 1
	slot11_1 = slot9:GetExpeditionIds()[slot10]
	slot13, slot14 = slot9:GetStageFleets(slot9:GetMode(), slot10)
	slot15 = getProxy(FleetProxy):getActivityFleets()[slot2_1]
	slot16 = slot15[slot13]
	slot17 = slot15[slot14]
	slot18 = {}
	slot19_1 = slot5_1:getSortShipsByFleet(slot16)

	for slot23, slot24 in ipairs(slot19_1) do
		slot18[#slot18 + 1] = slot24.id
	end

	slot20_1 = slot3_1:getRawData()
	slot21 = slot16:GetCostSum().oil

	if slot7_1 and slot20_1.oil < slot21 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot1_1.ShipVertify()

	slot22_1 = slot16:getStartCost().oil

	BeginStageCommand.SendRequest(SYSTEM_BOSS_RUSH, slot18, {
		slot11_1
	}, function (slot0)
		local slot1
		if slot7_1 then
			slot20_1:consume({
				gold = 0,
				oil = slot22_1
			})
		end

		if slot6_1.enter_energy_cost > 0 then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot19_1) do
				slot6:cosumeEnergy(slot1)
				slot5_1:updateShip(slot6)
			end
		end

		slot3_1:updatePlayer(slot20_1)

		slot1 = {
			prefabFleet = {},
			stageId = slot11_1,
			system = SYSTEM_BOSS_RUSH,
			actId = slot2_1,
			token = slot0.key,
			continuousBattleTimes = slot0_1.continuousBattleTimes,
			totalBattleTimes = slot0_1.totalBattleTimes,
			curIndex = slot0_1.curIndex,
			maxIndex = slot0_1.maxIndex
		}

		if slot0_1.curIndex then
			slot1_1:sendNotification(GAME.CONTINUE_STAGE_DONE, slot1)
		else
			slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, slot1)
		end
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot2, slot6, slot11, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1, slot9_1
	slot2 = pg.battle_cost_template[SYSTEM_BOSS_RUSH]
	slot3_1 = getProxy(FleetProxy)
	slot4_1 = getProxy(BayProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot6 = 0
	slot7_1 = {}
	slot8_1 = {}
	slot9_1 = false

	(function ()
		local slot0, slot2, slot5, slot6, slot7, slot9, slot10
		slot0 = slot0_1.actId
		slot2 = getProxy(ActivityProxy):getActivityById(slot0):GetSeriesData()

		if not slot2 then
			slot9_1 = true

			return
		end

		slot5, slot6 = slot2:GetStageFleets(slot2:GetMode(), slot2:GetStaegLevel() + 1)
		slot7 = slot3_1
		slot7 = slot7:getActivityFleets()[slot0]
		slot9 = slot7[slot6]

		slot10 = function(slot0)
			table.insertto(slot8_1, _.values(slot0.commanderIds))
			table.insertto(slot7_1, slot4_1:getSortShipsByFleet(slot0))
		end

		slot10(slot7[slot5])

		if slot0_1.statistics.submarineAid then
			slot10(slot9)
		end
	end)()

	if slot9_1 then
		slot1_1:sendNotification(GAME.FINISH_STAGE_ERROR)

		return
	end

	slot11 = slot1_1.GeneralPackage(slot0_1, slot7_1)
	slot11.commander_id_list = slot8_1

	slot1_1:SendRequest(slot11, function (slot0)
		local slot1, slot3
		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1 = {
			system = SYSTEM_BOSS_RUSH,
			statistics = slot0_1.statistics,
			score = slot5_1,
			result = slot0.result
		}
		slot3 = getProxy(ActivityProxy):getActivityById(slot0_1.actId)

		slot3:GetSeriesData():PassStage(slot1)
		getProxy(ActivityProxy):updateActivity(slot3)
		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, slot1)
	end)
end

slot0.GetPreloadList = function(slot0)
	local slot1, slot2, slot6, slot15, slot16
	slot1 = {}
	slot2 = {}
	slot3 = nil
	slot4 = ys.Battle.BattleResourceManager.GetInstance()
	slot6 = getProxy(BayProxy)
	slot8 = getProxy(ActivityProxy):getActivityById(slot0.actId):GetSeriesData()
	slot10 = slot8:GetFleetIds()
	slot12, slot13 = slot8:GetStageFleets(slot8:GetMode(), slot8:GetStaegLevel() + 1)
	slot14 = getProxy(FleetProxy):getActivityFleets()[slot0.actId]
	slot15 = slot14[slot12]
	slot16 = slot14[slot13]

	if slot15 then
		for slot21, slot22 in ipairs(slot15:GetRawShipIds()) do
			table.insert(slot1, slot6:getShipById(slot22))
		end

		slot2 = slot15:buildBattleBuffList()
	end

	if slot16 then
		for slot21, slot22 in ipairs(slot16:GetRawShipIds()) do
			table.insert(slot1, slot6:getShipById(slot22))
		end

		for slot21, slot22 in ipairs(slot16:buildBattleBuffList()) do
			table.insert(slot2, slot22)
		end
	end

	slot17, slot18 = slot4.GetPlayerShipResource(slot1, slot0.system)

	for slot22, slot23 in ipairs(slot4.GetCommanderBuffRes(slot2)) do
		table.insert(slot17, slot23)
	end

	return slot17, slot18
end

return slot0
