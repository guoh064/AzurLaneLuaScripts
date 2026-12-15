slot0 = class("ActivityCollectionEventCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot7, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot9_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.event
	slot4_1 = slot2_1.arg1
	slot5_1 = slot2_1.onConfirm
	slot6_1 = slot2_1.callBack
	slot7 = getProxy(EventProxy)
	slot8_1 = getProxy(ActivityProxy)
	slot9_1 = slot8_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_COLLECTION_EVENT)

	if not slot9_1 or slot9_1:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	slot7:SendEventRequest(11202, {
		activity_id = slot9_1.id,
		cmd = slot2_1.cmd,
		arg1 = slot2_1.arg1,
		arg2 = slot2_1.arg2,
		arg_list = slot2_1.arg_list
	}, 11203, function (slot0)
		if slot0.result == 0 then
			if slot2_1.cmd == ActivityConst.COLLETION_EVENT_OP_JOIN then
				EventStartCommand.OnStart(slot3_1)

				if slot6_1 then
					slot6_1()
				end

				if slot5_1 then
					slot5_1()
				end
			elseif slot2_1.cmd == ActivityConst.COLLETION_EVENT_OP_SUBMIT then
				table.insert(slot9_1.data1_list, slot4_1)
				slot8_1:updateActivity(slot9_1)
				EventFinishCommand.OnFinish(slot4_1, {
					exp = slot0.number[1],
					drop_list = slot0.award_list,
					new_collection = {},
					is_cri = slot0.number[2]
				}, slot5_1)
				getProxy(EventProxy):CheckAddActivityEvent()

				if slot6_1 then
					slot6_1()
				end
			elseif slot2_1.cmd == ActivityConst.COLLETION_EVENT_OP_GIVE_UP then
				EventGiveUpCommand.OnCancel(slot4_1)
				getProxy(EventProxy):CheckAddActivityEvent()

				if slot6_1 then
					slot6_1()
				end

				if slot5_1 then
					slot5_1()
				end
			end
		else
			pg.TipsMgr.GetInstance():ShowTips((ERROR_MESSAGE[slot0.result] or "") .. slot0.result)
		end
	end)
end

return slot0
