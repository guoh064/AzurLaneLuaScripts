slot0 = class("UpdateLowPriorityTaskProgressCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot18, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3 = slot2.taskId
	slot4 = pg.task_data_template[slot3]
	slot5_1, slot6_1 = nil
	slot7_1 = getProxy(TaskProxy)
	slot8_1 = slot7_1:getTaskById(slot3)

	if not slot8_1 then
		return
	end

	slot9 = slot8_1:getActId()
	slot10 = slot8_1:getConfig("sub_type")
	slot11 = false

	if slot10 == 2001 then
		slot5_1 = Task.TASK_PROGRESS_UPDATE
		slot12 = slot4.target_id
		slot13 = slot4.target_num

		for slot19, slot20 in pairs(getProxy(FleetProxy):getData()) do
			if (table.contains(slot12, slot20.id) or #slot12 == 0) and slot20:getShipCount() == slot13 then
				slot11 = true

				break
			end
		end

		slot6_1 = slot13
	elseif slot10 == 2002 then
		slot5_1 = Task.TASK_PROGRESS_UPDATE
		slot12 = slot4.target_id
		slot13 = slot12[1]
		slot14 = slot12[2]
		slot15 = slot4.target_num
		slot18 = 0

		for slot22, slot23 in pairs(getProxy(FleetProxy):getData()) do
			if slot23:getShipCount() == slot14 and slot13 <= slot23:avgLevel() then
				slot18 = slot18 + 1
			end
		end

		if not slot8_1:isFinish() and slot8_1.progress < slot18 then
			slot11 = true
			slot6_1 = slot18
		end
	elseif slot10 == 2003 then
		slot5_1 = Task.TASK_PROGRESS_UPDATE
		slot11 = true
		slot6_1 = 1
	elseif slot10 == 2010 or slot10 == 2011 then
		slot5_1 = Task.TASK_PROGRESS_APPEND
		slot11 = true
		slot6_1 = 1
	elseif slot10 == 2012 then
		slot5_1 = Task.TASK_PROGRESS_UPDATE
		slot6_1 = slot2.progress
		slot11 = true
	elseif slot10 == 2025 then
		slot5_1 = Task.TASK_PROGRESS_UPDATE
		slot6_1 = 1
		slot11 = true
	end

	if not slot11 then
		return
	end

	slot13 = pg.ConnectionMgr.GetInstance()

	slot13:Send(20209, {
		progressinfo = {
			{
				task_id = slot3,
				mode = slot5_1,
				progress = slot6_1,
				act_id = slot9
			}
		}
	}, 20210, function (slot0)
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
