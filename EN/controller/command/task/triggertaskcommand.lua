slot0 = class("TriggerTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot1:getType()
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(20007, {
		id = slot2_1
	}, 20008, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(TaskProxy)

			slot1:addTask(Task.New({
				id = slot2_1
			}))
			slot0_1:sendNotification(GAME.TRIGGER_TASK_DONE, {
				taskId = slot2_1
			})

			if slot3_1 then
				slot3_1(true)
			end
		elseif slot3_1 then
			slot3_1(false)
		end
	end)
end

return slot0
