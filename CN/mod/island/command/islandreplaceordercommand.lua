slot0 = class("IslandReplaceOrderCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot3_1, slot5_1
	slot3_1 = slot1:getBody().slotId
	slot5_1 = getProxy(IslandProxy):GetIsland():GetOrderAgency():GetSlot(slot3_1)

	if not slot5_1:CanReplace() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_order_cant_replace"))

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21403, {
		slot_id = slot3_1
	}, 21404, function (slot0)
		if slot0.result == 0 then
			slot5_1:Flush(slot0.slot)
			slot0_1:sendNotification(GAME.ISLAND_REPLACE_ORDER_DONE, {
				slotId = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
