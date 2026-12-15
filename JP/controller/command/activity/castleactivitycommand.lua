slot0 = class("CastleActivityCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot9, slot2_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1.id
	slot4_1 = getProxy(ActivityProxy)
	slot5_1 = slot4_1:getActivityById(slot3)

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
		arg_list = {}
	}

	slot6:Send(11202, slot9, 11203, function (slot0)
		if slot0.result == 0 then
			if slot2_1.cmd == 1 then
				slot5_1.data1 = slot0.number[2]

				if slot0.number[1] <= 50 then
					slot5_1.data2 = slot5_1.data2 - 1
				end

				slot4_1:updateActivity(slot5_1)
				slot0_1:sendNotification(GAME.CASTLE_DICE_OP_DONE, slot0)
			elseif slot2_1.cmd == 2 then
				warning(#slot0.number)

				slot5_1.data1 = slot0.number[1]

				slot4_1:updateActivity(slot5_1)
				slot0_1:sendNotification(GAME.CASTLE_STORY_OP_DONE, slot0)
			elseif slot2_1.cmd == 3 then
				slot0_1:sendNotification(GAME.CASTLE_FIRST_STORY_OP_DONE)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
