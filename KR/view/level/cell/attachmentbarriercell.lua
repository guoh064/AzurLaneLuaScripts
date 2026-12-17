slot0 = class("AttachmentBarrierCell", import("view.level.cell.StaticCellView"))

slot0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0.Update = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.info

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("zulanwangheng")

		slot2 = slot0_1:GetLoader()

		slot2:GetPrefab("chapter/zulanwangheng", "zulanwangheng", true, function (slot0)
			setParent(slot0, slot0_1.tf)
			setActive(slot0, true)

			slot0_1.barrier = slot0

			slot0_1:Update()
		end)
	end

	setActive(slot0_1.tf, slot1.flag == ChapterConst.CellFlagActive)
end

return slot0
