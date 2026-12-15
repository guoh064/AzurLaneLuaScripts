slot0 = class("MedalShopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot9, slot10, slot12, slot13, slot3_1, slot5_1, slot6_1, slot8_1, slot11_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.goodsId
	slot4 = slot2.selectedId
	slot5_1 = #slot4
	slot6_1 = getProxy(BagProxy)
	slot8_1 = getProxy(ShopsProxy)
	slot9 = slot8_1:GetMedalShop()
	slot10 = slot9:getGoodsById(slot3_1)
	slot11_1 = slot10:GetPrice()

	if slot6_1:getItemCountById(ITEM_ID_SILVER_HOOK) < slot11_1 * slot5_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	if not slot10:CanPurchaseCnt(slot5_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_shop_cnt_no_enough"))

		return
	end

	slot12 = {}

	for slot16, slot17 in ipairs(slot4) do
		if not slot12[slot17] then
			slot12[slot17] = {
				count = 1,
				id = slot17
			}
		else
			slot12[slot17].count = slot12[slot17].count + 1
		end
	end

	slot13 = pg.ConnectionMgr.GetInstance()

	slot13:Send(16108, {
		flash_time = slot9.nextTime,
		shopid = slot10.configId,
		selected = _.values(slot12)
	}, 16109, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.drop_list)
			slot2 = slot8_1:GetMedalShop()

			slot2:UpdateGoodsCnt(slot3_1, slot5_1)
			slot8_1:UpdateMedalShop(slot2)
			slot6_1:removeItemById(ITEM_ID_SILVER_HOOK, slot11_1 * slot5_1)
			slot0_1:sendNotification(GAME.ON_MEDAL_SHOP_PURCHASE_DONE, {
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
