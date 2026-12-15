local slot0, slot1_0
slot0 = class("CourtYardPedestalRoad", import(".CourtYardPedestalStructure"))
slot1_0 = {
	-920,
	-1080,
	-1230,
	-1230
}

slot0.GetAssetPath = function(slot0)
	return "furnitrues/base/road_" .. slot0.level
end

slot0.OnLoaded = function(slot0_1, slot1)
	local slot4
	setAnchoredPosition(slot1, Vector3(0, slot1_0[slot0_1.level], 0))

	if slot0_1.level ~= 4 then
		slot4 = slot1.transform

		onButton(slot0_1, slot4:Find("warn"), function ()
			if CourtYardConst.MAX_STOREY_LEVEL + 1 == slot0_1.level then
				return
			end

			if slot0_1:IsEditModeOrIsVisit() then
				return
			end

			slot0_1.parent.msgBox:ExecuteAction("Show")
		end, SFX_PANEL)
		onButton(slot0_1, slot1, function ()
			if CourtYardConst.MAX_STOREY_LEVEL + 1 == slot0_1.level then
				return
			end

			if slot0_1:IsEditModeOrIsVisit() then
				return
			end

			slot0_1.parent.msgBox:ExecuteAction("Show")
		end, SFX_PANEL)
	end

	tf(slot1):SetSiblingIndex(0)
end

slot0.GetParent = function(slot0)
	return slot0.parent._tf:Find("base")
end

return slot0
