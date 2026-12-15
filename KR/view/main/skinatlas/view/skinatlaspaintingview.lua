local slot0_0
slot0_0 = class("SkinAtlasPaintingView")

slot0_0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.parentTF = slot0._tf.parent
	slot0.hideGos = {
		slot0.parentTF:Find("main/right"),
		slot0.parentTF:Find("main/left")
	}
	slot0.zoom = GetOrAddComponent(slot0.parentTF, typeof(PinchZoom))
	slot0.event = GetOrAddComponent(slot0.parentTF, typeof(EventTriggerListener))
	slot0.zoom.enabled = false
	slot0.event.enabled = false
	slot0.lpos = slot0._tf.localPosition
	slot0.scale = slot0._tf.localScale
	slot0.isEnter = false
end

slot0_0.IsEnter = function(slot0)
	return slot0.isEnter
end

slot0_0.Enter = function(slot0)
	slot0.isEnter = true

	slot0:ShowOrHideGo(false)
	slot0:EnableDragAndZoom()
end

slot0_0.ShowOrHideGo = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.hideGos) do
		setActive(slot6, slot1)
	end
end

slot0_0.EnableDragAndZoom = function(slot0_1)
	local slot3, slot1_1, slot2_1, slot4_1
	slot0_1.isEnableDrag = true
	slot1_1 = slot0_1.parentTF.gameObject
	slot2_1 = slot0_1.zoom
	slot3 = slot0_1.event
	slot4_1 = Vector3(0, 0, 0)

	slot3:AddBeginDragFunc(function (slot0, slot1)
		if Application.isEditor and Input.GetMouseButton(2) then
			return
		end

		if slot2_1.processing then
			return
		end

		setButtonEnabled(slot1_1, false)

		if Input.touchCount > 1 then
			return
		end

		slot4_1 = slot0_1._tf.localPosition - slot0_0.Screen2Local(slot1_1.transform.parent, slot1.position)
	end)
	slot3:AddDragFunc(function (slot0, slot1)
		local slot2, slot3, slot4
		if Application.isEditor and Input.GetMouseButton(2) then
			return
		end

		if slot2_1.processing then
			return
		end

		if Input.touchCount > 1 then
			return
		end

		slot2 = slot0_0.Screen2Local(slot1_1.transform.parent, slot1.position)
		slot3 = slot0_1._tf
		slot4 = slot0_1:IslimitYPos() and Vector3(slot2.x, slot1_1.transform.localPosition.y, 0) + Vector3(slot4_1.x, 0, 0)
		slot3.localPosition = slot4 or Vector3(slot2.x, slot2.y, 0) + slot4_1
	end)
	slot3:AddDragEndFunc(function ()
		setButtonEnabled(slot1_1, true)
	end)

	if not slot0_1:IslimitYPos() then
		slot2_1.enabled = true
	end

	slot3.enabled = true
	Input.multiTouchEnabled = true
end

slot0_0.IslimitYPos = function(slot0)
	return false
end

slot0_0.Exit = function(slot0)
	if slot0.isEnter then
		slot0.isEnter = false

		slot0:ShowOrHideGo(true)
		slot0:DisableDragAndZoom()

		slot0._tf.localPosition = slot0.lpos
		slot0._tf.localScale = slot0.scale
	end
end

slot0_0.DisableDragAndZoom = function(slot0)
	if slot0.isEnableDrag then
		slot1 = slot0.event

		ClearEventTrigger(slot1)

		slot1.enabled = false
		slot0.zoom.enabled = false
		slot0.isEnableDrag = false
	end
end

slot0_0.Dispose = function(slot0)
	if slot0.isEnter then
		slot0:Exit()
	end
end

slot0_0.Screen2Local = function(slot0, slot1)
	slot4 = LuaHelper.ScreenToLocal(slot0:GetComponent("RectTransform"), slot1, GameObject.Find("UICamera"):GetComponent("Camera"))

	return Vector3(slot4.x, slot4.y, 0)
end

return slot0_0
