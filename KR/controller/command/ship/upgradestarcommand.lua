slot0 = class("UpgradeStarCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot8, slot9, slot12, slot13, slot14, slot15, slot17, slot5_1, slot6_1, slot10_1, slot11_1
	slot2 = slot1:getBody()
	slot3 = slot2.shipId
	slot4 = slot2.shipIds
	slot5_1 = getProxy(BayProxy)
	slot6_1 = slot5_1:getShipById(slot3)
	slot8 = pg.ship_data_breakout[slot6_1.configId].breakout_id

	if slot8 == 0 then
		return
	end

	slot9 = Clone(slot6_1)
	slot9.configId = slot8

	for slot13_1, slot14 in pairs(slot6_1.equipments) do
		if slot14 and slot9:isForbiddenAtPos(slot14, slot13_1) then
			slot15 = pg.MsgboxMgr.GetInstance()

			slot15:ShowMsgBox({
				content = i18n("ship_upgrade_unequip_tip", slot9:getConfig("name"), "#ffde38"),
				onYes = function ()
					slot0_1:sendNotification(GAME.UNEQUIP_FROM_SHIP, {
						shipId = slot6_1.id,
						pos = slot13_1
					})
				end
			})

			return
		end
	end

	slot10_1 = Clone(slot6_1)
	slot11_1 = {}

	for slot15, slot16 in ipairs(slot4) do
		slot17 = slot5_1:getShipById(slot16)

		if not slot17 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot16))

			return
		end

		table.insert(slot11_1, slot17)
	end

	slot12 = getProxy(CollectionProxy)
	slot13 = slot12:getShipGroup(slot10_1.groupId)
	slot14 = pg.ConnectionMgr.GetInstance()

	slot14:Send(12027, {
		ship_id = slot3,
		material_id_list = slot4
	}, 12028, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot7
		if slot0.result == 0 then
			slot1 = getProxy(EquipmentProxy)

			for slot5, slot6 in ipairs(slot11_1) do
				for slot10, slot11 in ipairs(slot6.equipments) do
					if slot11 then
						slot1:addEquipment(slot11)
					end

					if slot6:getEquipSkin(slot10) ~= 0 then
						slot1:addEquipmentSkin(slot6:getEquipSkin(slot10), 1)
						slot6:updateEquipmentSkin(slot10, 0)
						pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_unload"))
					end
				end

				slot7 = slot6:GetSpWeapon()

				if slot7 then
					slot6:UpdateSpWeapon(nil)
					slot1:AddSpWeapon(slot7)
				end

				slot5_1:removeShip(slot6)
			end

			slot2 = pg.ship_data_breakout[slot6_1.configId]

			if slot2.breakout_id ~= 0 then
				slot6_1.configId = slot2.breakout_id
				slot3 = pg.ship_data_template[slot6_1.configId]

				for slot7, slot8 in ipairs(slot3.buff_list) do
					if not slot6_1.skills[slot8] then
						slot6_1.skills[slot8] = {
							exp = 0,
							level = 1,
							id = slot8
						}
					end
				end

				slot6_1:updateMaxLevel(slot3.max_level)

				for slot8, slot9 in ipairs(pg.ship_data_template[slot10_1.configId].buff_list) do
					if not table.contains(slot3.buff_list, slot9) then
						slot6_1.skills[slot9] = nil
					end
				end

				slot5_1:updateShip(slot6_1)
			end

			slot3 = getProxy(BagProxy)

			for slot7, slot8 in ipairs(slot2.use_item) do
				slot3:removeItemById(slot8[1], slot8[2])
			end

			slot4 = getProxy(PlayerProxy)
			slot5 = slot4:getData()

			slot5:consume({
				gold = slot2.use_gold
			})
			slot4:updatePlayer(slot5)
			slot0_1:sendNotification(GAME.UPGRADE_STAR_DONE, {
				newShip = slot6_1,
				oldShip = slot10_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_upgradeStar_error", slot0.result))
		end
	end)
end

return slot0
