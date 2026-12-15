slot0 = class("MonopolyOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot7, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.autoFlag
	slot4_1 = slot2_1.awardCollector
	slot5_1 = getProxy(ActivityProxy)
	slot6 = slot5_1:getActivityById(slot2_1.activity_id)

	if not slot6 or slot6:isEnd() then
		return
	end

	if slot2_1.cmd == ActivityConst.MONOPOLY_OP_DIALOGUE and slot0_1:IsReadDialogue(slot6, slot2_1.arg1) then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(11202, {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd,
		arg1 = slot2_1.arg1,
		arg2 = slot2_1.arg2,
		arg_list = {}
	}, 11203, function (slot0)
		local slot1, slot2, slot3, slot5, slot6, slot8, slot9, slot11, slot12
		if slot0.result == 0 then
			slot1 = slot5_1:getActivityById(slot2_1.activity_id)
			slot2 = PlayerConst.addTranDrop(slot0.award_list)

			if slot4_1 then
				slot4_1:Add(slot2)
			end

			slot3 = slot2_1.cmd

			if slot3 == ActivityConst.MONOPOLY_OP_AWARD then
				slot1.data2_list[2] = slot1.data2_list[2] + 1

				slot5_1:updateActivity(slot1)
				slot0_1:sendNotification(GAME.MONOPOLY_AWARD_DONE, {
					awards = slot2,
					autoFlag = slot3_1
				})
			else
				local slot4_2, slot7_2, slot10_2
				if slot3 == ActivityConst.MONOPOLY_OP_LAST then
					slot1.data2_list[3] = 1

					if #slot2 > 0 then
						slot0_1:sendNotification(GAME.MONOPOLY_AWARD_DONE, {
							awards = slot2,
							autoFlag = slot3_1,
							callback = function ()
							end
						})
					end

					if slot2_1.callback then
						slot2_1.callback()
					end
				end

				slot4_2 = {}
				slot5 = ""

				for slot9, slot10_2 in ipairs(slot0.number) do
					if slot9 > 2 then
						table.insert(slot4_2, slot10_2)

						slot5 = slot5 .. "-" .. slot10_2
					end
				end

				slot6 = slot0.number[1]
				slot7_2 = slot0.number[2]
				slot8 = #slot4_2 > 0 and slot4_2[#slot4_2]
				slot8 = slot8 or slot1.data2

				print(slot3, "--", slot6, "-", slot7_2, "-", slot8, "-", #slot4_2)

				slot9 = false
				slot11 = slot4_2

				if table.contains(slot11, 1) then
					slot11 = slot1.data1_list[3] + 1
					slot1.data1_list[3] = slot11
					slot9 = true
				end

				if slot3 == ActivityConst.MONOPOLY_OP_THROW then
					print("点数 : ", slot6)

					slot1.data3 = slot6
					slot1.data1_list[2] = slot1.data1_list[2] + 1
					slot10_2 = slot1:getDataConfig("reward_time")
					slot11 = slot1:getDataConfig("effective_times")
					slot11 = slot11 or 0
					slot12 = nil
					slot12 = (slot11 == 0 or math.min(slot1.data1_list[2], slot11)) and slot1.data1_list[2]

					if slot10_2 > 0 then
						slot1.data2_list[1] = math.floor(slot12 / slot10_2)
					else
						slot1.data2_list[1] = 0
					end

					slot5_1:updateActivity(slot1)

					if slot2_1.callback then
						slot2_1.callback(slot6)
					end
				elseif slot3 == ActivityConst.MONOPOLY_OP_MOVE then
					slot1.data3 = slot6
					slot1.data2 = slot8
					slot1.data4 = slot7_2

					if slot9 then
						slot1.data1_list[4] = 0
					end

					slot5_1:updateActivity(slot1)

					if slot2_1.callback then
						slot2_1.callback(slot6, slot4_2, slot7_2)
					end
				elseif slot3 == ActivityConst.MONOPOLY_OP_TRIGGER then
					slot10_2 = slot2_1.callback
					slot10_2 = slot10_2 or function (slot0, slot1)
					end
					slot1.data3 = slot6
					slot1.data2 = slot8
					slot1.data4 = slot7_2 or 0

					if slot9 then
						slot1.data1_list[4] = 0
					end

					slot5_1:updateActivity(slot1)

					if #slot2 > 0 then
						slot0_1:sendNotification(GAME.MONOPOLY_AWARD_DONE, {
							awards = slot2,
							autoFlag = slot3_1,
							callback = function ()
								slot10_2(slot4_2, slot7_2)
							end
						})
					else
						slot10_2(slot4_2, slot7_2)
					end
				elseif slot3 == ActivityConst.MONOPOLY_OP_PICK then
					local slot10_2_1
					slot10_2_1 = slot2_1.callback
					slot10_2_1 = slot10_2_1 or function (slot0, slot1)
					end
					slot1.data1_list[4] = slot2_1.arg1

					if not table.contains(slot1.data3_list, slot2_1.arg1) then
						table.insert(slot1.data3_list, slot2_1.arg1)
					end

					slot5_1:updateActivity(slot1)

					if #slot2 > 0 then
						slot0_1:sendNotification(GAME.MONOPOLY_AWARD_DONE, {
							awards = slot2,
							autoFlag = slot3_1,
							callback = function ()
								slot10_2_1(slot4_2, slot7_2)
							end
						})
					else
						slot10_2_1(slot4_2, slot7_2)
					end

					print("cmd : 6", " 路径 ： ", slot5, "  剩余步数 ： ", slot6)
				elseif slot3 == ActivityConst.MONOPOLY_OP_DIALOGUE then
					if not table.contains(slot1.data4_list, slot2_1.arg1) then
						table.insert(slot1.data4_list, slot2_1.arg1)
					end

					slot5_1:updateActivity(slot1)
					print("cmd : 8", " 路径 ： ", slot5, "  剩余步数 ： ", slot6)
				elseif slot3 == ActivityConst.MONOPOLY_OP_AUTO then
					slot1.data1_list[5] = slot2_1.arg1

					slot5_1:updateActivity(slot1)
					print("cmd : 7", " 路径 ： ", slot5, "  剩余步数 ： ", slot6)
				elseif slot3 == ActivityConst.MONOPOLY_OP_ROUND_AWD then
					slot1.data1_list[6] = slot2_1.arg1

					slot5_1:updateActivity(slot1)

					if #slot2 > 0 then
						slot0_1:sendNotification(GAME.MONOPOLY_AWARD_DONE, {
							awards = slot2,
							autoFlag = slot3_1
						})
					end

					print("cmd : 9", " 路径 ： ", slot5, "  剩余步数 ： ", slot6)
				end
			end
		else
			if slot2_1.callback then
				slot2_1.callback()
			end

			originalPrint("Monopoly Activity erro code" .. slot0.result .. " cmd:" .. slot2_1.cmd)
		end
	end)
end

slot0.IsReadDialogue = function(slot0, slot1, slot2)
	return table.contains(slot1.data4_list, slot2)
end

return slot0
