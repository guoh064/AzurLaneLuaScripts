slot0 = class("CommanderManualCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()

	if slot2_1.operation == CommanderManualProxy.GET_TASK then
		slot3 = pg.ConnectionMgr.GetInstance()

		slot3:Send(22302, {
			id = slot2_1.pageId,
			index = slot2_1.index
		}, 22303, function (slot0)
			if slot0.result == 0 then
				getProxy(CommanderManualProxy):GetPageById(slot2_1.pageId):RemoveDoingGetTaskIndex(slot2_1.index)

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == CommanderManualProxy.GET_PT_AWARD then
		slot3 = pg.ConnectionMgr.GetInstance()

		slot3:Send(22304, {
			id = slot2_1.pageId
		}, 22305, function (slot0)
			local slot1
			if slot0.result == 0 then
				getProxy(CommanderManualProxy):AddPageAward(slot2_1.pageId)

				slot1 = PlayerConst.addTranDrop(slot0.drop_list)

				slot0_1:sendNotification(GAME.COMMANDER_MANUAL_OP_DONE, {
					operation = slot2_1.operation,
					awards = slot1,
					pageId = slot2_1.pageId
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	end
end

return slot0
