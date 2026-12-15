slot0 = class("GetRefundInfoCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1_1)
	local slot2
	slot2 = pg.ConnectionMgr.GetInstance()

	slot2:Send(11023, {
		type = 1
	}, 11024, function (slot0)
		if slot0.result == 0 then
			getProxy(PlayerProxy):setRefundInfo(slot0.shop_info)
			pg.m02:sendNotification(GAME.REFUND_INFO_UPDATE)

			if slot1_1 and slot1_1:getBody() and slot1_1:getBody().callback then
				slot1_1:getBody().callback()
			end
		end
	end)
end

return slot0
