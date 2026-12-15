slot0 = class("BuildPoolExchangeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot5, slot4_1
	slot3 = slot1:getBody().activity_id
	slot4_1 = getProxy(ActivityProxy):getActivityById(slot3)

	if not slot4_1 or slot4_1:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11202, {
		cmd = 2,
		arg1 = 0,
		arg2 = 0,
		activity_id = slot3,
		arg_list = {}
	}, 11203, function (slot0)
		if slot0.result == 0 then
			slot4_1.data2 = slot4_1.data2 + 1

			getProxy(ActivityProxy):updateActivity(slot4_1)
			slot0_1:sendNotification(GAME.ACTIVITY_BUILD_POOL_EXCHANGE_DONE, {
				awards = PlayerConst.addTranDrop(slot0.award_list)
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
