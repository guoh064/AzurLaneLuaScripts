local slot0_0
slot0_0 = class("IslandDelayRecycleUnitVO", import(".IslandUnitVO"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.delayRecycleTime = slot1.delayRecycleTime
	slot0.recycleAssetType = slot1.recycleAssetType
end

return slot0_0
