slot0 = class("ReturnAwardOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot8, slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(ActivityProxy)
	slot4_1 = slot3_1:getActivityById(slot2_1.activity_id)

	if not slot4_1 or slot4_1:isEnd() then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()
	slot8 = {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd or 0,
		arg1 = slot2_1.arg1 or 0,
		arg2 = slot2_1.arg2 or 0,
		arg_list = {}
	}

	slot5:Send(11202, slot8, 11203, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.award_list)

			if slot2_1.cmd == ActivityConst.RETURN_AWARD_OP_ACTIVTION then
				slot4_1.data1 = 1
			elseif slot2_1.cmd == ActivityConst.RETURN_AWARD_OP_GET_RETRUNERS then
				slot2 = {}

				for slot6, slot7 in ipairs(slot0.return_user_list) do
					table.insert(slot2, Returner.New(slot7))
				end

				slot4_1:setClientList(slot2)
			elseif slot2_1.cmd == ActivityConst.RETURN_AWARD_OP_GET_AWARD then
				table.insert(slot4_1.data1_list, slot2_1.arg1)
			elseif slot2_1.cmd == ActivityConst.RETURN_AWARD_OP_PUSH_UID then
				slot4_1.data2_list[1] = 1

				pg.TipsMgr.GetInstance():ShowTips(i18n("returner_push_success"))
			elseif slot2_1.cmd == ActivityConst.RETURN_AWARD_OP_ACCEPT_TASK then
				-- Nothing
			elseif slot2_1.cmd == ActivityConst.RETURN_AWARD_OP_SET_RETRUNER then
				slot4_1.data2 = slot2_1.arg1

				pg.TipsMgr.GetInstance():ShowTips(i18n("return_award_bind_success"))
			elseif slot2_1.cmd == ActivityConst.RETURN_AWARD_OP_RETURNER_GET_AWARD then
				slot4_1.data4 = math.min(slot4_1.data4 + 1, #pg.activity_template_returnner[slot4_1.id].task_list)
			elseif slot2_1.cmd == ActivityConst.RETURN_AWARD_OP_MATCH then
				slot4_1.data2 = slot0.number[1]

				pg.TipsMgr.GetInstance():ShowTips(i18n("return_award_bind_success"))
			end

			slot3_1:updateActivity(slot4_1)
			slot0_1:sendNotification(GAME.RETURN_AWARD_OP_DONE, {
				awards = slot1,
				id = slot4_1.id,
				cmd = slot2_1.cmd
			})
		elseif ERROR_MESSAGE[slot0.result] then
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result])
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[9999] .. slot0.result)
		end
	end)
end

return slot0
