slot0 = class("RejectFriendRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(NotificationProxy)

	if slot3_1:getRequestCount() == 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_no_request"))

		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(50009, {
		id = slot2_1
	}, 50010, function (slot0)
		if slot0.result == 0 then
			if slot2_1 == 0 then
				slot3_1:removeAllRequest()
				pg.TipsMgr.GetInstance():ShowTips(i18n("reject_all_friend_ok"))
			else
				slot3_1:removeRequest(slot2_1)
				pg.TipsMgr.GetInstance():ShowTips(i18n("reject_friend_ok"))
			end

			slot0_1:sendNotification(GAME.FRIEND_REJECT_REQUEST_DONE, slot2_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("friend_rejectFriendRequest", slot0.result))
		end
	end)
end

return slot0
