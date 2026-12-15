local slot0_0
slot0_0 = class("IslandAchievementType")
slot0_0.ISLAND_LV = 1
slot0_0.FINISH_TYPE_TASK = 2
slot0_0.FINISH_MAIN_TASK = 3
slot0_0.FINISH_ORDER = 4
slot0_0.SHIP_LV = 5
slot0_0.SHIP_SKILL_LV = 6
slot0_0.SHIP_ATTR_LV_1 = 7
slot0_0.SHIP_ATTR_LV_2 = 8
slot0_0.SHIP_ATTR_LV_3 = 9
slot0_0.SHIP_ATTR_LV_4 = 10
slot0_0.SHIP_ATTR_LV_5 = 11
slot0_0.SHIP_ATTR_LV_6 = 12
slot0_0.LOGIN_DAYS = 13
slot0_0.SHIP_SKIN = 14
slot0_0.SHIP_DRESS_TYPE = 15
slot0_0.COMMANDER_DRESS_TYPE = 16
slot0_0.SHOP_COST_ITEM = 17
slot0_0.SHOP_BUY_ITEM = 18
slot0_0.PRODUCE_ITEM = 19
slot0_0.BUILDING_DELEGATE = 20
slot0_0.BUILDING_HAND = 21
slot0_0.OBTAIN_ITEM = 22
slot0_0.GIVE_GIFT = 23
slot0_0.SHIP_DISPATCH = 24
slot0_0.SEASON_RANK = 25
slot0_0.SEASON_NUM = 26
slot0_0.FINISH_TECH = 27
slot0_0.FINISH_TYPE_TECH = 28
slot0_0.RESTAURANT_SELL = 29
slot0_0.RESTAURANT_SALES = 30
slot0_0.RESTAURANT_OPEN = 31
slot0_0.NPC_INTERACT = 32
slot0_0.FURNITURE = 33
slot0_0.BUILDING_DELEGATE_PLUS = 34
slot0_0.SHIP_DISPATCH_PLUS = 35
slot0_0.ACTION = 36
slot0_0.TAKE_PHOTO = 37
slot0_0.DRAW_AWARD = 38

slot0_0.GetAttrTypes = function()
	return {
		slot0_0.SHIP_ATTR_LV_1,
		slot0_0.SHIP_ATTR_LV_2,
		slot0_0.SHIP_ATTR_LV_3,
		slot0_0.SHIP_ATTR_LV_4,
		slot0_0.SHIP_ATTR_LV_5,
		slot0_0.SHIP_ATTR_LV_6
	}
end

slot0_0.GetRuntimeTypes = function()
	return {
		slot0_0.ISLAND_LV,
		slot0_0.FINISH_MAIN_TASK,
		slot0_0.SHIP_LV,
		slot0_0.SHIP_SKILL_LV,
		slot0_0.SHIP_ATTR_LV_1,
		slot0_0.SHIP_ATTR_LV_2,
		slot0_0.SHIP_ATTR_LV_3,
		slot0_0.SHIP_ATTR_LV_4,
		slot0_0.SHIP_ATTR_LV_5,
		slot0_0.SHIP_ATTR_LV_6,
		slot0_0.SHIP_SKIN,
		slot0_0.SHIP_DRESS_TYPE,
		slot0_0.COMMANDER_DRESS_TYPE,
		slot0_0.SEASON_RANK,
		slot0_0.SEASON_NUM,
		slot0_0.FINISH_TECH,
		slot0_0.FINISH_TYPE_TECH,
		slot0_0.RESTAURANT_SALES,
		slot0_0.FURNITURE,
		slot0_0.ACTION
	}
end

slot0_0.GetClientTypes = function()
	return {
		slot0_0.TAKE_PHOTO
	}
end

return slot0_0
