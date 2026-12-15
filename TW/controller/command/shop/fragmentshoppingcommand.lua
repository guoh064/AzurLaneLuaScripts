local slot0_0
slot0_0 = class("FragmentShoppingCommand", pm.SimpleCommand)
slot0_0.FRAG_SHOP = 2
slot0_0.FRAG_NORMAL_SHOP = 3

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot7, slot9, slot11, slot13, slot14, slot3_1, slot4_1, slot8_1, slot10_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.count
	slot5 = slot2.type
	slot7 = getProxy(PlayerProxy):getRawData()
	slot8_1 = getProxy(ShopsProxy)
	slot9 = slot8_1:getFragmentShop()
	slot10_1 = slot9:getGoodsCfg(slot3_1)
	slot11 = Drop.New({
		type = slot10_1.resource_category,
		id = slot10_1.resource_type
	})

	if slot11:getOwnedCount() < slot10_1.resource_num * slot4_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_x", slot11:getName()))

		return
	end

	if slot10_1.commodity_type == 1 then
		if slot10_1.commodity_id == 1 and slot7:GoldMax(slot10_1.num * slot4_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_shop"))

			return
		end

		if slot10_1.commodity_id == 2 and slot7:OilMax(slot10_1.num * slot4_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_shop"))

			return
		end
	end

	slot13 = slot0_0.FRAG_SHOP

	if slot9:GetCommodityById(slot3_1).type == Goods.TYPE_FRAGMENT_NORMAL then
		slot13 = slot0_0.FRAG_NORMAL_SHOP
	end

	slot14 = pg.ConnectionMgr.GetInstance()

	slot14:Send(16201, {
		id = slot3_1,
		type = slot13,
		count = slot4_1
	}, 16202, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.drop_list)
			slot2 = slot8_1:getFragmentShop()

			slot2:getGoodsById(slot3_1):addBuyCount(slot4_1)
			slot8_1:updateFragmentShop(slot2)
			reducePlayerOwn({
				type = slot10_1.resource_category,
				id = slot10_1.resource_type,
				count = slot10_1.resource_num * slot4_1
			})
			slot0_1:sendNotification(GAME.FRAG_SHOPPING_DONE, {
				awards = slot1,
				id = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0_0
