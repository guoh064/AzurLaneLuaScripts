slot0 = class("AttachmentLBDockCell", import("view.level.cell.StaticCellView"))

slot0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0.Update = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot7
	slot1 = slot0_1.info

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("dock")

		slot2 = slot0_1:GetLoader()
		slot5 = slot0_1:GetLoader()

		slot2:RegisterInst(slot0_1.tf, slot5:GetPrefab("leveluiview/Tpl_Dockyard", "Tpl_Dockyard", true, function (slot0)
			setParent(slot0, slot0_1.tf)

			tf(slot0).anchoredPosition3D = Vector3(0, 10, 0)
			slot0_1.dock = tf(slot0)

			slot0_1:Update()
		end))
	end

	if slot0_1.dock then
		slot2 = pg.land_based_template[slot1.attachmentId]

		assert(slot2, "land_based_template not exist: " .. slot1.attachmentId)

		slot3 = slot0_1.chapter:getRoundNum()
		slot5 = math.ceil(slot1.data / 2)

		setActive(slot0_1.dock:Find("text"), slot3 < slot5)

		slot7 = slot2.function_args[2]
		slot0_1.dock:Find("Slider"):GetComponent(typeof(Slider)).value = math.max(slot3 - slot5 + slot7, 0) / slot7
	end

	setActive(slot0_1.tf, slot1.flag == ChapterConst.CellFlagActive)
end

return slot0
