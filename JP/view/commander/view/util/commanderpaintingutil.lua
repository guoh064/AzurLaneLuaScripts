slot0 = class("CommanderPaintingUtil")

slot0.Ctor = function(slot0, slot1)
	slot0.rect = slot1.parent.rect
	slot2 = slot1.parent.parent:Find("background")
	slot0._tf = slot1
	slot0.zoomDelegate = GetOrAddComponent(slot1, "MultiTouchZoom")
	slot0.dragDelegate = GetOrAddComponent(slot1, "EventTriggerListener")
	slot0.initPosition = slot0._tf.localPosition
end

slot0.Fold = function(slot0_1)
	local slot1, slot3, slot4, slot15, slot2_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1
	slot0_1.zoomDelegate:SetZoomTarget(slot0_1._tf)

	slot0_1.zoomDelegate.enabled = true
	slot0_1.dragDelegate.enabled = true

	LeanTween.move(rtf(slot0_1._tf), Vector3.zero, 0.5)

	slot1 = slot0_1._tf:Find("fitter"):GetChild(0)

	if slot1 then
		slot1:GetComponent(typeof(Image)).raycastTarget = true
	end

	slot2_1 = slot0_1._tf
	slot3 = slot2_1.anchoredPosition.x
	slot4 = slot2_1.anchoredPosition.y
	slot7_1 = slot0_1.rect.width / UnityEngine.Screen.width
	slot8_1 = slot0_1.rect.height / UnityEngine.Screen.height
	slot9_1 = slot2_1.rect.width / 2
	slot10_1 = slot2_1.rect.height / 2
	slot11_1, slot12_1 = nil
	slot13_1 = true
	slot14_1 = false
	slot15 = slot0_1.dragDelegate

	slot15:AddPointDownFunc(function (slot0)
		if Input.touchCount == 1 or IsUnityEditor then
			slot14_1 = true
			slot13_1 = true
		elseif Input.touchCount >= 2 then
			slot13_1 = false
			slot14_1 = false
		end
	end)

	slot15 = slot0_1.dragDelegate

	slot15:AddPointUpFunc(function (slot0)
		if Input.touchCount <= 2 then
			slot13_1 = true
		end
	end)

	slot15 = slot0_1.dragDelegate

	slot15:AddBeginDragFunc(function (slot0, slot1)
		slot14_1 = false
		slot11_1 = slot1.position.x * slot7_1 - slot9_1 - slot2_1.localPosition.x
		slot12_1 = slot1.position.y * slot8_1 - slot10_1 - slot2_1.localPosition.y
	end)

	slot15 = slot0_1.dragDelegate

	slot15:AddDragFunc(function (slot0, slot1)
		local slot2
		if slot13_1 then
			slot2 = slot0_1._tf.localPosition
			slot0_1._tf.localPosition = Vector3(slot1.position.x * slot7_1 - slot9_1 - slot11_1, slot1.position.y * slot8_1 - slot10_1 - slot12_1, -22)
		end
	end)
end

slot0.UnFold = function(slot0)
	local slot1
	LeanTween.move(rtf(slot0._tf), slot0.initPosition, 0.5)

	slot0.zoomDelegate.enabled = false
	slot0.dragDelegate.enabled = false

	slot0.dragDelegate:AddPointDownFunc(nil)
	slot0.dragDelegate:AddPointUpFunc(nil)
	slot0.dragDelegate:AddBeginDragFunc(nil)
	slot0.dragDelegate:AddDragFunc(nil)

	slot1 = slot0._tf:Find("fitter"):GetChild(0)

	if slot1 then
		slot1:GetComponent(typeof(Image)).raycastTarget = false
	end
end

slot0.Dispose = function(slot0)
	slot0:UnFold()
end

return slot0
