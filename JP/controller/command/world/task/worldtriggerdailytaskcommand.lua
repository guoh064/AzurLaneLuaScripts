slot0 = class("WorldTriggerDailyTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot4_1
	slot4_1 = nowWorld()
	slot4_1 = slot4_1:GetTaskProxy()
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(33415, {
		task_list = slot1:getBody().taskIds
	}, 33416, function (slot0)
		local slot1, slot7
		if slot0.result == 0 then
			slot1 = slot4_1:getDailyTaskIds()

			for slot5, slot6 in ipairs(slot0.task_list) do
				slot7 = WorldTask.New(slot6)
				slot7.new = 1

				table.removebyvalue(slot1, slot7.id)
				slot4_1:addTask(slot7)

				if #slot7.config.task_op > 0 then
					pg.NewStoryMgr.GetInstance():Play(slot7.config.task_op, nil, true)
				end

				slot0_1:sendNotification(GAME.WORLD_TRIGGER_TASK_DONE, {
					task = slot7
				})
			end

			slot4_1:UpdateDailyTaskIds(slot1)
			slot0_1:sendNotification(GAME.WORLD_TRIGGER_DAILY_TASK_DONE)
		elseif slot0.result == 6 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_task_refuse1"))
		elseif slot0.result == 20 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_sametask_tip"))
		else
			pg.TipsMgr.GetInstance():ShowTips("trigger task fail:" .. slot0.result)
		end
	end)
end

return slot0
