slot0 = class("EquipCommanderToFleetCommande", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot10, slot4_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3 = slot2.commanderId
	slot4_1 = slot2.pos
	slot5 = slot2.fleetId
	slot6_1 = slot2.callback
	slot7_1 = nil

	if slot3 ~= 0 then
		slot7_1 = getProxy(CommanderProxy):getCommanderById(slot3)

		if not slot7_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_not_exist"))

			return
		end
	end

	slot8_1 = getProxy(FleetProxy)
	slot9_1 = slot8_1:getFleetById(slot5)

	if not slot9_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_fleet_not_exist"))

		return
	end

	if slot3 == 0 and not slot9_1:getCommanderByPos(slot4_1) then
		if slot6_1 then
			slot6_1()
		end

		return
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(25006, {
		groupid = slot5,
		pos = slot4_1,
		commanderid = slot3
	}, 25007, function (slot0)
		if slot0.result == 0 then
			slot9_1:updateCommanderByPos(slot4_1, slot7_1)
			slot8_1:updateFleet(slot9_1)

			if slot6_1 then
				slot6_1(slot9_1)
			end

			slot0_1:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_equip_to_fleet_erro", slot0.result))
		end
	end)
end

return slot0
