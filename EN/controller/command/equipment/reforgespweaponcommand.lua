slot0 = class("ReforgeSpWeaponCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot9, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.uid
	slot3_1 = slot3_1 or 0
	slot4_1 = slot2.shipId
	slot4_1 = slot4_1 or 0
	slot5_1 = getProxy(BagProxy)
	slot6_1 = getProxy(PlayerProxy)
	slot7 = 0

	if not (function ()
		local slot0, slot1, slot4, slot3_2
		slot0, slot1 = EquipmentProxy.StaticGetSpWeapon(slot4_1, slot3_1)

		if not _.all(slot0:GetAttributeOptions(), function (slot0)
			return slot0 == 0
		end) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_attr_modify"))

			return
		end

		slot3_2 = slot5_1:getRawData()
		slot4 = slot6_1:getData()

		if not _.all(slot0:GetUpgradeConfig().reset_use_item, function (slot0)
			return slot0[2] <= (slot3_2[slot0[1]] and slot3_2[slot0[1]].count or 0)
		end) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_materal_no_enough"))

			return
		end

		if table.equal(slot0:GetBaseAttributes(), slot0:GetAttributesRange()) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_transform_attrmax"))

			return
		end

		return true
	end)() then
		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(14205, {
		ship_id = slot4_1,
		spweapon_id = slot3_1
	}, 14206, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1, slot2 = EquipmentProxy.StaticGetSpWeapon(slot4_1, slot3_1)

			slot1:SetAttributeOptions({
				slot0.attr_temp_1,
				slot0.attr_temp_2
			})

			if slot2 then
				slot2:UpdateSpWeapon(slot1)
				getProxy(BayProxy):updateShip(slot2)
			else
				getProxy(EquipmentProxy):AddSpWeapon(slot1)
			end

			_.each(slot1:GetUpgradeConfig().reset_use_item, function (slot0)
				slot5_1:removeItemById(slot0[1], slot0[2])
			end)
			slot0_1:sendNotification(GAME.REFORGE_SPWEAPON_DONE, slot1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("common", slot0.result))
		end
	end)
end

return slot0
