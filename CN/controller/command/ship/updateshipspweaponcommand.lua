slot0 = class("UpdateShipSpWeaponCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot10, slot11, slot12, slot13, slot3_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.spWeaponUid
	slot3_1 = slot3_1 or 0
	slot4 = slot2.shipId
	slot5_1 = slot2.callback
	slot6_1 = getProxy(BayProxy)
	slot7_1 = getProxy(EquipmentProxy)
	slot8_1 = nil

	if slot3_1 and slot3_1 ~= 0 then
		slot8_1 = slot7_1:GetSpWeaponByUid(slot3_1)

		assert(slot8_1, "不存在该特殊兵装" .. slot3_1)

		if not slot8_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_equipToShip_error_noEquip"))

			return
		end
	end

	slot9_1 = slot6_1:getShipById(slot4)

	if slot9_1 == nil then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot4))

		return
	end

	slot10, slot11 = ShipStatus.ShipStatusCheck("onModify", slot9_1)

	if not slot10 then
		pg.TipsMgr.GetInstance():ShowTips(slot11)

		return
	end

	if not slot8_1 then
		if not slot9_1:GetSpWeapon() then
			return
		end

		if getProxy(EquipmentProxy):GetSpWeaponCapacity() <= getProxy(EquipmentProxy):GetSpWeaponCount() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_bag_no_enough"))

			return
		end
	end

	if slot8_1 then
		slot12, slot13 = slot9_1:CanEquipSpWeapon(slot8_1)

		if not slot12 then
			pg.TipsMgr.GetInstance():ShowTips(slot13)

			return
		end
	end

	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(14201, {
		spweapon_id = slot3_1,
		ship_id = slot4
	}, 14202, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = slot9_1:GetSpWeapon()
			slot2 = slot8_1

			if slot1 then
				slot7_1:AddSpWeapon(slot1)
			end

			slot9_1:UpdateSpWeapon(slot2)
			slot6_1:updateShip(slot9_1)

			if slot3_1 and slot3_1 ~= 0 then
				slot7_1:RemoveSpWeapon(slot2)
			end

			slot0_1:sendNotification(GAME.EQUIP_SPWEAPON_TO_SHIP_DONE, slot9_1)

			if slot3_1 and slot3_1 ~= 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ship_equipToShip_ok", slot2:GetName()), "green")
			end

			if slot1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ship_unequipFromShip_ok", slot1:GetName()), "red")
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_DOCKYARD_EQUIPON)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_equipToShip", slot0.result))
		end

		existCall(slot5_1)
	end)
end

return slot0
