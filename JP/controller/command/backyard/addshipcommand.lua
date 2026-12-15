slot0 = class("AddShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot10, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.type
	slot5_1 = slot2.callBack
	slot6_1 = getProxy(DormProxy)
	slot7 = getProxy(BayProxy)
	slot8_1 = slot7:getShipById(slot3_1)
	slot9_1 = slot6_1:getRawData()
	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(19002, {
		ship_id = slot3_1,
		type = slot4_1
	}, 19003, function (slot0)
		if slot0.result == 0 then
			slot9_1:AddShip(slot8_1.id, slot4_1)
			slot6_1:updateDrom(slot9_1, BackYardConst.DORM_UPDATE_TYPE_SHIP)
			slot0_1:sendNotification(GAME.ADD_SHIP_DONE, {
				id = slot3_1,
				type = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("backyard_addShip", slot0.result))
		end

		if slot5_1 then
			slot5_1()
		end
	end)
end

return slot0
