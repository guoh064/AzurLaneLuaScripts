slot0 = class("RefreshMilitaryShopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2
	slot2 = pg.ConnectionMgr.GetInstance()

	slot2:Send(18102, {
		type = 0
	}, 18103, function (slot0)
		local slot1, slot2, slot3, slot5, slot6, slot7, slot13
		if slot0.result == 0 then
			slot1 = getProxy(ShopsProxy)
			slot2 = slot1:getMeritorousShop()
			slot3 = pg.arena_data_shop[1]
			slot5 = getProxy(PlayerProxy)
			slot6 = slot5:getData()

			slot6:consume({
				gem = slot3.refresh_price[slot2.refreshCount] or slot3.refresh_price[#slot3.refresh_price]
			})
			slot5:updatePlayer(slot6)
			slot2:increaseRefreshCount()

			slot7 = {}

			for slot11, slot12 in ipairs(slot0.arena_shop_list) do
				slot13 = Goods.Create(slot12, Goods.TYPE_MILITARY)
				slot7[slot13.id] = slot13
			end

			slot2:updateAllGoods(slot7)
			slot1:addMeritorousShop(slot2)
			pg.TipsMgr.GetInstance():ShowTips(i18n("refresh_shopStreet_ok"))
			slot0_1:sendNotification(GAME.REFRESH_MILITARY_SHOP_DONE, Clone(slot2))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
