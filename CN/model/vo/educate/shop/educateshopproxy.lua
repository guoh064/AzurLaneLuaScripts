slot0 = class("EducateShopProxy")

slot0.Ctor = function(slot0, slot1)
	slot0.binder = slot1
	slot0.data = {}
end

slot0.SetUp = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot3 = ipairs
	slot4 = slot1.shops or {}

	for slot6, slot7 in slot3(slot4) do
		slot2[slot7.shop_id] = slot7.goods
	end

	slot0.data = {}

	for slot6, slot7 in ipairs(pg.child_shop.all) do
		slot0.data[slot7] = EducateShop.New(slot7, slot2[slot7] or {})
	end

	slot0.discountData = {}
	slot3 = ipairs
	slot4 = slot1.discountEventIds or {}

	for slot6, slot7 in slot3(slot4) do
		slot0:AddDiscountEventById(slot7)
	end
end

slot0.GetShopWithId = function(slot0, slot1)
	return slot0.data[slot1]
end

slot0.UpdateShop = function(slot0, slot1)
	slot0.data[slot1.id] = slot1
end

slot0.GetDiscountData = function(slot0)
	return slot0.discountData
end

slot0.IsDiscountById = function(slot0, slot1)
	return slot0.discountData[slot1]
end

slot0.GetDiscountById = function(slot0, slot1)
	local slot2
	slot2 = slot0.discountData[slot1]

	return slot2 and slot2:GetDiscountRatio() or 0
end

slot0.AddDiscountEventById = function(slot0, slot1)
	slot2 = EducateSpecialEvent.New(slot1)
	slot0.discountData[slot2:GetDiscountShopId()] = slot2
end

slot0.OnNewWeek = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7_1 in pairs(slot0_1.data) do
		if slot7_1:IsRefreshShop(slot1) then
			table.insert(slot2, function (slot0)
				slot0_1.binder:sendNotification(GAME.EDUCATE_REQUEST_SHOP_DATA, {
					shopId = slot7_1.id,
					callback = slot0
				})
			end)
		end
	end

	seriesAsync(slot2, function ()
	end)

	for slot6, slot7 in pairs(slot0_1.discountData) do
		if not slot7:InDiscountTime(slot1) then
			slot0_1.discountData[slot6] = nil
		end
	end
end

return slot0
