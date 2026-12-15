slot0 = class("CommanderQuicklyFinishBoxesCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.itemCnt
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(25037, {
		item_cnt = slot3_1,
		finish_cnt = slot2.finishCnt,
		affect_cnt = slot2.affectCnt
	}, 25038, function (slot0)
		if slot0.result == 0 then
			getProxy(BagProxy):removeItemById(Item.COMMANDER_QUICKLY_TOOL_ID, slot3_1)
			slot0_1:sendNotification(GAME.COMMANDER_QUICKLY_FINISH_BOXES_DONE)
			slot0_1:sendNotification(GAME.REFRESH_COMMANDER_BOXES)
		else
			slot0_1:sendNotification(GAME.COMMANDER_QUICKLY_FINISH_BOXES_ERROR)
		end
	end)
end

return slot0
