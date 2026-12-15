local slot0_0
slot0_0 = class("HaloAttachmentView", import(".StaticCellView"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.line = {
		row = slot2,
		column = slot3
	}
end

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityUpperEffect
end

slot0_0.Update = function(slot0_1)
	local slot1, slot2, slot7, slot8, slot11
	slot1 = slot0_1.info
	slot2 = slot1.flag == ChapterConst.CellFlagTriggerActive and slot1.trait ~= ChapterConst.TraitLurk

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("story_" .. slot0_1.line.row .. "_" .. slot0_1.line.column .. "_" .. slot1.attachmentId .. "_upper")

		slot7 = pg.map_event_template[slot1.attachmentId].icon

		if slot7 and #slot7 > 0 then
			slot8 = slot7 .. "_1shangceng"
			slot11 = slot0_1:GetLoader()

			slot11:GetPrefab("ui/" .. slot8, slot8, true, function (slot0)
				tf(slot0):SetParent(slot0_1.tf, false)
				slot0_1:ResetCanvasOrder()
			end)
		end
	end

	setActive(slot0_1.tf, slot2)
end

return slot0_0
