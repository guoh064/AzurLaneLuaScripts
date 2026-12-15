local slot0_0
slot0_0 = {
	PAGE = {
		EQUIPMENT = 2,
		DETAIL = 1,
		INTENSIFY = 3,
		CORE = 7,
		UPGRADE = 4,
		REMOULD = 6,
		FASHION = 5
	},
	currentPage = nil
}
slot0_0.SUB_VIEW_PAGE = {
	slot0_0.PAGE.DETAIL,
	slot0_0.PAGE.EQUIPMENT,
	slot0_0.PAGE.INTENSIFY,
	slot0_0.PAGE.UPGRADE,
	slot0_0.PAGE.FASHION
}
slot0_0.SUB_LAYER_PAGE = {
	slot0_0.PAGE.REMOULD,
	slot0_0.PAGE.CORE
}

slot0_0.IsSubLayerPage = function(slot0)
	return table.contains(slot0_0.SUB_LAYER_PAGE, slot0)
end

slot0_0.SWITCH_TO_PAGE = "ShipViewConst.switch_to_page"
slot0_0.LOAD_PAINTING = "ShipViewConst.load_painting"
slot0_0.LOAD_PAINTING_BG = "ShipViewConst.load_painting_bg"
slot0_0.HIDE_SHIP_WORD = "ShipViewConst.hide_ship_word"
slot0_0.SET_CLICK_ENABLE = "ShipViewConst.set_click_enable"
slot0_0.SHOW_CUSTOM_MSG = "ShipViewConst.show_custom_msg"
slot0_0.HIDE_CUSTOM_MSG = "ShipViewConst.hide_custom_msg"
slot0_0.DISPLAY_HUNTING_RANGE = "ShipViewConst.display_hunting_range"
slot0_0.PAINT_VIEW = "ShipViewConst.paint_view"
slot0_0.SHOW_EXP_ITEM_USAGE = "ShipViewConst.SHOW_EXP_ITEM_USAGE"

return slot0_0
