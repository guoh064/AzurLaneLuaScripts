slot0 = class("UpdateFleetCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.fleet
	slot4_1 = slot2.callback

	assert(isa(slot3_1, Fleet), "should be an instance of Fleet")

	slot5_1 = getProxy(PlayerProxy)
	slot6_1 = getProxy(FleetProxy)
	slot7_1 = slot6_1:getFleetById(slot3_1.id)

	if slot7_1 == nil then
		return
	end

	slot8_1 = {}

	_.each(slot3_1.vanguardShips, function (slot0)
		slot8_1[#slot8_1 + 1] = slot0
	end)
	_.each(slot3_1.mainShips, function (slot0)
		slot8_1[#slot8_1 + 1] = slot0
	end)
	_.each(slot3_1.subShips, function (slot0)
		slot8_1[#slot8_1 + 1] = slot0
	end)

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(12102, {
		id = slot3_1.id,
		ship_list = slot8_1
	}, 12103, function (slot0)
		if slot0.result == 0 then
			slot3_1.name = slot7_1.name

			slot6_1:updateFleet(slot3_1)

			if slot3_1:isEmpty() and slot5_1.combatFleetId == slot3_1.id then
				slot5_1.combatFleetId = 1
			end

			slot0_1:sendNotification(GAME.UPDATE_FLEET_DONE, slot3_1.id)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("fleet_updateFleet", slot0.result))
		end

		if slot4_1 ~= nil then
			slot4_1()
		end
	end)
end

return slot0
