slot0 = class("FetchNpcShipActivityCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.callback
	slot4_1 = getProxy(ActivityProxy):getActivityById(slot2_1.activity_id)

	if slot4_1.data1 > 0 then
		existCall(slot3_1)

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11202, {
		cmd = 1,
		arg1 = 0,
		arg2 = 0,
		activity_id = slot2_1.activity_id,
		arg_list = {}
	}, 11203, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = PlayerConst.GetTranAwards(slot2_1, slot0)
			slot2 = getProxy(BayProxy):getActivityNPCShipByActId(slot4_1.id)
			slot4_1.data1 = 1
			slot4_1.data2 = slot2

			getProxy(ActivityProxy):updateActivity(slot4_1)
			slot0_1:sendNotification(GAME.FETCH_NPC_SHIP_ACTIVITY_DONE, {
				items = slot1,
				callback = slot3_1
			})
		else
			originalPrint(errorTip("", slot0.result))
		end
	end)
end

return slot0
