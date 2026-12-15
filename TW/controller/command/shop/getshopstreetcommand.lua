slot0 = class("GetShopStreetCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(22101, {
		type = 0
	}, 22102, function (slot0)
		local slot1
		slot0_1:sendNotification(GAME.GET_SHOPSTREET_DONE)

		slot1 = getProxy(ShopsProxy):getShopStreet()

		if slot3_1 then
			slot3_1(slot1)
		end
	end)
end

return slot0
