slot0 = class("GetNewServerShopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.callback
	slot4_1 = slot2.actType
	slot4_1 = slot4_1 or ActivityConst.ACTIVITY_TYPE_NEWSERVER_SHOP
	slot5_1 = getProxy(ActivityProxy):getActivityByType(slot4_1)

	if not slot5_1 or slot5_1:isEnd() then
		slot3_1()

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(26041, {
		act_id = slot5_1.id
	}, 26042, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = nil

			if slot4_1 == ActivityConst.ACTIVITY_TYPE_NEWSERVER_SHOP then
				slot1 = NewServerShop.New({
					start_time = slot0.start_time,
					stop_time = slot0.stop_time,
					goods = slot0.goods,
					id = slot5_1.id
				})
			elseif slot4_1 == ActivityConst.ACTIVITY_TYPE_BLACK_FRIDAY_SHOP then
				slot1 = BlackFridayShop.New({
					start_time = slot0.start_time,
					stop_time = slot0.stop_time,
					goods = slot0.goods,
					id = slot5_1.id
				})
			end

			getProxy(ShopsProxy):SetNewServerShop(slot4_1, slot1)
			slot3_1(slot1)
			slot0_1:sendNotification(GAME.GET_NEW_SERVER_SHOP_DONE)
		else
			slot3_1()
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
