slot0 = class("MergeTaskOneStepAwardCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3
	slot3 = slot1:getBody().resultList

	if #slot3 > 0 then
		local slot4_1, slot5_1, slot6_1, slot7_1
		slot4_1 = {}
		slot5_1 = {}

		for slot9, slot10 in ipairs(slot3) do
			if slot10.isWeekTask then
				table.insert(slot5_1, slot10.id)
			else
				table.insert(slot4_1, slot10)
			end
		end

		slot6_1 = {}

		slot7_1 = function(slot0)
			for slot4, slot5 in ipairs(slot0) do
				table.insert(slot6_1, slot5)
			end
		end

		seriesAsync({
			function (slot0_2)
				if #slot4_1 <= 0 then
					slot0_2()

					return
				end

				slot0_1:sendNotification(GAME.SUBMIT_TASK_ONESTEP, {
					dontSendMsg = true,
					resultList = slot4_1,
					callback = function (slot0)
						slot7_1(slot0)
						slot0_2()
					end
				})
			end,
			function (slot0_2)
				if #slot5_1 <= 0 then
					slot0_2()

					return
				end

				slot0_1:sendNotification(GAME.BATCH_SUBMIT_WEEK_TASK, {
					dontSendMsg = true,
					ids = slot5_1,
					callback = function (slot0)
						slot7_1(slot0)
						slot0_2()
					end
				})
			end
		}, function ()
			local slot0
			slot0 = _.map(slot4_1, function (slot0)
				return slot0.id
			end)

			slot0_1:sendNotification(GAME.MERGE_TASK_ONE_STEP_AWARD_DONE, {
				awards = slot6_1,
				taskIds = slot0
			})
		end)
	end
end

return slot0
