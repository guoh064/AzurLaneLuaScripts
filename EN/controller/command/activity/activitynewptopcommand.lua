slot0 = class("ActivityNewPtOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot9, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.callback
	slot4_1 = getProxy(ActivityProxy)
	slot5_1 = slot4_1:getActivityById(slot2_1.activity_id)

	if not slot5_1 or slot5_1:isEnd() then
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
		local slot1, slot2, slot3, slot4
		if slot0.result == 0 then
			slot1 = {}

			if slot2_1.cmd == 1 then
				slot1 = PlayerConst.addTranDrop(slot0.award_list)
				slot5_1 = slot4_1:getActivityById(slot2_1.activity_id)

				table.insert(slot5_1.data1_list, slot2_1.arg1)

				if slot5_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_PIZZA_PT and slot2_1.arg2 and slot2_1.arg2 > 0 then
					table.insert(slot5_1.data2_list, slot2_1.arg2)
				end
			elseif slot2_1.cmd == 2 then
				slot5_1.data3 = slot0.number[1]
			elseif slot2_1.cmd == 3 then
				slot1 = PlayerConst.addTranDrop(slot0.award_list)
				slot5_1 = slot4_1:getActivityById(slot2_1.activity_id)

				if slot2_1.arg1 and slot2_1.arg1 > 0 then
					table.insert(slot5_1.data2_list, slot2_1.arg1)
				end

				slot2 = slot2_1.oldBuffId or 0

				for slot6, slot7 in ipairs(slot5_1.data3_list) do
					if slot7 == slot2 then
						slot5_1.data3_list[slot6] = slot2_1.arg2
					end
				end
			elseif slot2_1.cmd == 4 then
				slot1 = PlayerConst.addTranDrop(slot0.award_list)
				slot5_1 = slot4_1:getActivityById(slot2_1.activity_id)

				for slot6, slot7 in ipairs(slot5_1:getDataConfig("target")) do
					if slot7 <= slot2_1.arg1 then
						if not table.contains(slot5_1.data1_list, slot7) then
							table.insert(slot5_1.data1_list, slot7)
						end
					else
						break
					end
				end
			elseif slot2_1.cmd == 5 then
				slot2 = slot0.number[1]
				slot5_1.data1 = slot5_1.data1 + slot2
				slot3 = getProxy(PlayerProxy)
				slot4 = slot3:getRawData()

				slot4:consume({
					[id2res(slot2_1.arg1)] = slot2
				})
				slot3:updatePlayer(slot4)
			end

			slot4_1:updateActivity(slot5_1)
			slot0_1:sendNotification(GAME.ACT_NEW_PT_DONE, {
				awards = slot1,
				callback = slot3_1
			})
		else
			originalPrint(errorTip("", slot0.result))
		end
	end)
end

return slot0
