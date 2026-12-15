slot0 = class("AttachmentLBHarborCell", import("view.level.cell.StaticCellView"))

slot0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0.Update = function(slot0_1)
	local slot1, slot2, slot5
	slot1 = slot0_1.info

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("box_gangkou")

		slot2 = slot0_1:GetLoader()
		slot5 = slot0_1:GetLoader()

		slot2:RegisterInst(slot0_1.tf, slot5:GetPrefab("leveluiview/Tpl_Box", "Tpl_Box", true, function (slot0_2)
			setParent(slot0_2, slot0_1.tf)

			tf(slot0_2).anchoredPosition3D = Vector3(0, 30, 0)

			slot0_1:GetLoader():RegisterInst(slot0_1.tf, slot0_1:GetLoader():GetPrefab("boxprefab/gangkou", "gangkou", true, function (slot0)
				tf(slot0):SetParent(tf(slot0_2):Find("icon"), false)
			end))

			slot0_1.box = slot0_2

			slot0_1:Update()
		end))
	end

	if slot0_1.box then
		setActive(findTF(slot0_1.box, "effect_found"), slot1.trait == ChapterConst.TraitVirgin)

		if slot1.trait == ChapterConst.TraitVirgin then
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WEIGHANCHOR_ENEMY)
		end
	end

	setActive(slot0_1.tf, slot1.flag == ChapterConst.CellFlagActive)
end

return slot0
