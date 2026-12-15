slot0 = class("DeleteFriendCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(FriendProxy)
	slot3_1 = slot3_1:getFriend(slot2_1)
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(50011, {
		id = slot2_1
	}, 50012, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(DormProxy):GetVisitorShip()

			if slot1 and slot1.name == slot3_1.name then
				getProxy(DormProxy):SetVisitorShip(nil)
			end

			slot0_1:sendNotification(GAME.FRIEND_DELETE_DONE, slot2_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("friend_deleteFriend", slot0.result))
		end
	end)
end

return slot0
