slot0 = class("UnequipFromShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot11, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot10_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4_1 = slot2.pos
	slot5_1 = slot2.callback
	slot6_1 = getProxy(BayProxy)
	slot7_1 = slot6_1:getShipById(slot3_1)

	if getProxy(PlayerProxy):getData():getMaxEquipmentBag() <= getProxy(EquipmentProxy):getCapacity() then
		NoPosMsgBox(i18n("switch_to_shop_tip_noPos"), openDestroyEquip, gotoChargeScene)

		if slot5_1 then
			slot5_1()
		end

		return
	end

	if slot7_1 == nil then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot3_1))

		if slot5_1 then
			slot5_1()
		end

		return
	end

	slot10_1 = slot7_1:getEquip(slot4_1)

	if not slot10_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_unequipFromShip_error_noEquip"))

		if slot5_1 then
			slot5_1()
		end

		return
	end

	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(12006, {
		type = 0,
		equip_id = 0,
		ship_id = slot3_1,
		pos = slot4_1
	}, 12007, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(EquipmentProxy)

			slot7_1:updateEquip(slot4_1, nil)
			slot6_1:updateShip(slot7_1)
			slot10_1:setSkinId(0)
			slot1:addEquipment(slot10_1)
			slot0_1:sendNotification(GAME.UNEQUIP_FROM_SHIP_DONE, slot7_1)
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_unequipFromShip_ok", slot10_1:getConfig("name")), "red")

			if slot7_1:getEquipSkin(slot4_1) > 0 and not slot7_1:checkCanEquipSkin(slot4_1, slot7_1:getEquipSkin(slot4_1)) then
				slot0_1:sendNotification(GAME.EQUIP_EQUIPMENTSKIN_TO_SHIP, {
					equipmentSkinId = 0,
					shipId = slot3_1,
					pos = slot4_1
				})
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_unequipFromShip", slot0.result))
		end

		if slot5_1 then
			slot5_1()
		end
	end)
end

return slot0
