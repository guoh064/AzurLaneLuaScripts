slot0 = class("ActivityRandomDailyTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(ActivityProxy):getActivityById(slot2_1.activity_id)

	if not slot3_1 or slot3_1:isEnd() then
		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(11202, {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd,
		arg1 = slot2_1.arg1,
		arg2 = slot2_1.arg2,
		arg_list = {},
		kvargs1 = slot2_1.kvargs1
	}, 11203, function (slot0)
		if slot0.result == 0 then
			if slot2_1.cmd == ActivityConst.RANDOM_DAILY_TASK_OP_RANDOM then
				slot3_1.data1 = pg.TimeMgr.GetInstance():GetServerTime()

				getProxy(ActivityProxy):updateActivity(slot3_1)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
