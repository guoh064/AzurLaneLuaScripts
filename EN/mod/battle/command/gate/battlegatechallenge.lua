slot0 = class("BattleGateChallenge")
ys.Battle.BattleGateChallenge = slot0
slot0.__name = "BattleGateChallenge"

slot0.Entrance = function(slot0, slot1_1)
	local slot9, slot10, slot12, slot13, slot14, slot2_1, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1, slot11_1, slot16_1, slot17_1, slot19_1
	slot2_1 = slot0.mode
	slot3_1 = slot0.actId
	slot4_1 = getProxy(PlayerProxy)
	slot5_1 = getProxy(BayProxy)
	slot7_1 = pg.battle_cost_template[SYSTEM_CHALLENGE]
	slot8_1 = slot7_1.oil_cost > 0
	slot9 = {}
	slot10 = 0
	slot11_1 = 0
	slot12 = 0
	slot13 = 0
	slot14 = getProxy(ChallengeProxy):getUserChallengeInfo(slot2_1)
	slot16_1 = slot14:getRegularFleet():getShips(false)

	for slot20, slot21 in ipairs(slot16_1) do
		slot9[#slot9 + 1] = slot21.id
	end

	slot17_1 = slot4_1:getData()

	if slot8_1 and slot17_1.oil < slot13 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot19_1 = slot14:getNextStageID()

	slot1_1.ShipVertify()
	BeginStageCommand.SendRequest(SYSTEM_CHALLENGE, slot9, {
		slot19_1,
		{
			slot14:getLevel(),
			slot2_1
		}
	}, function (slot0)
		local slot1
		if slot8_1 then
			slot17_1:consume({
				gold = 0,
				oil = slot11_1
			})
		end

		if slot7_1.enter_energy_cost > 0 then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot16_1) do
				slot6:cosumeEnergy(slot1)
				slot5_1:updateShip(slot6)
			end
		end

		slot1 = slot4_1

		slot1:updatePlayer(slot17_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			prefabFleet = {},
			stageId = slot19_1,
			system = SYSTEM_CHALLENGE,
			actId = slot3_1,
			token = slot0.key,
			mode = slot2_1
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot2, slot3, slot7, slot8, slot13, slot5_1, slot6_1, slot9_1
	slot2 = pg.battle_cost_template[SYSTEM_CHALLENGE]
	slot3 = getProxy(FleetProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot6_1 = 0
	slot7 = {}
	slot7 = {}
	slot8 = slot0_1.mode
	slot9_1 = getProxy(ChallengeProxy):getUserChallengeInfo(slot8)

	for slot15, slot16 in ipairs(slot9_1:getRegularFleet():getShips(true)) do
		table.insert(slot7, slot16)
	end

	slot6_1 = 0
	slot13 = slot1_1.GeneralPackage(slot0_1, slot7)
	slot13.data2 = {
		slot9_1:getLevel(),
		slot8
	}

	slot1_1:SendRequest(slot13, function (slot0)
		local slot1, slot2, slot5, slot6
		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics)

		slot0_1.statistics.mvpShipID = slot0.mvp
		slot1, slot2 = slot1_1:GeneralLoot(slot0)

		slot1_1.GeneralPlayerCosume(SYSTEM_CHALLENGE, ys.Battle.BattleConst.BattleScore.C < slot5_1, slot6_1, slot0.player_exp, exFlag)
		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = SYSTEM_CHALLENGE,
			statistics = slot0_1.statistics,
			score = slot5_1,
			drops = slot1,
			commanderExps = {},
			result = slot0.result,
			extraDrops = slot2
		})

		slot5 = slot9_1

		slot6 = function(slot0)
			local slot1
			slot1 = slot0_1.statistics[slot0]

			if slot1 then
				slot9_1:updateShipHP(slot0, slot1.bp)
			end
		end

		for slot10, slot11 in pairs(slot5:getShipUIDList()) do
			slot6(slot11)
		end
	end)
end

slot0.GetPreloadList = function(slot0)
	local slot1, slot5, slot6, slot8
	slot1 = {}
	slot2 = nil
	slot3 = ys.Battle.BattleResourceManager.GetInstance()
	slot5 = getProxy(ChallengeProxy):getUserChallengeInfo(slot0.mode)
	slot6 = slot5:getRegularFleet()

	for slot11, slot12 in ipairs(slot6:getShips(false)) do
		table.insert(slot1, slot12)
	end

	slot8 = slot6:buildBattleBuffList()
	slot6 = slot5:getSubmarineFleet()

	for slot12, slot13 in ipairs(slot6:getShips(false)) do
		table.insert(slot1, slot13)
	end

	for slot12, slot13 in ipairs(slot6:buildBattleBuffList()) do
		table.insert(slot8, slot13)
	end

	slot9, slot10 = slot3.GetPlayerShipResource(slot1, slot0.system)

	for slot14, slot15 in ipairs(slot3.GetCommanderBuffRes(slot8)) do
		table.insert(slot9, slot15)
	end

	return slot9, slot10
end

return slot0
