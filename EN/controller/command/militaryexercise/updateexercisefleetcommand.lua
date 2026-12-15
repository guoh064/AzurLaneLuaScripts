slot0 = class("UpdateExerciseFleetCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot11, slot12, slot4_1, slot5_1, slot6_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3 = slot2.fleet
	slot4_1 = slot3.vanguardShips
	slot5_1 = slot3.mainShips
	slot6_1 = slot2.callback
	slot8_1 = getProxy(MilitaryExerciseProxy):getExerciseFleet()
	slot9_1 = Clone(slot8_1)
	slot11 = getProxy(FleetProxy):getFleetById(1)

	if table.getCount(slot5_1) == 0 or table.getCount(slot4_1) == 0 then
		slot4_1 = slot11.vanguardShips
		slot5_1 = slot11.mainShips
		slot0_1.resetFleet = true
	end

	if table.getCount(slot4_1) > 3 or table.getCount(slot5_1) > 3 then
		return
	end

	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(18008, {
		vanguard_ship_id_list = slot4_1,
		main_ship_id_list = slot5_1
	}, 18009, function (slot0)
		local slot1
		if slot0.result == 0 then
			local slot2_2
			slot1 = getProxy(MilitaryExerciseProxy)
			slot2_2 = {}

			_.each(slot4_1, function (slot0)
				table.insert(slot2_2, slot0)
			end)
			_.each(slot5_1, function (slot0)
				table.insert(slot2_2, slot0)
			end)
			slot8_1:updateShips(slot2_2)
			slot1:updateExerciseFleet(slot8_1)

			if slot0_1.resetFleet then
				slot0_1.resetFleet = nil

				slot0_1:sendNotification(GAME.EXERCISE_FLEET_RESET, slot8_1)
			end

			slot0_1:sendNotification(GAME.UPDATE_EXERCISE_FLEET_DONE, {
				oldFleet = slot9_1,
				newFleet = slot8_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end

		if slot6_1 then
			slot6_1()
		end
	end)
end

return slot0
