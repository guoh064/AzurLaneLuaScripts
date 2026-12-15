slot0 = class("ActivityBeatMonsterNianCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.callback
	slot4_1 = getProxy(ActivityProxy):getActivityById(slot2.activity_id)

	if not slot4_1 or slot4_1:isEnd() then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11202, {
		activity_id = slot2.activity_id,
		cmd = slot2.cmd,
		arg1 = slot2.arg1,
		arg2 = slot2.arg2,
		arg_list = {}
	}, 11203, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.award_list)
			slot4_1.data2 = slot4_1.data2 + 1
			slot4_1.data3 = slot0.number[1]

			if slot4_1:GetDataConfig("hp") - slot4_1.data3 <= 0 then
				slot4_1.data1 = 1
			end

			getProxy(ActivityProxy):updateActivity(slot4_1)

			if slot3_1 then
				slot3_1(slot1)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
