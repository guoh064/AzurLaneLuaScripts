slot0 = class("EquipESkinFormShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot13, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1
	slot2 = slot1:getBody()
	slot3 = slot2.oldShipId
	slot4_1 = slot2.oldShipPos
	slot5_1 = slot2.newShipId
	slot6_1 = slot2.newShipPos
	slot7_1 = getProxy(EquipmentProxy)
	slot8_1 = getProxy(BayProxy)
	slot9_1 = slot8_1:getShipById(slot3)

	if not slot9_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_no_old_ship"))

		return
	end

	slot10_1 = slot9_1:getEquipSkin(slot4_1)

	if slot10_1 == 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_no_old_skinorequipment"))

		return
	end

	slot11_1 = slot8_1:getShipById(slot5_1)

	if not slot11_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_no_new_ship"))

		return
	end

	slot12_1 = function()
		local slot0, slot1
		slot0 = slot7_1:getEquipmnentSkinById(slot10_1)

		if not slot0 or slot0.count == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_count_noenough"))

			return
		end

		slot1 = pg.ConnectionMgr.GetInstance()

		slot1:Send(12036, {
			ship_id = slot5_1,
			equip_skin_id = slot10_1,
			pos = slot6_1
		}, 12037, function (slot0)
			local slot1
			if slot0.result == 0 then
				slot1 = slot11_1:getEquipSkin(slot6_1)

				if slot1 ~= 0 then
					slot7_1:addEquipmentSkin(slot1, 1)
					pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_unload"))
				end

				slot11_1:updateEquipmentSkin(slot6_1, slot10_1)
				slot8_1:updateShip(slot11_1)
				slot7_1:useageEquipmnentSkin(slot10_1)
				pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_replace_done"))
				slot0_1:sendNotification(GAME.EQUIP_EQUIPMENTSKIN_FROM_SHIP_DONE)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_unload_failed" .. slot0.result))
			end
		end)
	end

	slot13 = pg.ConnectionMgr.GetInstance()

	slot13:Send(12036, {
		equip_skin_id = 0,
		ship_id = slot3,
		pos = slot4_1
	}, 12037, function (slot0)
		if slot0.result == 0 then
			slot9_1:updateEquipmentSkin(slot4_1, 0)
			slot8_1:updateShip(slot9_1)
			slot7_1:addEquipmentSkin(slot10_1, 1)
			slot12_1()
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_unload_failed" .. slot0.result))
		end
	end)
end

return slot0
