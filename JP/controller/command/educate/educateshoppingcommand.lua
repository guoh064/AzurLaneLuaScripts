slot0 = class("EducateShoppingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot7, slot9, slot2_1, slot4_1, slot5_1, slot6_1, slot8_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1 and slot2_1.callback
	slot4_1 = getProxy(EducateProxy)
	slot5_1 = slot4_1:GetShopProxy()
	slot6_1 = slot5_1:GetShopWithId(slot2_1.shopId)
	slot7 = slot5_1:GetDiscountById(slot2_1.shopId)
	slot8_1 = {}

	for slot12, slot13 in ipairs(slot2_1.goods) do
		table.insert(slot8_1, slot6_1:GetGoodById(slot13.id):GetCost(slot7))
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(27033, {
		shop_id = slot2_1.shopId,
		goods = slot2_1.goods
	}, 27034, function (slot0)
		local slot6
		if slot0.result == 0 then
			slot4_1:ReduceResForCosts(slot8_1)
			EducateHelper.UpdateDropsData(slot0.drops)

			for slot4, slot5 in ipairs(slot2_1.goods) do
				slot6 = slot6_1:GetGoodById(slot5.id)

				slot6:ReduceRemainCnt(slot5.num)
				slot6_1:UpdateGood(slot6)
			end

			slot5_1:UpdateShop(slot6_1)
			slot0_1:sendNotification(GAME.EDUCATE_SHOPPING_DONE, {
				id = slot2_1.shopId,
				drops = slot0.drops
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate shop buy error: ", slot0.result))
		end
	end)
end

return slot0
