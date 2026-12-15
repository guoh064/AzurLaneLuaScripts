slot0 = class("ActivityCrusingOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot9, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.callback
	slot4_1 = getProxy(ActivityProxy)
	slot5_1 = slot4_1:getActivityById(slot2_1.activity_id)

	if not slot5_1 or slot5_1:isEnd() then
		if slot3_1 then
			slot3_1()
		end

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()
	slot9 = {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd or 0,
		arg1 = slot2_1.arg1 or 0,
		arg2 = slot2_1.arg2 or 0,
		arg_list = {}
	}

	slot6:Send(11202, slot9, 11203, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = {}

			if slot2_1.cmd == 1 then
				slot1 = PlayerConst.addTranDrop(slot0.award_list)

				slot5_1:SyncAwardRecords()
			elseif slot2_1.cmd == 2 then
				slot1 = PlayerConst.addTranDrop(slot0.award_list)

				slot5_1:AddAwardRecord(slot2_1.arg1)
			elseif slot2_1.cmd == 3 then
				slot1 = PlayerConst.addTranDrop(slot0.award_list)

				slot5_1:AddPayAwardRecord(slot2_1.arg1)
			elseif slot2_1.cmd == 4 then
				slot1 = PlayerConst.addTranDrop(slot0.award_list)

				slot5_1:SyncAwardRecords()
			end

			slot4_1:updateActivity(slot5_1)
			slot0_1:sendNotification(GAME.CRUSING_CMD_DONE, {
				awards = slot1,
				callback = slot3_1
			})
		else
			if slot3_1 then
				slot3_1()
			end

			originalPrint(errorTip("", slot0.result))
		end
	end)
end

return slot0
