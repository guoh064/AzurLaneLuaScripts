slot0 = class("ApartmentReplaceFurnitureCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot3_1, slot4_1
	slot2 = slot1.body
	slot3_1 = slot2.roomId
	slot4_1 = slot2.furnitures
	slot5 = _.map(slot4_1, function (slot0)
		return {
			slot_id = slot0.slotId,
			furniture_id = slot0.furnitureId
		}
	end)
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(28007, {
		room_id = slot3_1,
		furnitures = slot5
	}, 28008, function (slot0)
		if slot0.result ~= 0 then
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
			slot0_1:sendNotification(GAME.APARTMENT_REPLACE_FURNITURE_ERROR)

			return
		end

		getProxy(ApartmentProxy):ModifyRoom(slot3_1, function (slot0)
			slot0:ReplaceFurnitures(slot4_1)
		end)
		pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_furniture_save_success"))
		slot0_1:sendNotification(GAME.APARTMENT_REPLACE_FURNITURE_DONE)
	end)
end

return slot0
