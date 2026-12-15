slot0 = class("EquipFromShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot13, slot14, slot15, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.equipmentId
	slot4_1 = slot2.shipId
	slot5_1 = slot2.pos
	slot6_1 = slot2.oldShipId
	slot7_1 = slot2.oldPos
	slot8_1 = getProxy(BayProxy)
	slot9_1 = getProxy(EquipmentProxy)
	slot10_1 = slot8_1:getShipById(slot4_1)

	if not slot10_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot4_1))

		return
	end

	if slot10_1:getEquip(slot5_1) and getProxy(PlayerProxy):getData():getMaxEquipmentBag() <= slot9_1:getCapacity() then
		NoPosMsgBox(i18n("switch_to_shop_tip_noPos"), openDestroyEquip, gotoChargeScene)

		return
	end

	slot11_1 = slot8_1:getShipById(slot6_1)

	if not slot11_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot6_1))

		return
	end

	slot12_1 = slot11_1:getEquip(slot7_1)

	if not slot12_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_equipToShip_error_noEquip"))

		return
	end

	slot13, slot14 = slot10_1:canEquipAtPos(slot12_1, slot5_1)

	if not slot13 then
		pg.TipsMgr.GetInstance():ShowTips(slot14)

		return
	end

	slot15 = {}

	table.insert(slot15, function (slot0)
		local slot1
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			content = i18n("ship_equip_exchange_tip", slot11_1:getName(), slot12_1:getConfig("name"), slot10_1:getName()),
			onYes = slot0
		})
	end)
	table.insert(slot15, function (slot0_2)
		local slot1
		slot1 = pg.ConnectionMgr.GetInstance()

		slot1:Send(12006, {
			type = 0,
			equip_id = 0,
			ship_id = slot6_1,
			pos = slot7_1
		}, 12007, function (slot0)
			local slot1
			if slot0.result == 0 then
				slot1 = slot11_1:getEquip(slot7_1)

				slot11_1:updateEquip(slot7_1, nil)
				slot8_1:updateShip(slot11_1)

				if slot10_1.id == slot11_1.id then
					slot10_1 = slot11_1
				end

				slot9_1:addEquipment(slot1)
				slot0_2(slot10_1, slot3_1, slot4_1, slot5_1)
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_unequipFromShip", slot0.result))
			end
		end)
	end)
	seriesAsync(slot15, function (slot0_2, slot1_2, slot2, slot3_2)
		local slot6, slot4_2
		slot6 = slot1_2
		slot4_2 = slot9_1:getEquipmentById(slot6)
		slot4_2.count = 1

		assert(slot4_2 and slot4_2.count > 0)
		pg.ConnectionMgr.GetInstance():Send(12006, {
			type = 0,
			equip_id = slot1_2,
			ship_id = slot2,
			pos = slot3_2
		}, 12007, function (slot0)
			local slot1, slot2
			if slot0.result == 0 then
				slot1 = slot0_2:getEquip(slot3_2)
				slot2 = pg.equip_skin_template

				if slot1 then
					slot9_1:addEquipment(slot1)
				end

				slot0_2:updateEquip(slot3_2, slot4_2)
				slot8_1:updateShip(slot0_2)
				slot9_1:removeEquipmentById(slot1_2, 1)
				slot0_1:sendNotification(GAME.EQUIP_TO_SHIP_DONE, slot0_2)
				pg.TipsMgr.GetInstance():ShowTips(i18n("ship_equipToShip_ok", Equipment.getConfigData(slot1_2).name), "green")
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_equipToShip", slot0.result))
			end
		end)
	end)
end

return slot0
