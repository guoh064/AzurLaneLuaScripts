local slot0_0
slot0_0 = class("IslandVistorUnitVO", import(".IslandUnitVO"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.islandId = slot1.islandId
end

return slot0_0
