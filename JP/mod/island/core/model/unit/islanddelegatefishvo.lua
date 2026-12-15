local slot0_0
slot0_0 = class("IslandDelegateFishVO", import(".IslandUnitVO"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.speed = slot1.speed
end

return slot0_0
