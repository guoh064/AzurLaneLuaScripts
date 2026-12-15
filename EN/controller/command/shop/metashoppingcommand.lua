slot0 = class("MetaShoppingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot7, slot8, slot9, slot10, slot2_1, slot3_1, slot5_1, slot6_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(ShopsProxy)
	slot4 = slot3_1:GetMetaShop()

	assert(slot4, "should exist shop")

	slot5_1 = slot4:GetCommodityById(slot2_1.arg1)

	assert(slot5_1, "commodity cant not be nil")

	slot6_1 = getProxy(ActivityProxy):getActivityById(slot2_1.activity_id)

	if not slot6_1 or slot6_1:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	if not PlayerConst.CheckResForShopping(slot5_1:GetConsume(), slot2_1.arg2) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot7 = getProxy(PlayerProxy):getRawData()
	slot8 = slot2_1.arg2
	slot9 = slot5_1:getDropInfo()

	if slot9.type == DROP_TYPE_RESOURCE then
		if slot9.id == PlayerConst.ResGold and slot7:GoldMax(slot9.count * slot8) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_shop"))

			return
		end

		if slot9.id == PlayerConst.ResOil and slot7:OilMax(slot9.count * slot8) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_shop"))

			return
		end
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(11202, {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd,
		arg1 = slot2_1.arg1,
		arg2 = slot2_1.arg2,
		arg_list = {},
		kvargs1 = slot2_1.kvargs1 or {}
	}, 11203, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = slot3_1:GetMetaShop()

			if table.contains(slot6_1.data1_list, slot2_1.arg1) then
				for slot5, slot6 in ipairs(slot6_1.data1_list) do
					if slot6 == slot2_1.arg1 then
						slot6_1.data2_list[slot5] = slot6_1.data2_list[slot5] + slot2_1.arg2

						break
					end
				end
			else
				table.insert(slot6_1.data1_list, slot2_1.arg1)
				table.insert(slot6_1.data2_list, slot2_1.arg2)
			end

			getProxy(ActivityProxy):updateActivity(slot6_1)
			PlayerConst.ConsumeResForShopping(slot5_1:GetConsume(), slot2_1.arg2)

			slot2 = PlayerConst.GetTranAwards(slot2_1, slot0)

			slot3_1:UpdateMetaShopGoods(slot2_1.arg1, slot2_1.arg2)
			slot0_1:sendNotification(GAME.ON_META_SHOPPING_DONE, {
				awards = slot2
			})
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_buy_success"))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
