slot0 = class("BattleGateTest")
ys.Battle.BattleGateTest = slot0
slot0.__name = "BattleGateTest"

slot0.Entrance = function(slot0, slot1_1)
	local slot4, slot9, slot7_1, slot8_1
	if not slot1_1.LegalFleet(slot0.mainFleetId) then
		return
	end

	slot4 = {}

	for slot10, slot11 in ipairs(getProxy(BayProxy):getSortShipsByFleet(getProxy(FleetProxy):getFleetById(slot0.mainFleetId))) do
		slot4[#slot4 + 1] = slot11.id
	end

	slot7_1 = slot0.mainFleetId
	slot8_1 = slot0.stageId
	slot9 = pg.expedition_data_template[slot8_1].dungeon_id

	BeginStageCommand.SendRequest(SYSTEM_TEST, slot4, {
		slot8_1
	}, function (slot0)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			mainFleetId = slot7_1,
			prefabFleet = {},
			stageId = slot8_1,
			system = SYSTEM_TEST,
			token = slot0.key
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot6, slot7, slot5_1
	slot2 = pg.battle_cost_template[SYSTEM_TEST]
	slot3 = getProxy(FleetProxy)
	slot4 = getProxy(BayProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot6 = 0
	slot7 = {}

	slot1_1:SendRequest(slot1_1.GeneralPackage(slot0_1, slot4:getSortShipsByFleet(slot3:getFleetById(slot0_1.mainFleetId))), function (slot0)
		slot0_1.statistics.mvpShipID = -1

		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = SYSTEM_TEST,
			statistics = slot0_1.statistics,
			score = slot5_1,
			drops = {},
			commanderExps = {},
			result = slot0.result,
			extraDrops = {}
		})
	end)
end

return slot0
