slot0 = class("MetaCharacterRepairCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot9, slot14, slot5_1, slot6_1, slot7_1, slot8_1, slot10_1, slot11_1
	slot2 = slot1:getBody()
	slot3 = slot2.shipID
	slot5_1 = getProxy(BayProxy)
	slot6_1 = slot5_1:getShipById(slot3)
	slot7_1 = slot6_1:getMetaCharacter()
	slot8_1 = slot7_1:getAttrVO(slot2.attr)
	slot9 = slot8_1:getItem()
	slot10_1 = slot9:getTotalCnt()
	slot11_1 = slot9:getItemId()

	if getProxy(BagProxy):getItemCountById(slot11_1) < slot10_1 then
		return
	end

	if slot8_1:isMaxLevel() then
		return
	end

	print("63301 meta repair:", slot3, slot9.id)

	slot14 = pg.ConnectionMgr.GetInstance()

	slot14:Send(63301, {
		ship_id = slot3,
		repair_id = slot9.id
	}, 63302, function (slot0)
		if slot0.result == 0 then
			print("63302 meta repair success:")
			slot8_1:levelUp()
			slot5_1:updateShip(slot6_1)
			getProxy(MetaCharacterProxy):getMetaProgressVOByID(slot7_1.id):updateShip(slot6_1)
			slot0_1:sendNotification(GAME.CONSUME_ITEM, Drop.New({
				type = DROP_TYPE_ITEM,
				id = slot11_1,
				count = slot10_1
			}))
			slot0_1:sendNotification(GAME.REPAIR_META_CHARACTER_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
