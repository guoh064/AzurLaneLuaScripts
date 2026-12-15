slot0 = class("SendFriendRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot6, slot7, slot9, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4 = slot2.msg
	slot6 = getProxy(PlayerProxy):getData()

	if wordVer(slot4) > 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_msg_forbid"))

		return
	end

	if slot6.id == slot3_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("dont_add_self"))

		return
	end

	slot7 = getProxy(FriendProxy)

	if slot7:isFriend(slot3_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_already_add"))

		return
	end

	if slot7:getFriendCount() == MAX_FRIEND_COUNT then
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_max_count"))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(50003, {
		id = slot3_1,
		content = slot4
	}, 50004, function (slot0)
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.FRIEND_SEND_REQUEST_DONE, slot3_1)
			pg.TipsMgr.GetInstance():ShowTips(i18n("friend_sendFriendRequest_success"))
		elseif slot0.result == 6 then
			pg.TipsMgr:GetInstance():ShowTips(i18n("friend_max_count"))
		elseif slot0.result == 1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("friend_sendFriendRequest_success"))
		elseif slot0.result == 9 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("add_friend_fail_tip9"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("friend_sendFriendRequest", slot0.result))
		end
	end)
end

return slot0
