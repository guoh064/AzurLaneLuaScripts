local slot0_0
slot0_0 = class("IslandGatherUnitVO", import(".IslandUnitVO"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.nowIslandId = slot0.index
	slot0.gatherType = slot0:GetType()

	slot0:BindGatherData()
end

slot0_0.BindGatherData = function(slot0)
	local slot2, slot3
	slot1 = slot0.nowIslandId == getProxy(IslandProxy):GetIsland().id
	slot2 = slot1 and getProxy(IslandProxy):GetIsland()
	slot2 = slot2 or getProxy(IslandProxy):GetSharedIsland()
	slot3 = slot2:GetWildCollectAgency()

	if slot0.gatherType == IslandConst.UNIT_TYPE_ITEM_GATHER_ITEM then
		slot0.gatherData = slot3:GetGatherDataByUnitId(slot0.id)
	else
		slot0.gatherData = slot3:GetCollectDataByUnitId(slot0.id)
	end
end

slot0_0.GetGatherData = function(slot0)
	return slot0.gatherData
end

return slot0_0
