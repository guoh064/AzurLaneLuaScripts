slot0 = class("WorldPortNewShoppingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.goods
	slot4_1 = slot2.count

	if not slot3_1:canPurchase() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

		return
	end

	slot5_1 = slot3_1:GetPriceInfo()
	slot5_1.count = slot5_1.count * slot4_1

	if slot5_1:getOwnedCount() < slot5_1.count then
		pg.TipsMgr.GetInstance():ShowTips(i18n("buyProp_noResource_error", slot5_1:getName()))

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(33403, {
		shop_type = 2,
		shop_id = slot3_1.id,
		count = slot4_1
	}, 33404, function (slot0)
		if slot0.result == 0 then
			reducePlayerOwn(slot5_1)
			nowWorld():GetAtlas():UpdateNShopGoodsCount(slot3_1.id, slot4_1)
			slot0_1:sendNotification(GAME.WORLD_PORT_NEW_SHOPPING_DONE, {
				drops = PlayerConst.addTranDrop(slot0.drop_list)
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("world_port_shopping_error_", slot0.result))
		end
	end)
end

return slot0
