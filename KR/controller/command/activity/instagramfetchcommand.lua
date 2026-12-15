slot0 = class("InstagramFetchCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(ActivityProxy)
	slot4_1 = slot3_1:getActivityById(slot2_1.activity_id)
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11202, {
		cmd = 6,
		activity_id = slot2_1.activity_id,
		arg_list = {}
	}, 11203, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = slot4_1.data1_list
			slot2 = math.floor(#slot0.number)

			for slot6 = 1, slot2 do
				slot4_1.data1_list[slot6] = slot0.number[slot6]
			end

			slot3_1:RegisterRequestTime(slot2_1.activity_id, pg.TimeMgr.GetInstance():GetServerTime())
			slot3_1:updateActivity(slot4_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
