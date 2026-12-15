slot0 = class("ApartmentCollectionItemCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot11, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot10_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.roomId
	slot4_1 = slot2.groupId
	slot5_1 = slot2.itemId
	slot6_1 = pg.dorm3d_collection_template[slot5_1]
	slot7 = slot6_1.award

	if slot4_1 == 0 and slot7 ~= 0 then
		pg.TipsMgr.GetInstance():ShowTips("error collection favor trigger link:" .. slot5_1)

		return
	end

	slot8_1 = getProxy(ApartmentProxy)

	if slot8_1:getRoom(slot3_1).collectItemDic[slot5_1] then
		slot0_1:sendNotification(GAME.APARTMENT_COLLECTION_ITEM_DONE, {
			itemId = slot5_1
		})

		return
	end

	slot10_1 = slot8_1:getApartment(slot4_1)
	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(28011, {
		room_id = slot3_1,
		collection_id = slot5_1,
		ship_group = slot4_1
	}, 28012, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = slot8_1

			slot1:ModifyRoom(slot3_1, function (slot0)
				slot0.collectItemDic[slot5_1] = true
			end)

			slot1 = slot6_1.award

			if slot1 > 0 then
				slot2, slot3 = slot8_1:triggerFavor(slot4_1, slot1)

				slot0_1:sendNotification(GAME.APARTMENT_TRIGGER_FAVOR_DONE, {
					triggerId = slot1,
					cost = slot3,
					delta = slot2,
					apartment = slot10_1
				})
			end

			PlayerPrefs.SetInt("apartment_collection_item", slot5_1)
			slot0_1:sendNotification(GAME.APARTMENT_COLLECTION_ITEM_DONE, {
				isNew = true,
				itemId = slot5_1
			})
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataCollectionItem(slot5_1, 2))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
