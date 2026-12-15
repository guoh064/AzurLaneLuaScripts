slot0 = class("BatchSubmitWeekTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot5_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.ids
	slot4_1 = slot2.callback
	slot5_1 = slot2.dontSendMsg
	slot7_1 = getProxy(TaskProxy):GetWeekTaskProgressInfo()

	if #slot3_1 <= 0 then
		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(20108, {
		id = slot3_1
	}, 20109, function (slot0)
		local slot1, slot3, slot7, slot8
		if slot0.result == 0 then
			slot1 = {}
			slot3 = slot7_1:GetSubTask(slot3_1[1]):GetAward()
			slot7 = {
				type = slot3[1],
				id = slot3[2]
			}
			slot8 = slot0.pt
			slot7.count = slot8

			table.insert(slot1, Drop.New(slot7))
			slot7_1:RemoveSubTasks(slot3_1)
			slot7_1:AddProgress(slot0.pt)

			for slot7, slot8 in ipairs(slot0.next) do
				slot7_1:AddSubTask(WeekPtTask.New(slot8))
			end

			if not slot5_1 then
				slot0_1:sendNotification(GAME.BATCH_SUBMIT_WEEK_TASK_DONE, {
					awards = slot1,
					ids = slot3_1
				})
			end

			if slot4_1 then
				slot4_1(slot1)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
