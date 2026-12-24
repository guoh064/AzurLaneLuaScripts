slot0 = class("BuySkinGiveGiftCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot6, slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.activity_id
	slot4_1 = getProxy(ActivityProxy)
	slot5 = slot4_1:getActivityById(slot3_1)

	if not slot5 or slot5:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	if slot5:getConfig("type") ~= ActivityConst.ACTIVITY_TYPE_BUY_SKIN_GIVE_GIFT or not slot5:CanGetAward() then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(11202, {
		cmd = 1,
		arg1 = 0,
		arg3 = 0,
		arg2 = 0,
		activity_id = slot3_1,
		arg_list = {},
		arg_list2 = {},
		kvargs1 = {}
	}, 11203, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = PlayerConst.GetTranAwards(slot2_1, slot0)
			slot2 = slot4_1:getActivityById(slot3_1)

			if slot2 then
				slot2:SetAwardGot()
				slot4_1:updateActivity(slot2)
			end

			slot0_1:sendNotification(GAME.BUY_SKIN_GIVE_GIFT_DONE, {
				activity_id = slot3_1,
				awards = slot1
			})
			slot0_1:sendNotification(ActivityProxy.ACTIVITY_OPERATION_DONE, slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("activity_op_error", slot0.result))
		end
	end)
end

return slot0
