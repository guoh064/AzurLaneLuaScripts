slot0 = class("GetMilitaryShopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(18100, {
		type = 0
	}, 18101, function (slot0)
		local slot1
		slot1 = MeritorousShop.New({
			id = 1,
			good_list = slot0.arena_shop_list,
			refreshCount = slot0.flash_count,
			nextTime = slot0.next_flash_time
		})

		getProxy(ShopsProxy):addMeritorousShop(slot1)

		if slot3_1 then
			slot3_1(slot1)
		end

		slot0_1:sendNotification(GAME.GET_MILITARY_SHOP_DONE, Clone(slot1))
	end)
end

return slot0
