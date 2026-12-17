local slot0_0
slot0_0 = class("AttachmentTransportTargetCell", import("view.level.cell.StaticCellView"))

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0_0.Update = function(slot0_1)
	local slot1, slot2, slot5
	slot1 = slot0_1.info

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("transport_target")

		slot2 = slot0_1:GetLoader()
		slot5 = slot0_1:GetLoader()

		slot2:RegisterInst(slot0_1.tf, slot5:GetPrefab("leveluiview/Tpl_TransportTarget", "Tpl_TransportTarget", true, function (slot0)
			setParent(slot0, slot0_1.tf)

			tf(slot0).anchoredPosition3D = Vector3.zero
			slot0_1.attachTw = LeanTween.moveY(tf(slot0), 10, 1.5):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId

			slot0_1:ResetCanvasOrder()
			slot0_1:Update()
		end))
	end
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
