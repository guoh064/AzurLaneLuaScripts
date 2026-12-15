local slot0_0
slot0_0 = class("IslandCollectSlotUnitVO", import(".IslandUnitVO"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.isSelfIsland = slot1.isSelfIsland
	slot0.slotId = slot1.slotId

	slot0:BindSlotData()
end

slot0_0.BindSlotData = function(slot0)
	slot0.slotData = slot0:HandCollectSlotData()
end

slot0_0.HandCollectSlotData = function(slot0)
	local slot1, slot3, slot4
	slot1 = nil
	slot1 = (not slot0.isSelfIsland or getProxy(IslandProxy):GetIsland():GetBuildingAgency()) and getProxy(IslandProxy):GetSharedIsland():GetBuildingAgency()
	slot3 = slot1:GetBuilding(pg.island_production_slot[slot0.slotId].place)

	if not slot3 then
		return nil
	end

	slot4 = slot3:GetCollectSlotData(slot0.slotId)

	if slot4 then
		return slot4
	end
end

return slot0_0
