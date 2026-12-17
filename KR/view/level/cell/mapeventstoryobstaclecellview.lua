slot0 = class("MapEventStoryObstacleCellView", import("view.level.cell.StaticCellView"))

slot0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0.Update = function(slot0_1)
	local slot1, slot4, slot5, slot6, slot7, slot8, slot3_1
	slot1 = slot0_1.info

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("story_" .. slot1.row .. "_" .. slot1.column .. "_" .. slot1.attachmentId)
	end

	slot3_1 = pg.map_event_template[slot1.attachmentId].icon
	slot3_1 = ItemCell.TransformItemAsset(slot0_1.chapter, slot3_1 and #slot3_1 > 0 and slot3_1 .. "_2" or nil)

	if slot0_1.assetName ~= slot3_1 then
		if slot0_1.requestItemAsset then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestItemAsset)

			slot0_1.requestItemAsset = nil
		end

		if slot3_1 == nil then
			slot0_1.assetName = slot3_1
		else
			slot4 = slot0_1:GetLoader()
			slot0_1.requestItemAsset = slot4:GetPrefab("ui/" .. slot3_1, slot3_1, true, function (slot0)
				setParent(slot0, slot0_1.tf)
				slot0_1:ResetCanvasOrder()

				slot0_1.assetName = slot3_1
			end)
		end
	end

	slot4 = slot1.flag == ChapterConst.CellFlagTriggerActive
	slot5 = pg.map_event_template[slot1.attachmentId]

	if not slot4 and slot5 and slot5.animation and not slot0_1.disappearAnim then
		slot6 = slot5.animation

		if slot6 and #slot6 > 0 then
			if slot0_1.requestDisapperAnim then
				slot0_1:GetLoader():CancelRequest(slot0_1.requestDisapperAnim)

				slot0_1.requestDisapperAnim = nil
			end

			slot7 = slot0_1:GetLoader()
			slot8 = slot7
			slot0_1.requestDisapperAnim = slot7.GetPrefab(slot8, "ui/" .. slot6, slot6, true, function (slot0)
				local slot1
				setParent(slot0.transform, slot0_1.tf, false)
				slot0_1:ResetCanvasOrder()

				slot1 = slot0:GetComponent(typeof(ParticleSystemEvent))

				if not IsNil(slot1) then
					slot1:SetEndEvent(function ()
						if slot0_1.requestDisapperAnim then
							slot0_1:GetLoader():CancelRequest(slot0_1.requestDisapperAnim)

							slot0_1.requestDisapperAnim = nil
						end

						slot0_1.playingAnim = false

						slot0_1:Update()
					end)
				end
			end)
			slot0_1.disappearAnim = true
			slot0_1.playingAnim = true
		end
	end

	setActive(slot0_1.tf, slot4 or slot0_1.playingAnim)
end

return slot0
