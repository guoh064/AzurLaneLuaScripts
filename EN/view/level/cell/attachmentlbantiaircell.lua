slot0 = class("AttachmentLBAntiAirCell", import("view.level.cell.StaticCellView"))

slot0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0.Update = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot1_1
	slot1_1 = slot0_1.info

	if IsNil(slot0_1.go) then
		local slot2_1
		slot0_1:PrepareBase("antiAir")

		slot2_1 = pg.land_based_template[slot1_1.attachmentId]

		assert(slot2_1, "land_based_template not exist: " .. slot1_1.attachmentId)

		slot3 = slot0_1:GetLoader()
		slot6 = slot0_1:GetLoader()

		slot3:RegisterInst(slot0_1.tf, slot6:GetPrefab("leveluiview/Tpl_AntiAirGun", "Tpl_AntiAirGun", true, function (slot0)
			setParent(slot0, slot0_1.tf)

			tf(slot0).anchoredPosition3D = Vector3(0, 10, 0)
			slot0_1.antiAirGun = slot0

			slot0_1:Update()
		end))

		slot3 = slot0_1:GetLoader()
		slot6 = slot0_1:GetLoader()

		slot3:RegisterInst(slot0_1.tf, slot6:GetPrefab("leveluiview/Tpl_AntiAirGunArea", "Tpl_AntiAirGunArea", true, function (slot0)
			local slot1, slot2, slot3, slot4
			setParent(slot0, slot0_1.grid.restrictMap)

			slot0.name = "chapter_cell_mark_" .. slot1_1.row .. "_" .. slot1_1.column .. "#AntiAirGunArea"
			slot1 = slot0_1.chapter.theme
			slot2 = slot1:GetLinePosition(slot0_1.line.row, slot0_1.line.column)
			slot3 = slot0_1.grid.restrictMap.anchoredPosition
			tf(slot0).anchoredPosition = Vector2(slot2.x - slot3.x, slot2.y - slot3.y)
			slot4 = slot2_1.function_args[1]
			tf(slot0).sizeDelta = Vector2((slot4 * 2 + 1) * slot1.cellSize.x + slot4 * 2 * slot1.cellSpace.x, (slot4 * 2 + 1) * slot1.cellSize.y + slot4 * 2 * slot1.cellSpace.y)
		end))
	end

	if slot0_1.antiAirGun and slot1_1.flag ~= ChapterConst.CellFlagDisabled then
		slot2 = math.ceil(slot1_1.data / 2)
		slot3 = pg.land_based_template[slot1_1.attachmentId]

		assert(slot3, "land_based_template not exist: " .. slot1_1.attachmentId)

		slot4 = slot3.function_args[2]
		slot5 = slot0_1.chapter:getRoundNum()

		setActive(tf(slot0_1.antiAirGun):Find("text"), slot5 < slot2)

		tf(slot0_1.antiAirGun):Find("Slider"):GetComponent(typeof(Slider)).value = math.max(slot5 - slot2 + slot4, 0) / slot4
	end

	setActive(slot0_1.tf, slot1_1.flag ~= ChapterConst.CellFlagDisabled)
end

return slot0
