slot0 = class("UpdateShipEquipmentSkinCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot9, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3 = slot2.shipId
	slot4_1 = slot2.pos
	slot5_1 = slot2.equipmentSkinId
	slot6_1 = getProxy(EquipmentProxy)

	if slot5_1 and slot5_1 ~= 0 then
		slot7_1 = slot6_1:getEquipmnentSkinById(slot5_1)

		assert(slot7_1, "不存在该外观" .. slot5_1)

		if not slot7_1 or slot7_1.count == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_count_noenough"))

			return
		end
	end

	slot7_1 = getProxy(BayProxy)
	slot8_1 = slot7_1:getShipById(slot3)

	if not slot8_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_no_new_ship"))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(12036, {
		ship_id = slot3,
		equip_skin_id = slot5_1,
		pos = slot4_1
	}, 12037, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot8_1:getEquipSkin(slot4_1)

			slot8_1:updateEquipmentSkin(slot4_1, slot5_1)
			slot7_1:updateShip(slot8_1)

			if slot5_1 and slot5_1 ~= 0 then
				if slot1 and slot1 ~= 0 then
					slot6_1:addEquipmentSkin(slot1, 1)
				end

				slot6_1:useageEquipmnentSkin(slot5_1)
				pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_replace_done"))
			else
				slot6_1:addEquipmentSkin(slot1, 1)
				pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_unload"))
			end

			slot0_1:sendNotification(GAME.EQUIP_EQUIPMENTSKIN_TO_SHIP_DONE, {
				ship = slot8_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
