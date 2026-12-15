slot0 = class("ConfirmReforgeSpWeaponCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.uid
	slot3_1 = slot3_1 or 0
	slot4_1 = slot2.shipId
	slot4_1 = slot4_1 or 0
	slot5_1 = slot2.op

	pg.ConnectionMgr.GetInstance():Send(14207, {
		ship_id = slot4_1,
		spweapon_id = slot3_1,
		cmd = slot5_1
	}, 14208, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1, slot2 = EquipmentProxy.StaticGetSpWeapon(slot4_1, slot3_1)

			if slot5_1 == SpWeapon.CONFIRM_OP_EXCHANGE then
				slot1:SetBaseAttributes(slot1:GetAttributeOptions())
			end

			slot1:SetAttributeOptions({
				0,
				0
			})

			if slot2 then
				slot2:UpdateSpWeapon(slot1)
				getProxy(BayProxy):updateShip(slot2)
			else
				getProxy(EquipmentProxy):AddSpWeapon(slot1)
			end

			slot0_1:sendNotification(GAME.CONFIRM_REFORGE_SPWEAPON_DONE, slot1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("common", slot0.result))
		end
	end)
end

return slot0
