local slot0_0
slot0_0 = class("IslandBuffType")
slot0_0.SHIP_ATTR = 1
slot0_0.SHIP_POWER_RECOVER = 2
slot0_0.SHIP_PRODUCT_EXTRA = 101
slot0_0.SHIP_PRODUCT_RATIO = 102
slot0_0.SHIP_PRODUCT_POWER_COST = 103
slot0_0.SHIP_MANAGE_SELL_PRICE = 601
slot0_0.SHIP_MANAGE_SELL_NUM = 602
slot0_0.GLOBAL_MANAGE_SELL_PRICE = 603
slot0_0.GLOBAL_MANAGE_SELL_NUM = 604
slot0_0.SHIP_POWER_RECOVER_BY_GREETING = 701
slot0_0.SHIP_AWARD_BY_GREETING = 702

slot0_0.GetGlobalTypes = function()
	return {
		slot0_0.GLOBAL_MANAGE_SELL_PRICE,
		slot0_0.GLOBAL_MANAGE_SELL_NUM
	}
end

slot0_0.IsGlobalType = function(slot0)
	return table.contains(slot0_0.GetGlobalTypes(), slot0)
end

slot0_0.GetLimitPlaceTypes = function()
	return {
		slot0_0.SHIP_PRODUCT_EXTRA,
		slot0_0.SHIP_PRODUCT_RATIO,
		slot0_0.SHIP_PRODUCT_POWER_COST
	}
end

slot0_0.IsLimitPlaceType = function(slot0)
	return table.contains(slot0_0.GetLimitPlaceTypes(), slot0)
end

slot0_0.GetLimitRestaurantTypes = function()
	return {
		slot0_0.SHIP_MANAGE_SELL_PRICE,
		slot0_0.SHIP_MANAGE_SELL_NUM,
		slot0_0.GLOBAL_MANAGE_SELL_PRICE,
		slot0_0.GLOBAL_MANAGE_SELL_NUM
	}
end

slot0_0.IsLimitRestaurantType = function(slot0)
	return table.contains(slot0_0.GetLimitRestaurantTypes(), slot0)
end

slot0_0.GetGreetingTypes = function()
	return {
		slot0_0.SHIP_POWER_RECOVER_BY_GREETING,
		slot0_0.SHIP_AWARD_BY_GREETING
	}
end

slot0_0.IsGreetingType = function(slot0)
	return table.contains(slot0_0.GetGreetingTypes(), slot0)
end

return slot0_0
