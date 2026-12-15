slot0 = class("SubmitWeekTaskProgressCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = getProxy(TaskProxy):GetWeekTaskProgressInfo()

	if not slot4_1:CanUpgrade() then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(20110, {
		id = 0
	}, 20111, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.award_list)

			slot4_1:Upgrade()
			slot0_1:sendNotification(GAME.SUBMIT_WEEK_TASK_PROGRESS_DONE, {
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
