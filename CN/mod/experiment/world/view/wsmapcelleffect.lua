local slot0_0
slot0_0 = class("WSMapCellEffect", import(".WSMapEffect"))
slot0_0.Fields = {
	cell = "table",
	theme = "table"
}
slot0_0.Listeners = {
	onUpdate = "Update"
}

slot0_0.GetName = function(slot0, slot1)
	return "cell_effect_" .. slot0 .. "_" .. slot1
end

slot0_0.Setup = function(slot0_1, slot1, slot2)
	assert(slot0_1.cell == nil)

	slot0_1.cell = slot1

	slot0_1.cell:AddListener(WorldMapCell.EventUpdateInFov, slot0_1.onUpdate)
	slot0_1.cell:AddListener(WorldMapCell.EventUpdateDiscovered, slot0_1.onUpdate)
	slot0_1.cell:AddListener(WorldMapCell.EventUpdateFog, slot0_1.onUpdate)

	slot0_1.theme = slot2

	slot0_0.super.Setup(slot0_1, WorldConst.GetTerrainEffectRes(slot0_1.cell:GetTerrain(), slot0_1.cell.terrainDir, slot0_1.cell.terrainStrong))
	slot0_1:Load(function ()
		local slot0, slot1
		slot0 = slot0_1.cell
		slot1 = slot0:GetTerrain()

		if slot1 == WorldMapCell.TerrainStream then
			slot0_1:SetModelOrder(WorldConst.LOEffectB, slot0.row)
		elseif slot1 == WorldMapCell.TerrainWind then
			slot0_1:SetModelOrder(WorldConst.LOEffectC, slot0.row)
			setActive(slot0_1.model:GetChild(0):Find("Xyz/Arrow"), slot0.terrainStrong > 0)
			slot0_1:UpdateModelScale(WorldConst.GetWindScale(slot0.terrainStrong))
		elseif slot1 == WorldMapCell.TerrainIce then
			slot0_1:SetModelOrder(WorldConst.LOEffectA, slot0.row)
		elseif slot1 == WorldMapCell.TerrainPoison then
			slot0_1:SetModelOrder(WorldConst.LOEffectA, slot0.row)
		end

		slot0_1:Init()
	end)
end

slot0_0.Dispose = function(slot0)
	slot0.cell:RemoveListener(WorldMapCell.EventUpdateInFov, slot0.onUpdate)
	slot0.cell:RemoveListener(WorldMapCell.EventUpdateDiscovered, slot0.onUpdate)
	slot0.cell:RemoveListener(WorldMapCell.EventUpdateFog, slot0.onUpdate)
	slot0_0.super.Dispose(slot0)
end

slot0_0.Init = function(slot0)
	local slot1, slot2
	slot1 = slot0.cell
	slot2 = slot0.transform
	slot2.name = slot0_0.GetName(slot1.row, slot1.column)
	slot2.anchoredPosition3D = slot0.theme:GetLinePosition(slot1.row, slot1.column)

	slot0:Update()
end

slot0_0.Update = function(slot0, slot1)
	local slot2
	slot2 = slot0.cell

	if slot1 == nil or slot1 == WorldMapCell.EventUpdateInFov or slot1 == WorldMapCell.EventUpdateFog then
		setActive(slot0.transform, slot2:GetInFOV() and not slot2:InFog())
	end
end

return slot0_0
