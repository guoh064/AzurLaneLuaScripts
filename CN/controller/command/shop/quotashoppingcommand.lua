local slot0_0
slot0_0 = class("QuotaShoppingCommand", pm.SimpleCommand)
slot0_0.QUOTA_SHOP = 4

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot9, slot10, slot3_1, slot4_1, slot6_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.count
	slot5 = slot2.type
	slot6_1 = getProxy(ShopsProxy)
	slot8_1 = slot6_1:getQuotaShop():getGoodsCfg(slot3_1)
	slot9 = Drop.New({
		type = slot8_1.resource_category,
		id = slot8_1.resource_type
	})

	if slot9:getOwnedCount() < slot8_1.resource_num * slot4_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_x", slot9:getName()))

		return
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(16201, {
		id = slot3_1,
		type = slot0_0.QUOTA_SHOP,
		count = slot4_1
	}, 16202, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.drop_list)

			slot6_1:updateQuotaShop(slot6_1:getQuotaShop())
			reducePlayerOwn({
				type = slot8_1.resource_category,
				id = slot8_1.resource_type,
				count = slot8_1.resource_num * slot4_1
			})
			slot0_1:sendNotification(GAME.QUOTA_SHOPPING_DONE, {
				awards = slot1,
				id = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0_0
