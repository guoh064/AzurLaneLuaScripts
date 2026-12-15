local slot0_0
slot0_0 = class("EnemyDeadCellView", import("view.level.cell.StaticCellView"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.config = nil
	slot0.chapter = nil
	slot0._live2death = nil
end

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityLittle
end

slot0_0.Update = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = slot0_1.info
	slot2_1 = slot0_1.config

	if IsNil(slot0_1.go) then
		if slot0_1.requestMain then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestMain)

			slot0_1.requestMain = nil
		end

		slot3 = slot0_1:GetLoader()
		slot0_1.requestMain = slot3:GetPrefab("leveluiview/Tpl_Dead", "Tpl_Dead", true, function (slot0)
			slot0.name = "enemy_" .. slot1_1.attachmentId
			slot0_1.go = slot0
			slot0_1.tf = tf(slot0)

			setParent(slot0, slot0_1.parent)
			slot0_1:OverrideCanvas()
			slot0_1:ResetCanvasOrder()
			setAnchoredPosition(slot0_1.tf, Vector2.zero)

			if slot2_1.icon_type == 1 then
				setAnchoredPosition(slot0_1.tf, Vector2(0, 10))
				slot0_1:GetLoader():GetImageSprite("enemies/" .. slot2_1.icon .. "_d_blue", "", tf(slot0):Find("icon"))
			end

			setActive(findTF(slot0_1.tf, "effect_not_open"), false)
			setActive(findTF(slot0_1.tf, "effect_open"), false)
			setActive(findTF(slot0_1.tf, "huoqiubaozha"), false)
			slot0_1:Update()
		end)

		return
	end

	setActive(findTF(slot0_1.tf, "huoqiubaozha"), slot0_1._live2death)
end

slot0_0.Clear = function(slot0)
	if slot0.requestMain then
		slot0:GetLoader():CancelRequest(slot0.requestMain)

		slot0.requestMain = nil
	end

	slot0._live2death = nil
	slot0.chapter = nil

	slot0_0.super.Clear(slot0)
end

return slot0_0
