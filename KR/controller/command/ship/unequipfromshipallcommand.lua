slot0 = class("UnEquipFromShipAllCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot6, slot7, slot11, slot12, slot3_1, slot10_1
	slot3_1 = slot1:getBody().shipId
	slot5 = getProxy(BayProxy):getShipById(slot3_1)

	if slot5 == nil then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot3_1))

		return
	end

	slot6 = #slot5.equipments
	slot7 = 0

	for slot11, slot12 in pairs(slot5.equipments) do
		if slot12 then
			slot7 = slot7 + 1
		end
	end

	if getProxy(PlayerProxy):getData():getMaxEquipmentBag() < getProxy(EquipmentProxy):getCapacity() + slot7 then
		NoPosMsgBox(i18n("switch_to_shop_tip_noPos"), openDestroyEquip, gotoChargeScene)

		return
	end

	slot10_1 = slot5:GetSpWeapon()
	slot11 = getProxy(EquipmentProxy):GetSpWeaponCapacity()
	slot12 = getProxy(EquipmentProxy):GetSpWeaponCount()

	if slot10_1 and slot11 <= slot12 then
		NoPosMsgBox(i18n("switch_to_shop_tip_noPos"), OpenSpWeaponPage, gotoChargeScene)

		return
	end

	slot0_1:fun(slot5, 1, slot6, function ()
		if slot10_1 then
			slot0_1:sendNotification(GAME.EQUIP_SPWEAPON_TO_SHIP, {
				shipId = slot3_1
			})
		end
	end)
end

slot0.fun = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot7, slot5_1, slot6_1
	if slot3_1 < slot2_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_unequip_all_success"))
		slot0_1:sendNotification(GAME.UNEQUIP_FROM_SHIP_DONE, slot1_1)
		existCall(slot4_1)

		return
	end

	slot5_1 = getProxy(BayProxy)
	slot6_1 = slot1_1:getEquip(slot2_1)

	if not slot6_1 then
		slot0_1:fun(slot1_1, slot2_1 + 1, slot3_1, slot4_1)

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(12006, {
		type = 0,
		equip_id = 0,
		ship_id = slot1_1.id,
		pos = slot2_1
	}, 12007, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(EquipmentProxy)

			slot1_1:updateEquip(slot2_1, nil)
			slot5_1:updateShip(slot1_1)
			slot1:addEquipment(slot6_1)
			slot0_1:fun(slot1_1, slot2_1 + 1, slot3_1, slot4_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_unequipFromShip", slot0.result))
		end
	end)
end

return slot0
