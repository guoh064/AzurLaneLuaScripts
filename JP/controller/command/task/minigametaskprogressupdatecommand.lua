slot0 = class("MiniGameTaskProgressUpdateCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot4, slot9, slot11, slot3_1, slot5_1, slot6_1, slot7_1, slot8_1, slot10_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.actId
	slot4 = slot2.taskId
	slot5_1 = getProxy(ActivityTaskProxy)
	slot6_1 = getProxy(TaskProxy)

	if slot3_1 then
		slot7_1 = slot5_1:getTaskVo(slot3_1, slot4)

		if not slot7_1 then
			slot7_1 = slot6_1:getTaskById(slot4)
		end
	end

	if not slot7_1 then
		return
	end

	slot8_1 = slot7_1:getConfig("sub_type")
	slot9 = tonumber(slot7_1:getConfig("target_id"))
	slot10_1 = slot2.progressAdd
	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(20016, {
		event_type = slot8_1,
		event_target = slot9,
		event_count = slot10_1
	}, 20017, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot7_1.progress + slot10_1

			if slot3_1 then
				slot5_1:updateProgressBySubType(slot3_1, slot8_1, slot1)
			else
				slot7_1:updateProgress(slot1)
				slot6_1:updateTask(slot7_1)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
