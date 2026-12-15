local slot0_0
slot0_0 = class("CourtYardFurniturePlaceableArea", import("...map.CourtYardPlaceableArea"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0.furniture = slot2

	slot0_0.super.Ctor(slot0, slot1, slot3)
end

slot0_0.LegalPosition = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.furniture:GetCanputonPosition()

	return slot0_0.super.IsEmptyPosition(slot0, slot1) and table.contains(slot3, slot1)
end

slot0_0.AreaWithInfo = function(slot0_1, slot1, slot2, slot3_1, slot4_1)
	return _.map(slot1:GetAreaByPosition(slot2), function (slot0)
		return {
			flag = (slot4_1 or slot0_1:LegalPosition(slot0)) and 3 or 2,
			position = slot0,
			offset = slot3_1
		}
	end)
end

return slot0_0
