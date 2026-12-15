slot0 = class("ActivityCardPuzzleCombatCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot5, slot2_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1.callback
	slot4_1 = getProxy(ActivityProxy):getActivityById(slot2_1.activity_id)

	if not slot4_1 or slot4_1:isEnd() then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11202, {
		cmd = 1,
		arg2 = 0,
		activity_id = slot2_1.activity_id,
		arg1 = slot2_1.arg1,
		arg_list = {}
	}, 11203, function (slot0)
		if slot0.result == 0 then
			if not table.contains(slot4_1.data2_list, slot2_1.arg1) then
				table.insert(slot4_1.data2_list, slot2_1.arg1)
				getProxy(ActivityProxy):updateActivity(slot4_1)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
