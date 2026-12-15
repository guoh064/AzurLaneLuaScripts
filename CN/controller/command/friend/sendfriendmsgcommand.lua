slot0 = class("SendFriendMsgCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.playerId
	slot4_1 = slot2.msg
	slot5_1 = getProxy(FriendProxy)

	if not slot5_1:isFriend(slot3_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_sendFriendMsg_error_noFriend"))

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(50105, {
		id = slot3_1,
		content = slot4_1
	}, 50106, function (slot0)
		if slot0.result == 0 then
			slot5_1:addChatMsg(slot3_1, ChatMsg.New(ChatConst.ChannelFriend, {
				player = getProxy(PlayerProxy):getData(),
				content = slot4_1,
				timestamp = pg.TimeMgr.GetInstance():GetServerTime()
			}))
			slot0_1:sendNotification(GAME.FRIEND_SEND_MSG_DONE)
		elseif slot0.result == 28 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("friend_offline"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("friend_sendFriendMsg", slot0.result))
		end
	end)
end

return slot0
