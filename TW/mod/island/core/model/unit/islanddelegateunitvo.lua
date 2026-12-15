local slot0_0
slot0_0 = class("IslandDelegateUnitVO", import(".IslandUnitVO"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.isChicken = slot1.isChicken
end

return slot0_0
