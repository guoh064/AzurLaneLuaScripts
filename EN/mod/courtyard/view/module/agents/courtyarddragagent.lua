local slot0_0
slot0_0 = class("CourtYardDragAgent", import(".CourtYardAgent"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.rect = slot2
	slot0.trigger = GetOrAddComponent(slot0._tf, "EventTriggerListener")
	slot0.dragging = false

	slot0:RegisterEvent()
end

slot0_0.Enable = function(slot0, slot1)
	slot0.trigger.enabled = slot1
end

slot0_0.RegisterEvent = function(slot0_1)
	local slot1
	slot1 = slot0_1.trigger

	slot1:AddBeginDragFunc(function (slot0, slot1)
		if not slot0_1:CanDrag(slot0) then
			return
		end

		slot0_1.dragging = true

		slot0_1:OnBeginDrag()
	end)

	slot1 = slot0_1.trigger

	slot1:AddDragFunc(function (slot0, slot1)
		if slot0_1.dragging and slot0_1._go == slot0 then
			slot0_1:OnDragging(CourtYardCalcUtil.Local2Map(CourtYardCalcUtil.Screen2Local(slot0_1.rect, slot1.position)))
		end
	end)

	slot1 = slot0_1.trigger

	slot1:AddDragEndFunc(function (slot0, slot1)
		if slot0_1.dragging and slot0 == slot0_1._go then
			slot0_1.dragging = false

			slot0_1:OnDragEnd(CourtYardCalcUtil.Local2Map(CourtYardCalcUtil.Screen2Local(slot0_1.rect, slot1.position)))
		end
	end)
end

slot0_0.CanDrag = function(slot0, slot1)
	return Input.touchCount <= 1 and slot0._go == slot1
end

slot0_0.UnRegisterEvent = function(slot0)
	slot0.dragging = false

	ClearEventTrigger(slot0.trigger)
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
	slot0:UnRegisterEvent()
	Object.Destroy(slot0.trigger)
end

return slot0_0
