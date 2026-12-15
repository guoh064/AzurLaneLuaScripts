local slot0_0
slot0_0 = class("AttachmentSupplyCell", import("view.level.cell.StaticCellView"))

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0_0.Update = function(slot0_1)
	local slot1, slot2, slot5
	slot1 = slot0_1.info

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("supply")

		slot2 = slot0_1:GetLoader()
		slot5 = slot0_1:GetLoader()

		slot2:RegisterInst(slot0_1.tf, slot5:GetPrefab("leveluiview/tpl_supply", "", true, function (slot0)
			setParent(slot0, slot0_1.tf)

			tf(slot0).anchoredPosition3D = Vector3(0, 30, 0)
			slot0_1.attachTw = LeanTween.moveY(tf(slot0), 40, 1.5):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId
			slot0_1.supply = slot0

			slot0_1:Update()
		end))
	end

	if slot0_1.supply then
		setActive(findTF(slot0_1.supply, "normal"), slot1.attachmentId > 0)
		setActive(findTF(slot0_1.supply, "empty"), false)
	end

	setActive(slot0_1.tf, slot1.flag == ChapterConst.CellFlagActive)
end

slot0_0.RemoveTween = function(slot0)
	if slot0.attachTw then
		LeanTween.cancel(slot0.attachTw)
	end

	slot0.attachTw = nil
end

slot0_0.Clear = function(slot0)
	slot0:RemoveTween()
	slot0_0.super.Clear(slot0)
end

return slot0_0
