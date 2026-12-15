slot0 = class("ShipEquipAllChangeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot8, slot9, slot10, slot12, slot13, slot19, slot3_1, slot4_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(BayProxy)
	slot4_1 = getProxy(EquipmentProxy)

	slot5 = function(slot0_2, slot1_2, slot2_2)
		return function (slot0_3)
			local slot1
			slot1 = pg.ConnectionMgr.GetInstance()

			slot1:Send(12006, {
				type = 0,
				ship_id = slot0_2,
				equip_id = slot1_2,
				pos = slot2_2
			}, 12007, function (slot0)
				local slot1, slot2, slot3
				if slot0.result == 0 then
					slot1 = slot3_1:getShipById(slot0_2)
					slot2 = slot1:getEquip(slot2_2)

					if slot2 then
						slot4_1:addEquipment(slot2)
					end

					slot3 = slot1_2 > 0 and slot4_1:getEquipmentById(slot1_2)
					slot3 = slot3 or nil

					if slot3 then
						slot3.count = 1

						slot4_1:removeEquipmentById(slot1_2, 1)
					end

					slot1:updateEquip(slot2_2, slot3)
					slot3_1:updateShip(slot1)
					existCall(slot0_3)
				else
					pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_equipToShip", slot0.result))
				end
			end)
		end
	end

	slot6 = function(slot0_2, slot1_2)
		return function (slot0_3)
			local slot1
			slot1 = pg.ConnectionMgr.GetInstance()

			slot1:Send(14201, {
				spweapon_id = slot1_2,
				ship_id = slot0_2
			}, 14202, function (slot0)
				local slot1, slot2, slot3
				if slot0.result == 0 then
					slot1 = slot3_1:getShipById(slot0_2)
					slot2 = slot1:GetSpWeapon()

					if slot2 then
						slot4_1:AddSpWeapon(slot2)
					end

					slot3 = slot1_2 > 0 and slot4_1:GetSpWeaponByUid(slot1_2)
					slot3 = slot3 or nil

					if slot3 then
						slot4_1:RemoveSpWeapon(slot3)
					end

					slot1:UpdateSpWeapon(slot3)
					slot3_1:updateShip(slot1)
					existCall(slot0_3)
				else
					pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_equipToShip", slot0.result))
				end
			end)
		end
	end

	slot7_1 = slot2.shipId
	slot8 = slot3_1:getShipById(slot7_1)

	if not slot8 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot7_1))

		return
	end

	slot9 = {}
	slot10 = {}
	slot12 = 0
	slot13 = 0

	for slot17, slot18 in ipairs(slot2.equipData) do
		slot19 = false

		if slot17 == 6 then
			if not (slot18 and slot18 and slot18.shipId == slot7_1 or not slot8.spWeapon) then
				if slot18 and slot18.shipId then
					table.insert(slot10, slot6(slot18.shipId, 0))
				end

				table.insert(slot10, slot6(slot7_1, slot18 and slot18.uid or 0))

				if slot8.spWeapon or slot18 and slot18.shipId then
					slot13 = slot13 + 1
				end
			end
		elseif not (slot18 and slot18 and slot18.shipId == slot7_1 and slot18.shipPos == slot17 or not slot8.equipments[slot17]) then
			if slot8.equipments[slot17] then
				table.insert(slot9, slot5(slot7_1, 0, slot17))
			end

			if slot18 and slot18.shipId and slot18.shipId ~= slot7_1 then
				table.insert(slot10, slot5(slot18.shipId, 0, slot18.shipPos))
			end

			table.insert(slot10, slot5(slot7_1, slot18 and slot18.id or 0, slot17))

			if slot8.equipments[slot17] or slot18 and slot18.shipId then
				slot12 = slot12 + 1
			end
		end
	end

	if slot12 > 0 and getProxy(PlayerProxy):getData():getMaxEquipmentBag() < slot4_1:getCapacity() + slot12 then
		NoPosMsgBox(i18n("switch_to_shop_tip_noPos"), openDestroyEquip, gotoChargeScene)

		return
	end

	if slot13 > 0 and slot4_1:GetSpWeaponCapacity() < slot4_1:GetSpWeaponCount() + slot13 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_bag_no_enough"))

		return
	end

	seriesAsync(table.mergeArray(slot9, slot10), function ()
		slot0_1:sendNotification(GAME.SHIP_EQUIP_ALL_CHANGE_DONE, slot7_1)
		pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_import_success"))
	end)
end

return slot0
