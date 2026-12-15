local slot0_0
slot0_0 = class("IslandActivitySpecialOrderS2Page", import(".IslandActivitySpecialOrderPage"))

slot0_0.getTabTipMapList = function(slot0)
	return {
		{
			"island_spoperation_btn_2602_2",
			"island_spoperation_tip_2602_3"
		},
		{
			"island_spoperation_btn_2602_1",
			"island_spoperation_tip_2602_2"
		},
		{
			"island_spoperation_btn_2602_3",
			"island_spoperation_tip_2602_1"
		}
	}
end

slot0_0.getItemTipPrefix = function(slot0)
	return "island_spoperation_item_2602_"
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	setActive(slot0.rtTitle:Find("level"), false)
end

return slot0_0
