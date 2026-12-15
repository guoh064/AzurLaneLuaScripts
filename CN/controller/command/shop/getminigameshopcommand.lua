slot0 = class("GetMiniGameShopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(26150, {
		type = 1
	}, 26151, function (slot0)
		local slot1, slot2
		slot1 = MiniGameShop.New(slot0)
		slot2 = getProxy(ShopsProxy):setMiniShop(slot1)

		slot0_1:sendNotification(GAME.GET_MINI_GAME_SHOP_DONE)

		if slot3_1 then
			slot3_1(slot1)
		end
	end)
end

return slot0
