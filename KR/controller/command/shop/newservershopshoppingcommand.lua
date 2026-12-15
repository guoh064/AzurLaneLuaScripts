slot0 = class("NewServerShopShoppingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot6, slot7, slot8, slot11, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot4_1, slot9_1, slot10_1, slot12_1, slot13_1, slot15_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.selectedList
	slot5 = slot2.count
	slot5 = slot5 or 1
	slot6 = slot2.actType
	slot6 = slot6 or ActivityConst.ACTIVITY_TYPE_NEWSERVER_SHOP
	slot7 = getProxy(ActivityProxy):getActivityByType(slot6)

	if not slot7 or slot7:isEnd() then
		return
	end

	slot8 = getProxy(ShopsProxy):GetNewServerShop(slot6)

	if not slot8 then
		return
	end

	if #slot4_1 ~= 1 then
		slot9_1 = #slot4_1

		if not slot9_1 then
			slot9_1 = slot5
		end
	end

	slot10_1 = getProxy(PlayerProxy)
	slot11 = slot10_1:getData()
	slot12_1 = slot8:GetCommodityById(slot3)
	slot13_1 = slot12_1:GetConsume()
	slot15_1 = slot13_1.count

	if slot13_1:getOwnedCount() < slot15_1 * slot9_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	if not slot12_1:CanPurchaseMulTimes(slot9_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_shop_cnt_no_enough"))

		return
	end

	slot16 = {}

	for slot20, slot21 in ipairs(slot4_1) do
		if not slot16[slot21] then
			slot16[slot21] = {
				itemid = slot21,
				count = slot5
			}
		else
			slot16[slot21].count = slot16[slot21].count + 1
		end
	end

	slot17 = {}

	for slot21, slot22 in pairs(slot16) do
		table.insert(slot17, {
			itemid = slot22.itemid,
			count = slot22.count
		})
	end

	slot18 = slot12_1:getConfig("type")
	slot19 = slot12_1:getConfig("goods")[1]
	slot20 = slot12_1:getConfig("num")

	if slot18 == 1 then
		if slot19 == 1 and slot11:GoldMax(slot20 * slot9_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_shop"))

			return
		end

		if slot19 == 2 and slot11:OilMax(slot20 * slot9_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_shop"))

			return
		end
	end

	slot21 = Item.getConfigData(slot19)

	if DROP_TYPE_ITEM == slot18 and slot21.type == Item.EXP_BOOK_TYPE and slot21.max_num < getProxy(BagProxy):getItemCountById(slot19) + slot20 * slot9_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("expbook_max_tip_title") .. i18n("resource_max_tip_shop"))

		return
	end

	slot22 = pg.ConnectionMgr.GetInstance()

	slot22:Send(26043, {
		act_id = slot7.id,
		goodsid = slot3,
		selected = slot17
	}, 26044, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.drop_list)

			slot12_1:ReduceCnt(slot9_1)

			if slot12_1:LimitPurchaseSubGoods() then
				for slot5, slot6 in ipairs(slot4_1) do
					slot12_1:UpdateBoughtRecord(slot6)
				end
			end

			if slot13_1.type == DROP_TYPE_VITEM and slot13_1:getConfig("virtual_type") == 103 then
				slot2 = getProxy(ActivityProxy)
				slot3 = slot2:getActivityById(slot13_1:getConfig("link_id"))

				if slot3 and not slot3:isEnd() and slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2 then
					slot3.data4 = math.max(0, (slot3.data4 or 0) - slot15_1 * slot9_1)

					slot2:updateActivity(slot3)
				end
			end

			slot10_1:updatePlayer(getProxy(PlayerProxy):getData())
			slot0_1:sendNotification(GAME.NEW_SERVER_SHOP_SHOPPING_DONE, {
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
