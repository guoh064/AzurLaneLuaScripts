slot0 = class("WorldShipRepairCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipIds
	slot4_1 = slot2.totalCost
	slot5_1 = nowWorld()
	slot6_1 = slot5_1:GetInventoryProxy()

	if slot6_1:GetItemCount(WorldItem.MoneyId) < slot4_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(33407, {
		ship_list = slot3_1
	}, 33408, function (slot0)
		if slot0.result == 0 then
			_.each(slot3_1, function (slot0)
				local slot1
				slot1 = slot5_1:GetShip(slot0)

				assert(slot1, "ship not exist: " .. slot0)
				slot1:Repair()
			end)
			slot6_1:RemoveItem(WorldItem.MoneyId, slot4_1)
			slot0_1:sendNotification(GAME.WORLD_SHIP_REPAIR_DONE, {
				shipIds = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("world_ship_repair_err_", slot0.result))
		end
	end)
end

return slot0
