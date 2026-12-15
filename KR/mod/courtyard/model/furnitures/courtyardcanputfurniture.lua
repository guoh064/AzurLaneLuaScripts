local slot0_0
slot0_0 = class("CourtYardCanPutFurniture", import(".CourtYardFurniture"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.childs = {}
	slot0.placeableArea = CourtYardFurniturePlaceableArea.New(slot1, slot0, Vector4(35, 35, 0, 0))
end

slot0_0.GetPlaceableArea = function(slot0)
	return slot0.placeableArea
end

slot0_0.GetChilds = function(slot0)
	return slot0.childs
end

slot0_0.AnyNotRotateChilds = function(slot0)
	if #slot0.childs > 0 then
		return _.any(slot0.childs, function (slot0)
			return isa(slot0, CourtYardFurniture) and slot0:DisableRotation()
		end)
	end

	return false
end

slot0_0.GetCanputonPosition = function(slot0)
	local slot1_1
	slot1_1 = slot0:GetPosition()

	if slot0:GetDirection() == 1 then
		return _.map(slot0.config.canputonGrid, function (slot0)
			return Vector2(slot0[1], slot0[2]) + slot1_1
		end)
	else
		return _.map(slot0.config.canputonGrid, function (slot0)
			return Vector2(slot0[2], slot0[1]) + slot1_1
		end)
	end
end

slot0_0.CanPutChildInPosition = function(slot0_1, slot1, slot2)
	local slot3, slot6, slot7
	slot3 = slot0_1:GetLevel() < slot1:GetLevel()
	slot7 = slot1
	slot6 = slot1.GetAreaByPosition(slot7, slot2)

	return table.contains(slot0_1:AllowDepthType(), slot1:GetDeathType()) and slot3 and _.all(slot6, function (slot0)
		return slot0_1.placeableArea:LegalPosition(slot0)
	end)
end

slot0_0.AllowDepthType = function(slot0)
	return {
		CourtYardConst.DEPTH_TYPE_MAT,
		CourtYardConst.DEPTH_TYPE_FURNITURE
	}
end

slot0_0.AddChild = function(slot0, slot1)
	slot0:SetDirty()
	slot1:SetParent(slot0)
	table.insert(slot0.childs, slot1)
	slot0.placeableArea:AddItem(slot1)
	slot1:SetPosition(slot1:GetPosition())
end

slot0_0.RemoveChild = function(slot0, slot1)
	slot0:SetDirty()
	slot1:SetParent(nil)
	table.removebyvalue(slot0.childs, slot1)
	slot0.placeableArea:RemoveItem(slot1)
end

slot0_0.AreaWithInfo = function(slot0, slot1, slot2, slot3, slot4)
	return slot0.placeableArea:AreaWithInfo(slot1, slot2, slot3, slot4)
end

slot0_0.SetPosition = function(slot0, slot1)
	local slot2, slot3, slot8
	slot2 = slot0:GetPosition()

	slot0_0.super.SetPosition(slot0, slot1)

	slot3 = {}

	for slot7 = #slot0.childs, 1, -1 do
		slot8 = slot0.childs[slot7]

		slot0:RemoveChild(slot8)
		table.insert(slot3, {
			slot8,
			slot1 + slot8:GetPosition() - slot2
		})
	end

	for slot7, slot8 in ipairs(slot3) do
		slot8[1]:SetPosition(slot8[2])
		slot0:AddChild(slot8[1])
	end
end

slot0_0.Rotate = function(slot0)
	local slot1, slot2, slot3, slot8, slot9
	slot1 = slot0:GetPosition()

	slot0_0.super.Rotate(slot0)

	slot2 = slot0:GetPosition()
	slot3 = {}

	for slot7 = #slot0.childs, 1, -1 do
		slot8 = slot0.childs[slot7]
		slot9 = slot8:GetPosition() - slot1

		slot0:RemoveChild(slot8)
		table.insert(slot3, {
			slot8,
			slot2 + Vector2(slot9.y, slot9.x)
		})
	end

	for slot7, slot8 in ipairs(slot3) do
		slot8[1]:SetPosition(slot8[2])
		slot8[1]:Rotate()
		slot0:AddChild(slot8[1])
	end
end

slot0_0.CanRotateChild = function(slot0_1, slot1)
	local slot2
	slot2 = false

	slot0_1:RemoveChild(slot1)

	if _.all(slot1:GetRotatePositions(), function (slot0)
		return slot0_1.placeableArea:LegalPosition(slot0)
	end) then
		slot2 = true
	end

	slot0_1:AddChild(slot1)

	return slot2
end

slot0_0.ToTable = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0_0.super.ToTable(slot0)
	slot2 = {}
	slot3 = slot0:GetPosition()

	for slot7, slot8 in ipairs(slot0.childs) do
		slot2[slot8.id] = slot8:GetPosition() - slot3
	end

	slot1.child = slot2

	return slot1
end

return slot0_0
