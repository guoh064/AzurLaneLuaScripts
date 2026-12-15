slot0 = class("ActivityWorldInPictureCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_WORLDINPICTURE)

	if not slot3_1 or slot3_1:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(11202, {
		activity_id = slot3_1.id,
		cmd = slot2_1.cmd,
		arg1 = slot2_1.cmd == ActivityConst.WORLDINPICTURE_OP_DRAW and slot2_1.index or slot2_1.arg1,
		arg2 = slot2_1.arg2,
		arg_list = {}
	}, 11203, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.award_list)

			if slot2_1.cmd == ActivityConst.WORLDINPICTURE_OP_TURN then
				slot3_1.data2 = slot3_1.data2 - 1

				table.insert(slot3_1.data1_list, slot2_1.index)
			elseif slot2_1.cmd == ActivityConst.WORLDINPICTURE_OP_DRAW then
				slot3_1.data3 = slot3_1.data3 - 1

				table.insert(slot3_1.data2_list, slot2_1.index)
			end

			getProxy(ActivityProxy):updateActivity(slot3_1)
			slot0_1:sendNotification(GAME.WORLDIN_PICTURE_OP_DONE, {
				activity = slot3_1,
				cmd = slot2_1.cmd,
				arg1 = slot2_1.arg1,
				arg2 = slot2_1.arg2,
				auto = slot2_1.auto,
				awards = slot1
			})
		else
			if slot0.result == 3 or slot0.result == 4 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("activity_op_error", slot0.result))
			end

			slot0_1:sendNotification(GAME.WORLDIN_PICTURE_OP_ERRO, {
				cmd = slot2_1.cmd,
				auto = slot2_1.auto
			})
		end
	end)
end

return slot0
