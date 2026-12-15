local slot1_0
slot1_0 = class("OniCellView", import(".DynamicCellView"))

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)

	slot0.tfShadow = slot0.tf:Find("shadow")
	slot0.tfIcon = slot0.tf:Find("ship/icon")
end

slot1_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityLittle
end

slot1_0.SetActive = function(slot0, slot1)
	SetActive(slot0.tf, slot1)
end

slot1_0.UpdateChampionCell = function(slot0, slot1, slot2_1, slot3)
	local slot5_1
	slot5_1 = 1

	_.each(slot1.fleets, function (slot0)
		if slot2_1:inAlertRange(slot0.line.row, slot0.line.column) then
			slot5_1 = slot5_1 + 1
		end
	end)
	GetImageSpriteFromAtlasAsync("enemies/sp_" .. slot5_1, "", slot0.tfIcon, true)

	slot0.tfShadow.localEulerAngles = Vector3(slot1.theme.angle, 0, 0)

	slot0:RefreshLinePosition(slot1, slot2_1)
	slot0:SetActive(slot2_1.trait ~= ChapterConst.TraitLurk and slot1:getChampionVisibility(slot2_1) and not slot1:existFleet(FleetType.Transport, slot2_1.row, slot2_1.column))
	existCall(slot3)
end

return slot1_0
