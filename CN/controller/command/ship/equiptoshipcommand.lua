slot0 = class("EquipToShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot10, slot11, slot12, slot13, slot3_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.equipmentId
	slot4 = slot2.shipId
	slot5_1 = slot2.pos
	slot6_1 = slot2.callback
	slot7_1 = getProxy(BayProxy)
	slot8_1 = slot7_1:getShipById(slot4)

	if slot8_1 == nil then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot4))

		if slot6_1 then
			slot6_1(100)
		end

		return
	end

	slot9_1 = getProxy(EquipmentProxy)
	slot10 = slot9_1:getEquipmentById(slot3_1)
	slot11, slot12 = slot8_1:canEquipAtPos(slot10, slot5_1)

	if not slot11 then
		pg.TipsMgr.GetInstance():ShowTips(slot12)

		return
	end

	if not slot10 or slot10.count == 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_equipToShip_error_noEquip"))

		if slot6_1 then
			slot6_1(101)
		end

		return
	end

	slot13 = pg.ConnectionMgr.GetInstance()

	slot13:Send(12006, {
		type = 0,
		equip_id = slot3_1,
		ship_id = slot4,
		pos = slot5_1
	}, 12007, function (slot0)
		local slot1, slot2, slot4
		if slot0.result == 0 then
			slot1 = slot8_1:getEquip(slot5_1)
			slot4 = slot3_1
			slot2 = slot9_1:getEquipmentById(slot4)

			assert(slot2 and slot2.count > 0)

			slot2.count = 1

			if slot1 then
				slot9_1:addEquipment(slot1)
			end

			slot8_1:updateEquip(slot5_1, slot2)
			slot7_1:updateShip(slot8_1)
			slot9_1:removeEquipmentById(slot3_1, 1)
			slot0_1:sendNotification(GAME.EQUIP_TO_SHIP_DONE, slot8_1)
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_equipToShip_ok", slot2:getConfig("name")), "green")
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_DOCKYARD_EQUIPON)

			if slot6_1 then
				slot6_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_equipToShip", slot0.result))

			if slot6_1 then
				slot6_1()
			end
		end
	end)
end

return slot0
