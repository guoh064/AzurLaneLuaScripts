slot0 = class("RelieveBlackListCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(FriendProxy)

	if not slot3_1:getBlackPlayerById(slot2_1) then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(50107, {
		id = slot2_1
	}, 50108, function (slot0)
		if slot0.result == 0 then
			slot3_1:relieveBlackListById(slot2_1)
			slot0_1:sendNotification(GAME.FRIEND_RELIEVE_BLACKLIST_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("friend_relieveblacklist_success"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("friend_relieveblacklist", slot0.result))
		end
	end)
end

return slot0
