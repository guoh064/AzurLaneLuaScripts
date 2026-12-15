slot0 = class("IslandShoppingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot6, slot8, slot11, slot2_1, slot3_1, slot4_1, slot10_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.shop
	slot4_1 = getProxy(ActivityProxy):getActivityById(slot3_1.activityId)
	slot5 = slot3_1:bindConfigTable()[slot2_1.arg1]
	slot6 = slot2_1.arg2
	slot6 = slot6 or 1
	slot8 = getProxy(PlayerProxy):getData()
	slot10_1 = slot3_1:GetCommodityById(slot2_1.arg1):GetConsume()
	slot10_1.count = slot10_1.count * slot6

	if slot10_1:getOwnedCount() < slot10_1.count then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	if slot5.commodity_type == DROP_TYPE_RESOURCE then
		if slot5.commodity_id == 1 and slot8:GoldMax(slot5.num * slot6) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_shop"))

			return
		end

		if slot5.commodity_id == 2 and slot8:OilMax(slot5.num * slot6) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_shop"))

			return
		end
	elseif slot5.commodity_type == DROP_TYPE_ITEM then
		slot11 = Item.getConfigData(slot5.commodity_id).max_num

		if slot11 > 0 and slot11 < getProxy(BagProxy):getItemCountById(slot5.commodity_id) + slot5.num * slot6 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_shop_limit_error"))

			return
		end
	end

	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(11202, {
		cmd = 1,
		activity_id = slot4_1.id,
		arg1 = slot2_1.arg1,
		arg2 = slot2_1.arg2
	}, 11203, function (slot0)
		if slot0.result == 0 then
			if table.contains(slot4_1.data1_list, slot2_1.arg1) then
				for slot4, slot5 in ipairs(slot4_1.data1_list) do
					if slot5 == slot2_1.arg1 then
						slot4_1.data2_list[slot4] = slot4_1.data2_list[slot4] + slot2_1.arg2

						break
					end
				end
			else
				table.insert(slot4_1.data1_list, slot2_1.arg1)
				table.insert(slot4_1.data2_list, slot2_1.arg2)
			end

			reducePlayerOwn(slot10_1)
			slot3_1:getGoodsById(slot2_1.arg1):addBuyCount(slot2_1.arg2)
			getProxy(ActivityProxy):updateActivity(slot4_1)
			slot0_1:sendNotification(GAME.ISLAND_SHOPPING_DONE, {
				awards = PlayerConst.GetTranAwards(slot2_1, slot0),
				goodsId = slot2_1.arg1
			})
		else
			slot0_1:sendNotification(ActivityProxy.ACTIVITY_OPERATION_ERRO, {
				actId = slot4_1.id,
				code = slot0.result
			})
		end
	end)
end

return slot0
