slot0 = class("BlackWhiteGridOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot9, slot3_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4 = slot2.activityId
	slot5 = slot2.cmd
	slot6_1 = slot2.score

	if slot6_1 < 0 then
		return
	end

	slot7_1 = getProxy(ActivityProxy)
	slot8_1 = slot7_1:getActivityById(slot4)

	if not slot8_1 or slot8_1:isEnd() then
		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(11202, {
		cmd = 1,
		activity_id = slot4,
		arg1 = slot3_1,
		arg2 = slot6_1,
		arg_list = {}
	}, 11203, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.award_list)

			if not table.contains(slot8_1.data1_list, slot3_1) then
				table.insert(slot8_1.data1_list, slot3_1)
			end

			slot2 = table.indexof(slot8_1.data1_list, slot3_1)

			assert(slot2)

			slot8_1.data2_list[slot2] = slot6_1

			slot7_1:updateActivity(slot8_1)
			slot0_1:sendNotification(GAME.BLACK_WHITE_GRID_OP_DONE, {
				awards = slot1
			})
		else
			originalPrint(slot0.result)
		end
	end)
end

return slot0
