slot0 = class("SubmitWeekTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot3_1, slot5_1, slot6_1
	slot3_1 = slot1:getBody().id
	slot5_1 = getProxy(TaskProxy):GetWeekTaskProgressInfo()
	slot6_1 = slot5_1:GetSubTask(slot3_1)

	if not slot6_1 or not slot6_1:IsFinished() then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(20106, {
		id = slot3_1
	}, 20107, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = {}
			slot2 = slot6_1:GetAward()

			table.insert(slot1, Drop.Create(slot2))
			slot5_1:AddProgress(slot2[3])
			slot5_1:RemoveSubTask(slot3_1)

			if slot0.next and slot0.next.id ~= 0 then
				slot5_1:AddSubTask(WeekPtTask.New(slot0.next))
			end

			slot0_1:sendNotification(GAME.SUBMIT_WEEK_TASK_DONE, {
				awards = slot1,
				id = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
