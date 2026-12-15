slot0 = class("IslandRefreshShipOrderCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot3_1, slot5_1
	slot3_1 = slot1:getBody().id
	slot5_1 = getProxy(IslandProxy):GetIsland():GetOrderAgency():GetShipOrderSlot(slot3_1)

	if not slot5_1 then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21429, {
		slot_id = slot3_1
	}, 21430, function (slot0)
		if slot0.result == 0 then
			slot5_1:Init(slot0.slot, true)
			slot0_1:sendNotification(GAME.ISLAND_REFRESH_SHIP_ORDER_DONE, {
				id = slot3_1
			})
		end
	end)
end

return slot0
