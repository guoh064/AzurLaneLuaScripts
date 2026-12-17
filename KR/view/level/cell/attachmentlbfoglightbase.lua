local slot0_0
slot0_0 = class("AttachmentLBFogLightBase", import("view.level.cell.StaticCellView"))
slot0_0.StateLive = 1
slot0_0.StateDead = 2

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0_0.Update = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot7
	slot1 = slot0_1.info

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("landbase_" .. slot1.attachmentId)
	end

	slot2 = slot0_1.state

	if slot1.flag == ChapterConst.CellFlagActive and slot0_1.state ~= slot0_0.StateLive then
		slot0_1.state = slot0_0.StateLive
		slot0_1.dead = nil

		slot0_1:ClearLoader()

		slot3 = pg.land_based_template[slot1.attachmentId]

		assert(slot3, "land_based_template not exist: " .. slot1.attachmentId)

		slot4 = slot0_1:GetLoader()
		slot7 = slot0_1:GetLoader()

		slot4:RegisterInst(slot0_1.tf, slot7:GetPrefab("chapter/" .. slot3.prefab, "", true, function (slot0)
			setParent(slot0, slot0_1.tf)

			slot0_1.enemy = slot0

			slot0_1:ResetCanvasOrder()
			slot0_1:Update()
		end))
	elseif slot1.flag == ChapterConst.CellFlagDisabled and slot0_1.state ~= slot0_0.StateDead then
		slot0_1.state = slot0_0.StateDead
		slot0_1.enemy = nil

		slot0_1:ClearLoader()

		slot3 = pg.land_based_template[slot1.attachmentId]

		assert(slot3, "land_based_template not exist: " .. slot1.attachmentId)

		slot4 = slot0_1:GetLoader()
		slot7 = slot0_1:GetLoader()

		slot4:RegisterInst(slot0_1.tf, slot7:GetPrefab("chapter/" .. slot3.prefab .. "_d_blue", "", true, function (slot0)
			setParent(slot0, slot0_1.tf)

			slot0_1.dead = slot0

			slot0_1:ResetCanvasOrder()
			slot0_1:Update()
		end))
	end
end

return slot0_0
