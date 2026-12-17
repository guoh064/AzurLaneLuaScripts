local slot0_0
slot0_0 = class("MapEventStoryTriggerCellView", import(".StaticCellView"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.chapter = nil
	slot0.triggerUpper = nil
end

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0_0.Update = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot7, slot4_1
	slot1 = slot0_1.info
	slot2 = slot1.flag == ChapterConst.CellFlagTriggerActive and slot1.trait ~= ChapterConst.TraitLurk

	if IsNil(slot0_1.go) then
		slot3 = slot1.row
		slot4_1 = slot1.column

		slot0_1:PrepareBase("story_" .. slot3 .. "_" .. slot4_1 .. "_" .. slot1.attachmentId)

		slot7 = pg.map_event_template[slot1.attachmentId].icon

		if IsNil(slot0_1.triggerUpper) and slot7 and #slot7 > 0 and checkABExist("ui/" .. slot7 .. "_1shangceng") then
			slot0_1.triggerUpper = HaloAttachmentView.New(slot0_1.parent, slot3, slot4_1)
		end
	end

	slot4_1 = pg.map_event_template[slot1.attachmentId].icon
	slot4_1 = ItemCell.TransformItemAsset(slot0_1.chapter, slot4_1 and #slot4_1 > 0 and slot4_1 .. "_1" or nil)

	if slot0_1.assetName ~= slot4_1 then
		if slot0_1.requestItemAsset then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestItemAsset)

			slot0_1.requestItemAsset = nil
		end

		if slot4_1 == nil then
			slot0_1.assetName = slot4_1
		else
			slot5 = slot0_1:GetLoader()
			slot0_1.requestItemAsset = slot5:GetPrefab("ui/" .. slot4_1, slot4_1, true, function (slot0)
				setParent(slot0, slot0_1.tf)
				slot0_1:ResetCanvasOrder()

				slot0_1.assetName = slot4_1
			end)
		end
	end

	setActive(slot0_1.tf, slot2)

	if slot0_1.triggerUpper then
		slot0_1.triggerUpper.info = slot0_1.info

		slot0_1.triggerUpper:Update()
	end
end

slot0_0.DestroyGO = function(slot0)
	if slot0.requestItemAsset then
		slot0:GetLoader():CancelRequest(slot0.requestItemAsset)

		slot0.requestItemAsset = nil
	end

	if slot0.triggerUpper then
		slot0.triggerUpper:Clear()
	end

	slot0.triggerUpper = nil

	slot0_0.super.DestroyGO(slot0)
end

return slot0_0
