local slot0_0
slot0_0 = class("CourtYardVisitorShip", import(".CourtYardShip"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.name = slot2.name
	slot0.inimacy = 0
	slot0.coin = 0
end

slot0_0.GetName = function(slot0)
	return slot0.name
end

slot0_0.GetShipType = function(slot0)
	return CourtYardConst.SHIP_TYPE_OTHER
end

return slot0_0
