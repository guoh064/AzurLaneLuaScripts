slot0 = class("UseTecSpeedUpItemCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.itemid
	slot5_1 = slot2.number
	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(63210, {
		blueprintid = slot2.blueprintid,
		itemid = slot4_1,
		number = slot5_1,
		task_id = slot2.taskID
	}, 63211, function (slot0)
		if slot0.result == 0 then
			getProxy(BagProxy):removeItemById(slot4_1, slot5_1)
			slot0_1:sendNotification(GAME.USE_TEC_SPEEDUP_ITEM_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips("Error Code" .. slot0.result)
		end
	end)
end

return slot0
