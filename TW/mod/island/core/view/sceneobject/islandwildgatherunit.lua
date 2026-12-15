local slot0_0
slot0_0 = class("IslandWildGatherUnit", import(".IslandSceneUnit"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)
end

slot0_0.GetHudInfo = function(slot0)
	local slot1
	slot1 = {
		needShowHud = true
	}

	if slot0.data.gatherType == IslandConst.UNIT_TYPE_ITEM_GATHER_ITEM then
		slot2 = pg.island_wild_gather[slot0.data.gatherData.configId]
		slot1.name = slot2.name
		slot1.itemIcon = "island/" .. slot2.icon
	else
		slot2 = pg.island_collect_fragment[slot0.data.gatherData.configId]
		slot1.name = slot2.name
		slot1.itemIcon = "island/" .. slot2.icon
	end

	return slot1
end

slot0_0.StartGather = function(slot0, slot1)
	local slot2
	slot2 = slot0.data:GetGatherData()

	if not slot2 then
		return
	end

	if slot0.data.gatherType == IslandConst.UNIT_TYPE_ITEM_GATHER_ITEM then
		slot2:StartGaher(slot0.id, slot1)
	else
		slot2:StartCollect(slot0.id, slot1)
	end
end

slot0_0.StartGaherSign = function(slot0, slot1)
	local slot2
	slot2 = slot0.data:GetGatherData()

	if not slot2 then
		return
	end

	if slot0.data.gatherType == IslandConst.UNIT_TYPE_ITEM_GATHER_ITEM then
		slot2:StartGaherSign(slot0.id, slot1)
	else
		slot2:StartCollectSign(slot0.id, slot1)
	end
end

slot0_0.CheckGatherCanSign = function(slot0)
	local slot1
	slot1 = slot0.data:GetGatherData()

	if not slot1 then
		return false
	end

	if slot0.data.gatherType == IslandConst.UNIT_TYPE_ITEM_GATHER_ITEM then
		return slot1:CheckGatherCanSign()
	else
		return slot1:StartCollectSign()
	end
end

return slot0_0
