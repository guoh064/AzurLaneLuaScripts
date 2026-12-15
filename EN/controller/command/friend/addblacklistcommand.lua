slot0 = class("AddBlackListCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()

	if slot2_1:isFriend() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_player_is_friend_tip"))

		return
	end

	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(50109, {
		id = slot2_1.id
	}, 50110, function (slot0)
		if slot0.result == 0 then
			getProxy(FriendProxy):addIntoBlackList(slot2_1)
			slot0_1:sendNotification(GAME.FRIEND_ADD_BLACKLIST_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("friend_addblacklist_success"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("friend_addblacklist", slot0.result))
		end
	end)
end

return slot0
