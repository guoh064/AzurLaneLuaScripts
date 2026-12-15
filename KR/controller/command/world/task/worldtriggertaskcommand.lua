slot0 = class("WorldTriggerTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot8, slot9, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.taskId
	slot4_1 = slot2.portId
	slot5_1 = nowWorld()
	slot6_1 = slot5_1:GetTaskProxy()
	slot7, slot8 = WorldTask.canTrigger(slot3_1)

	if not slot7 then
		pg.TipsMgr.GetInstance():ShowTips(slot8)

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(33205, {
		taskId = slot3_1
	}, 33206, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			if slot4_1 then
				slot1 = slot5_1:GetActiveMap():GetPort()
				slot2 = underscore.to_array(slot1.taskIds)

				table.removebyvalue(slot2, slot3_1)
				slot1:UpdateTaskIds(slot2)
			end

			slot1 = WorldTask.New(slot0.task)
			slot1.new = 1

			slot6_1:addTask(slot1)

			if #slot1.config.task_op > 0 then
				pg.NewStoryMgr.GetInstance():Play(slot1.config.task_op, nil, true)
			end

			slot0_1:sendNotification(GAME.WORLD_TRIGGER_TASK_DONE, {
				task = slot1
			})
		elseif slot0.result == 6 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_task_refuse1"))
		else
			pg.TipsMgr.GetInstance():ShowTips("trigger task fail:" .. slot0.result)
		end
	end)
end

return slot0
