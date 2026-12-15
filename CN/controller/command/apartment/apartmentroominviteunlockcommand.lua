slot0 = class("ApartmentRoomInviteUnlockCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot8, slot9, slot10, slot11, slot14, slot3_1, slot4_1, slot5_1, slot13_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.roomId
	slot4_1 = slot2.groupId
	slot5_1 = getProxy(ApartmentProxy)
	slot6 = slot5_1:getRoom(slot3_1)

	assert(underscore.any(slot6:getConfig("character_pay"), function (slot0)
		return slot0 == slot4_1
	end))

	slot8 = CommonCommodity.New({
		id = Apartment.getGroupConfig(slot4_1, slot6:getConfig("invite_cost"))
	}, Goods.TYPE_SHOPSTREET)
	slot9, slot10, slot11 = slot8:GetPrice()
	slot13_1 = {
		Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot8:GetResType(),
			count = slot9
		})
	}

	if #slot13_1 > 0 and underscore.any(slot13_1, function (slot0)
		return slot0:getOwnedCount() < slot0.count
	end) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("temple_consume_not_enough"))

		return
	end

	if not slot6 or slot6.unlockCharacter[slot4_1] then
		pg.TipsMgr.GetInstance():ShowTips("unlock error:%d, %d", slot6 and slot3_1 or 0, slot6 and slot6.unlockCharacter[slot4_1] or 0)

		return
	end

	slot14 = pg.ConnectionMgr.GetInstance()

	slot14:Send(28019, {
		room_id = slot3_1,
		ship_group = slot4_1
	}, 28020, function (slot0)
		if slot0.result == 0 then
			for slot4, slot5 in ipairs(slot13_1) do
				reducePlayerOwn(slot5)
			end

			slot5_1:ModifyRoom(slot3_1, function (slot0)
				slot0.unlockCharacter[slot4_1] = true
			end)
			slot0_1:sendNotification(GAME.APARTMENT_ROOM_INVITE_UNLOCK_DONE, {
				roomId = slot3_1,
				groupId = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
