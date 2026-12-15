slot0 = class("MainOverDueSkinDiscountItemSequence", import(".MainOverDueAttireSequence"))

slot0.Execute = function(slot0_1, slot1)
	local slot2_1, slot3_1, slot4_1
	slot2_1, slot3_1 = slot0_1:CollectExpiredItems()
	slot4_1 = nil

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:RecycleItems(slot2_1, slot3_1, function (slot0)
				slot4_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			if not slot4_1 then
				slot0()

				return
			end

			slot0_1:DisplayResult(slot2_1, slot0)
		end,
		function (slot0)
			if not slot4_1 then
				slot0()

				return
			end

			slot0_1:ShowAwardInfo(slot4_1, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end
	}, slot1)
end

slot0.ShowAwardInfo = function(slot0, slot1, slot2)
	pg.m02:sendNotification(NewMainMediator.ON_AWRADS, {
		items = slot1,
		callback = slot2
	})
end

slot0.RecycleItems = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = {}

	for slot8, slot9 in ipairs(slot1) do
		table.insert(slot4, slot9)
	end

	for slot8, slot9 in ipairs(slot2) do
		table.insert(slot4, slot9)
	end

	pg.m02:sendNotification(GAME.SELL_ITEM, {
		items = slot4,
		callback = slot3
	})
end

slot0.DisplayResult = function(slot0, slot1, slot2)
	if #slot1 > 0 then
		slot0:Display(SkinDiscountItemExpireDisplayPage, slot1, slot2)
	else
		slot2()
	end
end

slot0.CollectExpiredItems = function(slot0)
	return slot0:_CollectExpiredItems(ItemUsage.USAGE_SHOP_DISCOUNT), slot0:_CollectExpiredItems(ItemUsage.USAGE_SKIN_EXP)
end

slot0._CollectExpiredItems = function(slot0, slot1)
	local slot2, slot9, slot11
	slot2 = {}

	for slot7, slot8 in pairs(pg.shop_template.get_id_list_by_genre[ShopArgs.GiftPackage]) do
		slot9 = ShopConst.GetShopConfig(slot8)

		if slot0:InTime(slot9.time) then
			slot11 = pg.item_data_statistics[slot9.effect_args[1] or 0]

			if slot11 then
				slot0:GetExpiredItemIdFromDropList(slot2, slot11.display_icon, slot1)
			end
		end
	end

	return slot2
end

slot0.InTime = function(slot0, slot1)
	if type(slot1) == "table" then
		return pg.TimeMgr.GetInstance():passTime(slot1[2])
	elseif slot1 == "stop" then
		return true
	end
end

slot0.GetExpiredItemIdFromDropList = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot6, slot14, slot5_1
	slot4 = function(slot0)
		local slot1
		slot1 = pg.item_data_statistics[slot0]

		assert(slot1, slot0)

		return slot1 and slot1.usage == slot3_1
	end

	slot5_1 = getProxy(BagProxy)

	slot6 = function(slot0)
		return slot5_1:getItemCountById(slot0) > 0
	end

	for slot10, slot11 in pairs(slot2) do
		local slot13_1
		slot13_1 = slot11[2]

		if slot11[1] == DROP_TYPE_ITEM and slot6(slot13_1) and slot4(slot13_1) then
			slot14 = slot5_1:RawGetItemById(slot13_1)

			if not _.any(slot1, function (slot0)
				return slot0.id == slot13_1
			end) then
				table.insert(slot1, {
					id = slot14.id,
					count = slot14.count
				})
			end
		end
	end
end

return slot0
