local slot0_0
slot0_0 = class("AttachmentLBCoastalGunCell", import("view.level.cell.StaticCellView"))
slot0_0.StateLive = 1
slot0_0.StateDead = 2

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0_0.Update = function(slot0_1)
	local slot1, slot4, slot7, slot2_1
	slot1 = slot0_1.info

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("landbase_" .. slot1.attachmentId)
	end

	slot2_1 = slot0_1.state

	if slot1.flag == ChapterConst.CellFlagActive and slot0_1.state ~= slot0_0.StateLive then
		local slot3_1
		slot0_1.state = slot0_0.StateLive
		slot0_1.dead = nil

		slot0_1:ClearLoader()

		slot3_1 = pg.land_based_template[slot1.attachmentId]

		assert(slot3_1, "land_based_template not exist: " .. slot1.attachmentId)

		slot4 = slot0_1:GetLoader()
		slot7 = slot0_1:GetLoader()

		slot4:RegisterInst(slot0_1.tf, slot7:GetPrefab("leveluiview/Tpl_Enemy", "Tpl_Enemy", true, function (slot0)
			setParent(slot0, slot0_1.tf)
			warning(slot0_1.tf)

			tf(slot0).anchoredPosition = Vector2(0, 10)

			slot0_1:GetLoader():RegisterInst(slot0_1.tf, slot0_1:GetLoader():GetImageSprite("enemies/" .. slot3_1.prefab, "", findTF(slot0, "icon")))
			setActive(findTF(slot0, "lv"), false)
			setActive(findTF(slot0, "titleContain/bg_boss"), false)
			setActive(findTF(slot0, "damage_count"), false)
			setActive(findTF(slot0, "fighting"), false)

			slot0_1.enemy = slot0

			slot0_1:Update()
		end))
	elseif slot1.flag == ChapterConst.CellFlagDisabled and slot0_1.state ~= slot0_0.StateDead then
		local slot3_1_1
		slot0_1.state = slot0_0.StateDead

		if not IsNil(slot0_1.enemy) then
			slot3_1_1 = slot0_1.enemy

			setActive(findTF(slot3_1_1, "lv"), true)
			setActive(findTF(slot3_1_1, "titleContain"), true)
			setActive(findTF(slot3_1_1, "damage_count"), true)
			setActive(findTF(slot3_1_1, "fighting"), true)
		end

		slot0_1.enemy = nil

		slot0_1:ClearLoader()

		slot3_1_1 = pg.land_based_template[slot1.attachmentId]

		assert(slot3_1_1, "land_based_template not exist: " .. slot1.attachmentId)

		slot4 = slot0_1:GetLoader()
		slot7 = slot0_1:GetLoader()

		slot4:RegisterInst(slot0_1.tf, slot7:GetPrefab("leveluiview/Tpl_Dead", "Tpl_Dead", true, function (slot0)
			setParent(slot0, slot0_1.tf)

			tf(slot0).anchoredPosition = Vector2(0, 10)

			slot0_1:GetLoader():RegisterInst(slot0_1.tf, slot0_1:GetLoader():GetImageSprite("enemies/" .. slot3_1_1.prefab .. "_d_blue", "", findTF(slot0, "icon")))
			setActive(findTF(slot0, "effect_not_open"), false)
			setActive(findTF(slot0, "effect_open"), false)
			setActive(findTF(slot0, "huoqiubaozha"), slot2_1 == slot0_0.StateLive)

			slot0_1.dead = slot0

			slot0_1:ResetCanvasOrder()
			slot0_1:Update()
		end))
	end

	if slot1.flag == ChapterConst.CellFlagActive and slot0_1.enemy then
		setActive(findTF(slot0_1.enemy, "effect_found"), slot1.trait == ChapterConst.TraitVirgin)

		if slot1.trait == ChapterConst.TraitVirgin then
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WEIGHANCHOR_ENEMY)
		end
	end
end

slot0_0.DestroyGO = function(slot0)
	local slot1
	if not IsNil(slot0.enemy) then
		slot1 = slot0.enemy

		setActive(findTF(slot1, "lv"), true)
		setActive(findTF(slot1, "titleContain"), true)
		setActive(findTF(slot1, "damage_count"), true)
		setActive(findTF(slot1, "fighting"), true)
	end

	slot0_0.super.DestroyGO(slot0)
end

return slot0_0
