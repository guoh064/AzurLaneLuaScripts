slot0 = class("ActivityDreamlandOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot8, slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(ActivityProxy)
	slot4_1 = slot3_1:getActivityById(slot2_1.activity_id)

	if not slot4_1 or slot4_1:isEnd() then
		return
	end

	print(slot2_1.activity_id, slot2_1.cmd, slot2_1.arg1, slot2_1.arg2)

	slot5 = pg.ConnectionMgr.GetInstance()
	slot8 = {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd or 0,
		arg1 = slot2_1.arg1 or 0,
		arg2 = slot2_1.arg2 or 0,
		arg_list = {}
	}

	slot5:Send(11202, slot8, 11203, function (slot0)
		local slot1
		if slot0.result == 0 then
			if slot2_1.cmd == DreamlandData.OP_GET_MAP_AWARD then
				table.insert(slot4_1.data1_list, slot2_1.arg1)
			elseif slot2_1.cmd == DreamlandData.OP_GET_EXPLORE_AWARD then
				table.insert(slot4_1.data2_list, slot2_1.arg1)
			elseif slot2_1.cmd == DreamlandData.OP_RECORD_EXPLORE then
				table.insert(slot4_1.data3_list, slot2_1.arg1)
			end

			slot1 = PlayerConst.addTranDrop(slot0.award_list)

			slot3_1:updateActivity(slot4_1)
			slot0_1:sendNotification(GAME.ACTIVITY_DREAMLAND_OP_DONE, {
				activity = slot4_1,
				cmd = slot2_1.cmd,
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
