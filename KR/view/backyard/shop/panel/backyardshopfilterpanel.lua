local slot0_0
slot0_0 = class("BackYardShopFilterPanel", import("...Decoration.panles.BackYardDecorationFilterPanel"))

slot0_0.SortForDecorate = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot8, slot9, slot5_1, slot6_1, slot7_1
	slot3 = slot2[1]
	slot4 = slot2[2]
	slot5_1 = slot2[3]

	slot6_1 = function(slot0)
		if slot0:getConfig("new") == -1 then
			return 0
		elseif slot0:canPurchaseByGem() and not slot0:canPurchaseByDormMoeny() then
			return 1
		elseif slot0:canPurchaseByGem() and slot0:canPurchaseByDormMoeny() then
			return 3
		elseif slot0:canPurchaseByDormMoeny() then
			return 4
		else
			return 5
		end
	end

	slot7_1 = function(slot0)
		local slot1
		slot1 = pg.furniture_shop_template[slot0.configId].time

		if slot0:getConfig("new") > 0 then
			return 4
		elseif slot1 ~= "always" then
			return 3
		elseif slot1 == "always" then
			return 2
		else
			return 1
		end
	end

	slot0_0.SortByDefault1 = function(slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot6_1(slot0)
		slot3 = slot6_1(slot1)

		if slot2 == slot3 then
			slot4 = slot7_1(slot0)
			slot5 = slot7_1(slot1)

			if slot4 == slot5 then
				return slot0.id < slot1.id
			else
				return slot4 < slot5
			end
		else
			return slot2 < slot3
		end
	end

	slot0_0.SortByDefault2 = function(slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot6_1(slot0)
		slot3 = slot6_1(slot1)

		if slot2 == slot3 then
			slot4 = slot7_1(slot0)
			slot5 = slot7_1(slot1)

			if slot4 == slot5 then
				return slot1.id < slot0.id
			else
				return slot5 < slot4
			end
		else
			return slot2 < slot3
		end
	end

	slot8 = slot0_1:canPurchase() and 1 or 0
	slot9 = slot1_1:canPurchase() and 1 or 0

	if slot8 == slot9 then
		if slot3 == slot0_0.SORT_MODE.BY_DEFAULT then
			return slot0_0["SortByDefault" .. slot5_1](slot0_1, slot1_1)
		elseif slot3 == slot0_0.SORT_MODE.BY_FUNC then
			return slot0_0.SORT_BY_FUNC(slot0_1, slot1_1, slot4, slot5_1, function ()
				return slot0_0["SortByDefault" .. slot5_1](slot0_1, slot1_1)
			end)
		elseif slot3 == slot0_0.SORT_MODE.BY_CONFIG then
			return slot0_0.SORT_BY_CONFIG(slot0_1, slot1_1, slot4, slot5_1, function ()
				return slot0_0["SortByDefault" .. slot5_1](slot0_1, slot1_1)
			end)
		end
	else
		return slot9 < slot8
	end
end

slot0_0.sort = function(slot0_1, slot1)
	table.sort(slot1, function (slot0, slot1)
		return slot0_0.SortForDecorate(slot0, slot1, {
			slot0_1.sortData[1],
			slot0_1.sortData[2],
			slot0_1.orderMode
		})
	end)

	slot0_1.furnitures = slot1
end

return slot0_0
