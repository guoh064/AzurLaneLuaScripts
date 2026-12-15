slot0 = class("ActivityStoreDataCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot4, slot3_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.callback
	slot4 = slot2.activity_id
	slot5_1 = getProxy(ActivityProxy):getActivityById(slot2.activity_id)

	if not slot5_1 or slot5_1:isEnd() then
		return
	end

	slot6_1 = slot2.intValue
	slot6_1 = slot6_1 or 0
	slot7_1 = slot2.strValue
	slot7_1 = slot7_1 or ""

	pg.ConnectionMgr.GetInstance():Send(26160, {
		act_id = slot4,
		int_value = slot6_1,
		str_value = slot7_1
	}, 26161, function (slot0)
		if slot0.result == 0 then
			slot5_1.data1 = slot6_1
			slot5_1.str_data1 = slot7_1

			getProxy(ActivityProxy):updateActivity(slot5_1)

			if slot3_1 then
				slot3_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
