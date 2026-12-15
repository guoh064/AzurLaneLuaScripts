local slot0_0
slot0_0 = {}

slot0_0.GetGiftList = function(slot0)
	local slot1, slot2, slot8
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in ipairs(pg.item_data_statistics.get_id_list_by_type[Item.SHIP_GIFT]) do
		slot8 = getProxy(BagProxy):getItemById(slot7)

		if slot8 and slot8.count > 0 then
			table.insert(slot2, Item.New({
				id = slot7,
				count = slot8.count
			}))
		else
			table.insert(slot1, Item.New({
				count = 0,
				id = slot7
			}))
		end
	end

	slot2 = slot0_0.SortGiftList(slot2, slot0)

	table.insertto(slot2, slot0_0.SortGiftList(slot1, slot0))

	return slot2
end

slot0_0.SortGiftList = function(slot0, slot1_1)
	table.sort(slot0, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0_0.GetItemFavoriteState(slot1_1, slot0)
		slot3 = slot0_0.GetItemFavoriteState(slot1_1, slot1)

		if slot2 ~= slot3 then
			return slot2 < slot3
		end

		if slot0:getConfig("rarity") ~= slot1:getConfig("rarity") then
			return slot1:getConfig("rarity") < slot0:getConfig("rarity")
		end

		return slot0.id < slot1.id
	end)

	return slot0
end

slot0_0.GetItemFavoriteState = function(slot0, slot1)
	local slot2
	slot2 = slot0:getConfig("gift_dislike")

	if type(slot2) ~= "table" then
		slot2 = {} or slot2
	end

	if table.contains(slot2, slot1.id) then
		return ShipGiftConst.GIFT_FAVORITE_STATE.HATE
	end

	return ShipGiftConst.GIFT_FAVORITE_STATE.LIKE
end

slot0_0.GetItemIntimacyValue = function(slot0, slot1)
	return slot0_0.GetItemFavoriteState(slot0, slot1) == ShipGiftConst.GIFT_FAVORITE_STATE.LIKE and slot1:getConfig("usage_arg")[2] or 0
end

slot0_0.GetItemIntimacySpriteName = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.GetItemFavoriteState(slot0, slot1)

	if slot2 == ShipGiftConst.GIFT_FAVORITE_STATE.LIKE then
		return "express_3"
	elseif slot2 == ShipGiftConst.GIFT_FAVORITE_STATE.HATE then
		return "express_1"
	end

	return nil
end

slot0_0.GetShipNeedIntimacyValue = function(slot0)
	return slot0:getIntimacyMax() * 100 - slot0:getIntimacy()
end

slot0_0.GetNeedMaxCnt = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0_0.GetItemIntimacyValue(slot0, slot1)
	slot3 = slot0_0.GetShipNeedIntimacyValue(slot0)

	if slot3 <= 0 then
		return 0
	end

	slot4 = math.ceil(slot3 / slot2)
	slot5 = slot1.count

	return slot4 < slot5 and slot4 or slot1.count
end

slot0_0.GetNeedMinCnt = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.GetItemIntimacyValue(slot0, slot1)

	if slot0_0.GetShipNeedIntimacyValue(slot0) <= 0 then
		return 0
	end

	return slot1.count > 0 and 1 or 0
end

return slot0_0
