slot0 = class("AcceptFriendRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot2_1, slot3_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(FriendProxy)

	slot5_1 = function(slot0_2)
		local slot1
		slot1 = pg.ConnectionMgr.GetInstance()

		slot1:Send(50006, {
			id = slot2_1
		}, 50007, function (slot0)
			if slot0.result == 0 then
				getProxy(NotificationProxy):removeRequest(slot2_1)

				if slot0_2 then
					slot3_1:relieveBlackListById(slot2_1)
				end

				pg.TipsMgr.GetInstance():ShowTips(i18n("friend_add_ok"))
				slot0_1:sendNotification(GAME.FRIEND_ACCEPT_REQUEST_DONE, slot2_1)
			else
				if slot0.result == 6 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("friend_max_count_1"))
				end

				pg.TipsMgr.GetInstance():ShowTips(errorTip("friend_acceptFriendRequest", slot0.result))
			end
		end)
	end

	if slot3_1:getFriendCount() == MAX_FRIEND_COUNT then
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_max_count"))

		return
	end

	if slot3_1:isInBlackList(slot2_1) then
		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			content = i18n("friend_relieve_backlist_tip"),
			onYes = function ()
				slot5_1(true)
			end
		})
	else
		slot5_1(false)
	end
end

return slot0
