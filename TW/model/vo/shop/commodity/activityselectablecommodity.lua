slot0 = class("ActivitySelectableCommodity", import(".ActivityCommodity"))

slot0.Selectable = function(slot0)
	local slot1, slot2
	slot2 = slot0
	slot1 = slot0.getConfig(slot2, "commodity_id_list")

	return slot1 and slot1 ~= "" and #slot1 > 0
end

slot0.GetFirstDropId = function(slot0)
	return slot0:getConfig("commodity_id_list")
end

return slot0
