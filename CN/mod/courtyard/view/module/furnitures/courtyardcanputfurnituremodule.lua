local slot0_0, slot1_0
slot0_0 = class("CourtYardCanPutFurnitureModule", import(".CourtYardFurnitureModule"))
slot1_0 = false

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.childModules = {}
end

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	if slot1_0 then
		slot0.mapDebug = CourtYardMapDebug.New(slot0.data.placeableArea, Color.New(1, 0, 0))
		GetOrAddComponent(slot0:GetParentTF(), typeof(CanvasGroup)).alpha = 0.3
	end

	slot0:RefreshDepth()
end

slot0_0.AddChild = function(slot0, slot1)
	slot0:CancelPuddingAnim()
	slot1:CancelPuddingAnim()

	slot0.childModules[slot1.data:GetDeathType() .. slot1.data.id] = slot1

	slot1._tf:SetParent(slot0.childsTF)
end

slot0_0.RemoveChild = function(slot0, slot1)
	slot0.childModules[slot1.data:GetDeathType() .. slot1.data.id] = nil

	slot1._tf:SetParent(slot0:GetParentTF())
end

slot0_0.AddListeners = function(slot0)
	slot0_0.super.AddListeners(slot0)
	slot0:AddAreaListener(CourtYardEvent.REMOVE_ITEM, slot0.OnRemoveItem)
	slot0:AddAreaListener(CourtYardEvent.ADD_ITEM, slot0.OnAddItem)
end

slot0_0.RemoveListeners = function(slot0)
	slot0_0.super.RemoveListeners(slot0)
	slot0:RemoveAreaListener(CourtYardEvent.REMOVE_ITEM, slot0.OnRemoveItem)
	slot0:RemoveAreaListener(CourtYardEvent.ADD_ITEM, slot0.OnAddItem)
end

slot0_0.AddAreaListener = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = function(slot0, slot1, ...)
		slot2_1(slot0_1, ...)
	end

	slot0_1.callbacks[slot2_1] = slot3

	slot0_1.data.placeableArea:AddListener(slot1, slot3)
end

slot0_0.RemoveAreaListener = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.callbacks[slot2]

	if slot3 then
		slot0.data.placeableArea:RemoveListener(slot1, slot3)

		slot0.callbacks[slot3] = nil
	end
end

slot0_0.OnRemoveItem = function(slot0, slot1)
	slot0.childModules[slot1:GetDeathType() .. slot1.id]._tf:SetParent(slot0:GetParentTF())

	if slot1_0 then
		slot0.mapDebug:Flush()
	end
end

slot0_0.OnAddItem = function(slot0, slot1)
	local slot3
	slot3 = slot0.childModules[slot1:GetDeathType() .. slot1.id]

	slot3._tf:SetParent(slot0.childsTF)

	slot3._tf.localPosition = slot3._tf.localPosition + slot1:GetOffset()

	slot0:RefreshDepth()

	if slot1_0 then
		slot0.mapDebug:Flush()
	end
end

slot0_0.RefreshDepth = function(slot0)
	for slot4, slot5 in ipairs(slot0.data.placeableArea:GetItems()) do
		slot0.childModules[slot5:GetDeathType() .. slot5.id]:SetSiblingIndex(slot4 - 1)
	end
end

slot0_0.BlocksRaycasts = function(slot0, slot1)
	slot3 = #slot0.data:GetUsingSlots() > 0 or table.getCount(slot0.childModules) > 0

	if (slot0.data:CanClickWhenExitEditMode() or slot3) and slot1 == false then
		return
	end

	slot0.cg.blocksRaycasts = slot1
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)

	if slot1_0 then
		slot0.mapDebug:Dispose()

		GetOrAddComponent(slot0:GetParentTF(), typeof(CanvasGroup)).alpha = 1
	end
end

return slot0_0
