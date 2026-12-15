slot0 = class("BattleGatePerform")
ys.Battle.BattleGatePerform = slot0
slot0.__name = "BattleGatePerform"

slot0.Entrance = function(slot0, slot1_1)
	local slot4, slot5, slot7, slot2_1, slot6_1
	slot2_1 = slot0.stageId

	print(slot2_1)

	slot4 = ys.Battle.BattleDataFunction.GetDungeonTmpDataByID(pg.expedition_data_template[slot2_1].dungeon_id).fleet_prefab or {}
	slot5 = {}

	if slot0.mainFleetId then
		slot6_1 = getProxy(BayProxy)
		slot7 = getProxy(FleetProxy)

		if not slot1_1.LegalFleet(slot0.mainFleetId) then
			return
		end

		for slot13, slot14 in ipairs(slot6_1:getSortShipsByFleet(slot7:getFleetById(slot0.mainFleetId))) do
			slot5[#slot5 + 1] = slot14.id
		end
	end

	slot6_1 = {
		stageId = slot2_1,
		system = SYSTEM_PERFORM,
		memory = slot0.memory,
		exitCallback = slot0.exitCallback,
		prefabFleet = slot4,
		mainFleetId = slot0.mainFleetId
	}

	if slot0.memory then
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, slot6_1)
	else
		BeginStageCommand.SendRequest(SYSTEM_PERFORM, slot5, {
			slot2_1
		}, function (slot0)
			slot1_1:sendNotification(GAME.STORY_UPDATE, {
				storyId = tostring(slot2_1)
			})

			slot6_1.token = slot0.key

			slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, slot6_1)
		end, function (slot0)
			slot1_1:RequestFailStandardProcess(slot0)
		end)
	end
end

slot0.Exit = function(slot0_1, slot1_1)
	if slot0_1.memory then
		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = SYSTEM_PERFORM
		})
	else
		slot1_1:SendRequest(slot1_1.GeneralPackage(slot0_1, {}), function (slot0)
			print(slot0_1.exitCallback)
			slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
				system = SYSTEM_PERFORM,
				exitCallback = slot0_1.exitCallback
			})
		end, function (slot0)
			slot1_1:RequestFailStandardProcess(slot0)
		end)
	end
end

return slot0
