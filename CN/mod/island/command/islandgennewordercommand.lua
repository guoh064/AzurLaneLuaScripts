slot0 = class("IslandGenNewOrderCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot6, slot3_1, slot5_1
	slot3_1 = slot1:getBody().slotId
	slot4 = getProxy(IslandProxy)
	slot4 = slot4:GetIsland()
	slot4 = slot4:GetOrderAgency()
	slot5_1 = slot4:GetSlot(slot3_1)
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21024, {
		slotid = slot3_1
	}, 21025, function (slot0)
		if slot0.ret == 0 then
			slot5_1:UpdateOrder(slot0.slot)
			slot0_1:sendNotification(GAME.ISLAND_GEN_NEW_ORDER_DONE, {
				slotId = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.ret)
		end
	end)
end

return slot0
