slot0 = class("CompositeEquipmentCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot12, slot13, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1, slot9_1, slot10_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.count
	slot4_1 = slot2.id
	slot5_1 = getProxy(BagProxy)
	slot6 = slot5_1:getData()
	slot7_1 = getProxy(PlayerProxy)
	slot8_1 = slot7_1:getData()
	slot9_1 = pg.compose_data_template[slot4_1]
	slot10_1 = getProxy(EquipmentProxy)

	if slot8_1:getMaxEquipmentBag() < slot10_1:getCapacity() + slot3_1 then
		NoPosMsgBox(i18n("switch_to_shop_tip_noPos"), openDestroyEquip, gotoChargeScene)

		return
	end

	if slot8_1.gold < slot9_1.gold_num * slot3_1 then
		slot13 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

		GoShoppingMsgBox(slot13, ChargeScene.TYPE_ITEM, {
			{
				59001,
				slot9_1.gold_num * slot3_1 - slot8_1.gold,
				slot9_1.gold_num * slot3_1
			}
		})

		return
	end

	if not slot6[slot9_1.material_id] then
		pg.TipsMgr.GetInstance():ShowTips(i18n("word_materal_no_enough"))

		return
	end

	if slot6[slot9_1.material_id].count < slot9_1.material_num * slot3_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("word_materal_no_enough"))

		return
	end

	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(14006, {
		id = slot4_1,
		num = slot3_1
	}, 14007, function (slot0)
		if slot0.result == 0 then
			slot10_1:addEquipmentById(slot9_1.equip_id, slot3_1)
			slot8_1:consume({
				gold = slot9_1.gold_num * slot3_1
			})
			slot7_1:updatePlayer(slot8_1)
			slot5_1:removeItemById(slot9_1.material_id, slot9_1.material_num * slot3_1)
			slot0_1:sendNotification(GAME.COMPOSITE_EQUIPMENT_DONE, {
				equipment = Equipment.New({
					id = slot9_1.equip_id
				}),
				count = slot3_1,
				composeId = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("equipment_compositeEquipment", slot0.result))
		end
	end)
end

return slot0
