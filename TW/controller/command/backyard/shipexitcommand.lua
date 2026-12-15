slot0 = class("ShipExitCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(DormProxy)
	slot4_1 = slot2.shipId
	slot5_1 = getProxy(BayProxy)
	slot6_1 = slot5_1:getShipById(slot4_1)
	slot7_1 = slot2.callback
	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(19004, {
		ship_id = slot4_1
	}, 19005, function (slot0)
		local slot1, slot2
		slot1 = 0

		if slot0.result == 0 then
			slot2 = slot3_1:getRawData()

			slot2:DeleteShip(slot4_1)
			slot3_1:updateDrom(slot2, BackYardConst.DORM_UPDATE_TYPE_SHIP)
			slot0_1:sendNotification(DormProxy.SHIP_EXIT, slot6_1)
			slot6_1:addExp(slot0.exp)
			slot5_1:updateShip(slot6_1)
			slot0_1:sendNotification(GAME.EXIT_SHIP_DONE, slot6_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("backyard_shipExit", slot0.result))
		end

		if slot7_1 ~= nil then
			slot7_1(slot1)
		end
	end)
end

return slot0
