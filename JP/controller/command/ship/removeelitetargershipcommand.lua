slot0 = class("RemoveEliteTargerShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4_1 = slot2.callback
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(13111, {
		ship_id = slot3_1
	}, 13112, function (slot0)
		getProxy(ChapterProxy):setEliteCache(slot0.fleet_list)
		slot0_1:sendNotification(GAME.REMOVE_ELITE_TARGET_SHIP_DONE, {
			shipId = slot3_1
		})
		existCall(slot4_1)
	end)
end

return slot0
