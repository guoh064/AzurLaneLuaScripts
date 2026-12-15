slot0 = class("ModShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot9, slot14, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3 = slot2.shipId
	slot4_1 = slot2.shipIds
	slot4_1 = slot4_1 or {}
	slot5_1 = getProxy(BayProxy)
	slot6_1 = slot5_1:getShipById(slot3)
	slot7_1 = Clone(slot6_1)

	if not slot6_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot3))

		return
	end

	if table.getCount(slot4_1) == 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("word_materal_no_enough"))

		return
	end

	slot8_1 = {}

	for slot12, slot13 in ipairs(slot4_1) do
		slot14 = slot5_1:getShipById(slot13)

		if not slot14 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot13))

			return
		end

		table.insert(slot8_1, slot14)
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(12017, {
		ship_id = slot3,
		material_id_list = slot4_1
	}, 12018, function (slot0)
		local slot1, slot2, slot8
		if slot0.result == 0 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_SHIP_INTENSIFY, #slot4_1)

			slot1 = {}
			slot2 = getProxy(EquipmentProxy)

			for slot6, slot7 in ipairs(slot8_1) do
				for slot11, slot12 in ipairs(slot7.equipments) do
					if slot12 then
						slot2:addEquipment(slot12)

						if not slot1[slot12.id] then
							slot1[slot12.id] = slot12:clone()
						else
							slot1[slot12.id].count = slot1[slot12.id].count + 1
						end
					end

					if slot7:getEquipSkin(slot11) ~= 0 then
						slot2:addEquipmentSkin(slot7:getEquipSkin(slot11), 1)
						slot7:updateEquipmentSkin(slot11, 0)
						pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_unload"))
					end
				end

				slot8 = slot7:GetSpWeapon()

				if slot8 then
					slot7:UpdateSpWeapon(nil)
					slot2:AddSpWeapon(slot8)
				end

				slot5_1:removeShip(slot7)
			end

			for slot7, slot8 in pairs(ShipModLayer.getModExpAdditions(slot6_1, slot8_1)) do
				slot6_1:addModAttrExp(slot7, slot8)
			end

			slot5_1:updateShip(slot6_1)
			slot0_1:sendNotification(GAME.MOD_SHIP_DONE, {
				oldShip = slot7_1,
				newShip = slot6_1,
				equipments = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_modShip_error", slot0.result))
		end
	end)
end

return slot0
