slot0 = class("SenrankaguraTrainCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot9, slot2_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1.id
	slot5_1 = getProxy(ActivityProxy):getActivityById(slot3)

	if not slot5_1 or slot5_1:isEnd() then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()
	slot9 = {
		activity_id = slot3,
		cmd = slot2_1.cmd,
		arg1 = slot2_1.arg1 or 0,
		arg2 = slot2_1.arg2 or 0,
		arg3 = slot2_1.arg3 or 0,
		arg_list = slot2_1.arg_list or {}
	}

	slot6:Send(11202, slot9, 11203, function (slot0)
		if slot0.result == 0 then
			if slot2_1.cmd == 1 then
				for slot4, slot5 in pairs(slot2_1.arg_list) do
					table.insert(slot5_1.data2_list, slot5)
				end
			elseif slot2_1.cmd == 2 then
				slot5_1.data1_list[slot2_1.arg1] = slot5_1.data1_list[slot2_1.arg1] + 1
				slot5_1.data1 = slot5_1.data1 - slot2_1.cost

				for slot4, slot5 in pairs(slot2_1.arg_list) do
					table.insert(slot5_1.data2_list, slot5)
				end
			end

			getProxy(ActivityProxy):updateActivity(slot5_1)
			slot0_1:sendNotification(GAME.SENRANKAGURA_TRAIN_ACT_OP_DONE, PlayerConst.addTranDrop(slot0.award_list))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
