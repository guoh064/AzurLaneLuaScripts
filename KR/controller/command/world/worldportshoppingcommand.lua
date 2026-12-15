slot0 = class("WorldPortShoppingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot1:getBody().goods

	if slot3_1.count <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

		return
	end

	slot4_1 = slot3_1.moneyItem

	if slot4_1:getOwnedCount() < slot4_1.count then
		pg.TipsMgr.GetInstance():ShowTips(i18n("buyProp_noResource_error", slot4_1:getName()))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(33403, {
		count = 1,
		shop_type = 1,
		shop_id = slot3_1.id
	}, 33404, function (slot0)
		local slot1, slot2, slot4
		if slot0.result == 0 then
			slot3_1:UpdateCount(slot3_1.count - 1)
			reducePlayerOwn(slot4_1)

			slot1 = nowWorld()
			slot2 = slot1:GetActiveMap():GetPort()
			slot4 = slot1:GetAtlas()

			slot4:UpdatePortMark(slot2.id, #underscore.filter(slot2.goods, function (slot0)
				return slot0.count > 0
			end) > 0)
			slot0_1:sendNotification(GAME.WORLD_PORT_SHOPPING_DONE, {
				drops = PlayerConst.addTranDrop(slot0.drop_list)
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("world_port_shopping_error_", slot0.result))
		end
	end)
end

return slot0
