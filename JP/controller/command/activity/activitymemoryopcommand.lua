slot0 = class("ActivityMemoryOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot8, slot3_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4 = slot2.actId
	slot5_1 = getProxy(ActivityProxy)
	slot6_1 = getProxy(ActivityProxy):getActivityById(slot4)
	slot7_1 = slot2.awardCallback

	if not slot6_1 or slot6_1:isEnd() then
		return
	end

	if not table.contains(slot6_1.data1_list, slot3_1) then
		return
	end

	if table.contains(slot6_1.data2_list, slot3_1) then
		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(11202, {
		cmd = 2,
		arg2 = 0,
		activity_id = slot4,
		arg1 = slot3_1,
		arg_list = {}
	}, 11203, function (slot0)
		if slot0.result == 0 then
			table.insert(slot6_1.data2_list, slot3_1)
			slot5_1:updateActivity(slot6_1)
			slot0_1:sendNotification(GAME.MEMORYBOOK_UNLOCK_DONE, slot3_1)

			if slot0.award_list then
				if slot7_1 then
					slot7_1(PlayerConst.addTranDrop(slot0.award_list))
				else
					slot0_1:sendNotification(GAME.MEMORYBOOK_UNLOCK_AWARD_DONE, {
						awards = PlayerConst.addTranDrop(slot0.award_list)
					})
				end
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
