slot0 = class("VisitBackYardCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = getProxy(FriendProxy):getFriend(slot2)

	if not slot4_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_not_add"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(19101, {
		user_id = slot2
	}, 19102, function (slot0)
		local slot1
		if slot0.lv == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_unopen"))

			return
		end

		slot0_1:sendNotification(GAME.GET_BACKYARD_DATA, {
			data = slot0
		})

		slot1 = getProxy(DormProxy).friendData

		if not slot1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("data_erro"))
		else
			if not slot1.name or slot1.name == "" then
				slot1.name = slot4_1.name
			end

			slot0_1:sendNotification(GAME.VISIT_BACKYARD_DONE, {
				player = slot4_1,
				dorm = slot1
			})
		end
	end)
end

return slot0
