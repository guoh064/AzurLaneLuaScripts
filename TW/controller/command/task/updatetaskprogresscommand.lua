slot0 = class("UpdateTaskProgressCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot9, slot10, slot11, slot12, slot13, slot14, slot17, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3 = slot2.taskId
	slot4 = pg.task_data_template[slot3]
	slot5_1, slot6_1 = nil
	slot7_1 = getProxy(TaskProxy)
	slot8_1 = slot7_1:getTaskById(slot3)

	if not slot8_1 then
		return
	end

	slot9 = slot8_1:getConfig("sub_type")
	slot10 = false

	if slot9 == 2001 then
		slot5_1 = Task.TASK_PROGRESS_UPDATE
		slot11 = slot4.target_id
		slot12 = slot4.target_num

		for slot18, slot19 in pairs(getProxy(FleetProxy):getData()) do
			if (table.contains(slot11, slot19.id) or #slot11 == 0) and slot19:getShipCount() == slot12 then
				slot10 = true

				break
			end
		end

		slot6_1 = slot12
	elseif slot9 == 2002 then
		slot5_1 = Task.TASK_PROGRESS_UPDATE
		slot11 = slot4.target_id
		slot12 = slot11[1]
		slot13 = slot11[2]
		slot14 = slot4.target_num
		slot17 = 0

		for slot21, slot22 in pairs(getProxy(FleetProxy):getData()) do
			if slot22:getShipCount() == slot13 and slot12 <= slot22:avgLevel() then
				slot17 = slot17 + 1
			end
		end

		if not slot8_1:isFinish() and slot8_1.progress < slot17 then
			slot10 = true
			slot6_1 = slot17
		end
	elseif slot9 == 2003 then
		slot5_1 = Task.TASK_PROGRESS_UPDATE
		slot10 = true
		slot6_1 = 1
	elseif slot9 == 2010 or slot9 == 2011 then
		slot5_1 = Task.TASK_PROGRESS_APPEND
		slot10 = true
		slot6_1 = 1
	elseif slot9 == 2012 then
		slot5_1 = Task.TASK_PROGRESS_UPDATE
		slot6_1 = slot2.progress
		slot10 = true
	elseif slot9 == TASK_SUB_TYPE_CLIENT_TRIGGER then
		slot5_1 = Task.TASK_PROGRESS_UPDATE
		slot6_1 = slot2.progress or 1
		slot10 = true
	end

	if not slot10 then
		return
	end

	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(20009, {
		progressinfo = {
			{
				id = slot3,
				mode = slot5_1,
				progress = slot6_1
			}
		}
	}, 20010, function (slot0)
		if slot0.result == 0 then
			if slot5_1 == Task.TASK_PROGRESS_UPDATE then
				slot8_1:updateProgress(slot6_1)
			elseif slot5_1 == Task.TASK_PROGRESS_APPEND then
				slot8_1:updateProgress(slot8_1.progress + slot6_1)
			end

			slot7_1:updateTask(slot8_1)
			slot0_1:sendNotification(GAME.SHARE_TASK_FINISHED)
		end
	end)
end

return slot0
