slot0 = class("EquipSpWeaponFromShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4_1 = slot2.oldShipId
	slot5_1 = slot2.spWeaponUid
	slot6_1 = getProxy(BayProxy)
	slot7_1 = getProxy(EquipmentProxy)
	slot8_1, slot9_1, slot10_1 = nil

	if not (function ()
		local slot0, slot1, slot2, slot3, slot4, slot5
		slot9_1 = slot6_1:getShipById(slot3_1)

		if slot9_1 == nil then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot3_1))

			return
		end

		slot0, slot1 = ShipStatus.ShipStatusCheck("onModify", slot9_1)

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)

			return
		end

		if slot9_1:GetSpWeapon() and getProxy(EquipmentProxy):GetSpWeaponCapacity() <= getProxy(EquipmentProxy):GetSpWeaponCount() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_bag_no_enough"))

			return
		end

		slot10_1 = slot6_1:getShipById(slot4_1)

		if slot10_1 == nil then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot4_1))

			return
		end

		slot2, slot1 = ShipStatus.ShipStatusCheck("onModify", slot10_1)

		if not slot2 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)

			return
		end

		slot2, slot3 = ShipStatus.ShipStatusCheck("onModify", slot10_1)

		if not slot2 then
			pg.TipsMgr.GetInstance():ShowTips(slot3)
		end

		slot8_1 = slot10_1:GetSpWeapon()

		if not slot8_1 or slot8_1:GetUID() ~= slot5_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_equipToShip_error_noEquip"))

			return
		end

		slot4, slot5 = slot9_1:CanEquipSpWeapon(slot8_1)

		if not slot4 then
			pg.TipsMgr.GetInstance():ShowTips(slot5)

			return
		end

		return true
	end)() then
		return
	end

	seriesAsync({
		function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("ship_equip_exchange_tip", slot10_1:getName(), slot8_1:GetName(), slot9_1:getName()),
				onYes = slot0
			})
		end,
		function (slot0_2)
			local slot1
			slot1 = pg.ConnectionMgr.GetInstance()

			slot1:Send(14201, {
				spweapon_id = 0,
				ship_id = slot4_1
			}, 14202, function (slot0)
				local slot1, slot2
				if slot0.result == 0 then
					slot1 = slot6_1:getShipById(slot4_1)
					slot2 = slot1:GetSpWeapon()

					slot1:UpdateSpWeapon(nil)
					slot6_1:updateShip(slot1)
					slot7_1:AddSpWeapon(slot2)
					slot0_2(slot2:GetUID())
				else
					pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_unequipFromShip", slot0.result))
				end
			end)
		end,
		function (slot0, slot1_2)
			local slot2
			slot2 = pg.ConnectionMgr.GetInstance()

			slot2:Send(14201, {
				spweapon_id = slot1_2,
				ship_id = slot3_1
			}, 14202, function (slot0)
				local slot1, slot2, slot3
				if slot0.result == 0 then
					slot1 = slot6_1:getShipById(slot3_1)
					slot2 = slot1:GetSpWeapon()

					if slot2 then
						slot7_1:AddSpWeapon(slot2)
					end

					slot3 = slot7_1:GetSpWeaponByUid(slot1_2)

					slot1:UpdateSpWeapon(slot3)
					slot6_1:updateShip(slot1)
					slot7_1:RemoveSpWeapon(slot3)
					slot0_1:sendNotification(GAME.EQUIP_SPWEAPON_TO_SHIP_DONE, slot1)
					pg.TipsMgr.GetInstance():ShowTips(i18n("ship_equipToShip_ok", slot3:GetName()), "green")
				else
					pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_equipToShip", slot0.result))
				end
			end)
		end
	})
end

return slot0
