slot0 = class("UseAddShipExpCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot6, slot2_1, slot3_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.id
	slot4 = {}
	slot5_1 = 0

	for slot9, slot10 in pairs(slot2_1.items) do
		if slot10 > 0 then
			table.insert(slot4, {
				id = slot9,
				num = slot10
			})

			slot5_1 = slot5_1 + tonumber(Item.getConfigData(slot9).usage_arg) * slot10
		end
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(22011, {
		ship_id = slot3_1,
		books = slot4
	}, 22012, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = getProxy(BayProxy)
			slot2 = slot1:getShipById(slot3_1)

			slot2:addExp(slot5_1)
			slot1:updateShip(slot2)

			slot3 = getProxy(BagProxy)

			for slot7, slot8 in pairs(slot2_1.items) do
				if slot8 > 0 then
					slot3:removeItemById(slot7, slot8)
				end
			end

			slot0_1:sendNotification(GAME.USE_ADD_SHIPEXP_ITEM_DONE, {
				id = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
