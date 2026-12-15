slot0 = class("TaskOneStepSubmitOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot3_1
	slot3_1 = slot1:getBody().resultList

	if #slot3_1 > 0 then
		local slot4_1, slot5_1
		slot4_1 = {}
		slot5_1 = {}

		for slot9, slot10 in ipairs(slot3_1) do
			if slot10.isWeekTask then
				table.insert(slot5_1, slot10.id)
			else
				table.insert(slot4_1, slot10)
			end
		end

		slot6 = {}

		seriesAsync({
			function (slot0)
				if #slot4_1 > 0 then
					pg.m02:sendNotification(GAME.SUBMIT_TASK_ONESTEP, {
						resultList = slot3_1,
						callback = slot0
					})
				else
					slot0()
				end
			end,
			function (slot0)
				if #slot5_1 > 0 then
					slot0_1:emit(TaskMediator.ON_BATCH_SUBMIT_WEEK_TASK, slot5_1, slot0)
				else
					slot0()
				end
			end
		})
	end
end

return slot0
