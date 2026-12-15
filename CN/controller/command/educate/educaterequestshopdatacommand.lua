slot0 = class("EducateRequestShopDataCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(27043, {
		shop_id = slot2.shopId,
		goods = slot2.goods
	}, 27044, function (slot0)
		if slot0.result == 0 then
			getProxy(EducateProxy):GetShopProxy():UpdateShop(EducateShop.New(slot0.shop_data.shop_id, slot0.shop_data.goods))
			slot0_1:sendNotification(GAME.EDUCATE_REQUEST_SHOP_DATA_DONE)

			if slot3_1 then
				slot3_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate request shop data error: ", slot0.result))
		end
	end)
end

return slot0
