slot0 = class("FragmentShop", import(".MonthlyShop"))
slot0.GoodsType = Goods.TYPE_FRAGMENT
slot0.type = ShopArgs.ShopFragment

slot0.update = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot9, slot4_1
	slot0_1.id = slot1
	slot0_1.configId = slot1
	slot4_1 = {}

	for slot8, slot9 in ipairs(slot2) do
		slot4_1[slot9.shop_id] = slot9.pay_count
	end

	for slot8, slot9 in ipairs(slot3) do
		slot4_1[slot9.shop_id] = slot9.pay_count
	end

	table.clear(slot0_1.goods)

	if slot0_1.id and slot0_1.id > 0 and slot0_1:getConfigTable() then
		slot5 = function(slot0, slot1)
			slot0_1.goods[slot0] = Goods.Create({
				shop_id = slot0,
				buy_count = slot4_1[slot0] or 0
			}, slot1)
		end

		slot9 = "blueprint_shop_goods"

		for slot9, slot10 in ipairs(slot0_1:getConfig(slot9)) do
			slot5(slot10, Goods.TYPE_FRAGMENT)
		end

		slot9 = "blueprint_shop_limit_goods"

		for slot9, slot10 in ipairs(slot0_1:getConfig(slot9)) do
			slot5(slot10, Goods.TYPE_FRAGMENT_NORMAL)
		end
	end
end

slot0.Reset = function(slot0, slot1)
	local slot2, slot8
	slot2 = {}
	slot6 = "blueprint_shop_limit_goods"

	for slot6, slot7 in ipairs(slot0:getConfig(slot6)) do
		slot8 = slot0.goods[slot7]

		if slot8 then
			table.insert(slot2, {
				shop_id = slot7,
				pay_count = slot8.buyCount
			})
		end
	end

	slot0:update(slot1, {}, slot2)
end

slot0.IsSameKind = function(slot0, slot1)
	return isa(slot1, FragmentShop)
end

return slot0
