local slot0_0
slot0_0 = class("IslandDelayRecycleUnitBuilder", import(".IslandBaseBuilder"))
slot0_0.RecycleType = {
	NormalSceneItem = 1,
	ProductEffect = 2
}

slot0_0.GetModule = function(slot0, slot1, slot2)
	return IslandDelayRecycleUnit.New(slot1, slot2)
end

slot0_0.Load = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1:GetAssetPath()
	slot4 = slot1.recycleAssetType

	if slot4 == slot0_0.RecycleType.NormalSceneItem then
		slot0:GetPoolMgr():GetSceneProductItem(slot3, slot2)
	elseif slot4 == slot0_0.RecycleType.ProductEffect then
		slot0:GetPoolMgr():GetSceneProductEffect(slot3, slot2)
	end
end

slot0_0.Recycle = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1:GetAssetPath()
	slot4 = slot1.recycleAssetType

	if slot4 == IslandDelayRecycleUnitBuilder.RecycleType.NormalSceneItem then
		slot0:GetPoolMgr():ReturnSceneProductItem(slot3, slot2)
	elseif slot4 == IslandDelayRecycleUnitBuilder.RecycleType.ProductEffect then
		slot0:GetPoolMgr():ReturnSceneProductEffect(slot3, slot2)
	end
end

return slot0_0
