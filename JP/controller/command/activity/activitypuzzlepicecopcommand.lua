slot0 = class("ActivityPuzzlePicecOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot10, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot3_1 = slot3_1 or 0
	slot4_1 = slot2.cmd
	slot5_1 = slot2.actId
	slot6_1 = slot2.callback
	slot7_1 = getProxy(ActivityProxy)
	slot8_1 = getProxy(ActivityProxy):getActivityById(slot5_1)

	if not slot8_1 or slot8_1:isEnd() then
		return
	end

	slot9_1 = pg.activity_event_picturepuzzle[slot5_1]

	if not slot9_1 then
		return
	end

	if slot4_1 == PuzzleActivity.CMD_COMPLETE then
		if #slot8_1.data2_list > #slot9_1.pickup_picturepuzzle + #slot9_1.drop_picturepuzzle then
			return
		end

		if slot8_1.data1 ~= 0 then
			return
		end

		slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
			activity_id = slot5_1,
			cmd = PuzzleActivity.CMD_COMPLETE
		})

		return
	elseif slot4_1 == PuzzleActivity.CMD_ACTIVATE then
		if not table.contains(slot8_1.data1_list, slot3_1) and not table.contains(slot9_1.pickup_picturepuzzle, slot3_1) then
			return
		end

		if table.contains(slot8_1.data2_list, slot3_1) then
			return
		end
	elseif slot4_1 == PuzzleActivity.CMD_UNLCOK_TIP then
		if table.contains(slot8_1.data3_list, slot3_1) then
			return
		end

		if pg.TimeMgr.GetInstance():GetServerTime() < slot8_1.data2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("bulin_tip_other2"))

			return
		end
	elseif slot4_1 == PuzzleActivity.CMD_EARN_EXTRA then
		if slot8_1.data1 ~= 1 then
			return
		end

		slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 4,
			activity_id = slot5_1
		})

		return
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(11202, {
		arg2 = 0,
		activity_id = slot5_1,
		cmd = slot4_1,
		arg1 = slot3_1,
		arg_list = {}
	}, 11203, function (slot0)
		if slot0.result == 0 then
			slot8_1 = getProxy(ActivityProxy):getActivityById(slot5_1)

			if slot4_1 == PuzzleActivity.CMD_COMPLETE then
				slot8_1.data1 = 1
			elseif slot4_1 == PuzzleActivity.CMD_ACTIVATE then
				table.insert(slot8_1.data2_list, slot3_1)
			elseif slot4_1 == PuzzleActivity.CMD_UNLCOK_TIP then
				table.insert(slot8_1.data3_list, slot3_1)

				slot8_1.data2 = pg.TimeMgr.GetInstance():GetServerTime() + slot9_1.cd
			elseif slot4_1 == PuzzleActivity.CMD_EARN_EXTRA then
				slot8_1.data1 = 2
			end

			slot7_1:updateActivity(slot8_1)

			if slot6_1 then
				slot6_1(slot0)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
