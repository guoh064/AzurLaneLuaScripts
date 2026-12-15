local slot0_0
slot0_0 = class("CourtYardOtherPlayerShipModule", import(".CourtYardShipModule"))

slot0_0.Emit = function(slot0, slot1, ...)
	if slot1 == "TouchShip" or slot1 == "ShipAnimtionFinish" then
		slot0_0.super.Emit(slot0, slot1, ...)
	end
end

slot0_0.OnBeginDrag = function(slot0)
end

slot0_0.OnDragging = function(slot0, slot1)
end

slot0_0.OnDragEnd = function(slot0, slot1)
end

return slot0_0
