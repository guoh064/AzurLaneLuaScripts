slot0 = class("SetIslandTraceTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.traceId
	slot3_1 = slot3_1 or 0
	slot4_1 = slot2.type

	if slot4_1 == IslandTaskTrackCard.TYPES.MAIN then
		getProxy(IslandProxy):GetIsland():GetTaskAgency():SetMainTraceId(slot3_1)
		slot0_1:sendNotification(GAME.ISLAND_SET_TRACE_TASK_DONE, {
			traceId = slot3_1,
			type = slot4_1
		})

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21034, {
		task_id = slot3_1
	}, 21035, function (slot0)
		if slot0.result == 0 then
			getProxy(IslandProxy):GetIsland():GetTaskAgency():SetTraceId(slot3_1)
			slot0_1:sendNotification(GAME.ISLAND_SET_TRACE_TASK_DONE, {
				traceId = slot3_1,
				type = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
