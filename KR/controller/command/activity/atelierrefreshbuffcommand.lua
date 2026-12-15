slot0 = class("AtelierRefreshBuffCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot3_1, slot4_1
	slot3_1 = getProxy(ActivityProxy)
	slot3_1 = slot3_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

	assert(slot3_1)

	slot4_1 = {}

	table.Foreach(slot1.body, function (slot0, slot1)
		if slot1[1] == 0 then
			return
		end

		table.insert(slot4_1, {
			pos = slot0,
			itemid = slot1[1],
			itemnum = slot1[2]
		})
	end)

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(26055, {
		act_id = slot3_1.id,
		slots = slot4_1
	}, 26056, function (slot0)
		if slot0.result == 0 then
			slot3_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

			slot3_1:UpdateBuffSlots(slot4_1)
			getProxy(ActivityProxy):updateActivity(slot3_1)
			slot0_1:sendNotification(GAME.UPDATE_ATELIER_BUFF_DONE, slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
