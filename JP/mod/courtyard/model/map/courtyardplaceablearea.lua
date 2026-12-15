local slot0_0
slot0_0 = class("CourtYardPlaceableArea", import("...CourtYardDispatcher"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.sizeX = slot2.x
	slot0.sizeY = slot2.y
	slot0.minSizeX = slot2.z
	slot0.minSizeY = slot2.w
	slot0.map = {}
	slot0.mats = {}
	slot0.chars = {}

	for slot6 = 0, slot0.sizeX do
		slot0.map[slot6] = {}

		for slot10 = 0, slot0.sizeY do
			slot0.map[slot6][slot10] = false
		end
	end

	slot0.depthMap = CourtYardDepthMap.New(slot0.sizeX + 1, slot0.sizeY + 1)
end

slot0_0.GetRange = function(slot0)
	return Vector4(slot0.sizeX, slot0.sizeY, slot0.minSizeX, slot0.minSizeY)
end

slot0_0.GetRangeWithoutWall = function(slot0)
	return Vector4(slot0.sizeX - 1, slot0.sizeY - 1, slot0.minSizeX, slot0.minSizeY)
end

slot0_0.UpdateMinRange = function(slot0, slot1)
	slot0.minSizeX = slot1.x
	slot0.minSizeY = slot1.y
end

slot0_0.LockPosition = function(slot0, slot1)
	slot0.map[slot1.x][slot1.y] = true
end

slot0_0._ClearLockPosition = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetMarkPosition()

	if slot2 then
		slot0:ClearLockPosition(slot2)
		slot1:ClearMarkPosition()
	end
end

slot0_0.ClearLockPosition = function(slot0, slot1)
	slot0.map[slot1.x][slot1.y] = false
end

slot0_0.AddItem = function(slot0, slot1)
	local slot2
	assert(isa(slot1, CourtYardDepthItem))

	slot2 = slot1:GetDeathType()

	if slot2 == CourtYardConst.DEPTH_TYPE_MAT then
		table.insert(slot0.mats, slot1)
		slot0:DispatchEvent(CourtYardEvent.ADD_MAT_ITEM, slot1)

		return
	end

	if slot2 == CourtYardConst.DEPTH_TYPE_SHIP then
		slot0.depthMap:InsertChar(slot1)
		table.insert(slot0.chars, slot1)
	else
		slot0.depthMap:PlaceItem(slot1)
	end

	for slot7, slot8 in ipairs(slot1:GetArea()) do
		if slot0.map[slot8.x] then
			slot0.map[slot8.x][slot8.y] = true
		end
	end

	slot0:DispatchEvent(CourtYardEvent.ADD_ITEM, slot1)
end

slot0_0.RemoveItem = function(slot0, slot1)
	local slot2
	assert(isa(slot1, CourtYardDepthItem))

	slot2 = slot1:GetDeathType()

	if slot2 == CourtYardConst.DEPTH_TYPE_MAT then
		table.removebyvalue(slot0.mats, slot1)
		slot0:DispatchEvent(CourtYardEvent.REMOVE_MAT_ITEM, slot1)

		return
	end

	slot3 = 1

	if slot2 == CourtYardConst.DEPTH_TYPE_SHIP then
		slot0.depthMap:RemoveChar(slot1)

		slot3 = table.removebyvalue(slot0.chars, slot1)
	else
		slot0.depthMap:RemoveItem(slot1)
	end

	if slot3 > 0 then
		for slot8, slot9 in ipairs(slot1:GetArea()) do
			if slot0.map[slot9.x] then
				slot0.map[slot9.x][slot9.y] = false
			end
		end

		slot0:DispatchEvent(CourtYardEvent.REMOVE_ITEM, slot1)
	end
end

slot0_0.RemoveItemAndRefresh = function(slot0_1, slot1)
	local slot2
	slot2 = _.map(slot0_1.chars, function (slot0)
		return slot0
	end)

	slot0_1:RemoveItem(slot1)
	_.each(slot2, function (slot0)
		slot0_1:RemoveItem(slot0)
		slot0_1:AddItem(slot0)
	end)
end

slot0_0.AddItemAndRefresh = function(slot0_1, slot1)
	local slot2
	slot2 = _.map(slot0_1.chars, function (slot0)
		return slot0
	end)

	slot0_1:AddItem(slot1)
	_.each(slot2, function (slot0)
		slot0_1:RemoveItem(slot0)
		slot0_1:AddItem(slot0)
	end)
end

slot0_0.GetPositions = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.map) do
		for slot10, slot11 in pairs(slot6) do
			table.insert(slot1, Vector2(slot5, slot10))
		end
	end

	return slot1
end

slot0_0.IsEmptyPosition = function(slot0, slot1)
	if not slot0.map[slot1.x] then
		return false
	end

	return slot0.map[slot1.x][slot1.y] == false
end

slot0_0.InSide = function(slot0, slot1)
	return slot0.minSizeX <= slot1.x and slot0.minSizeY <= slot1.y and slot1.x <= slot0.sizeX and slot1.y <= slot0.sizeY
end

slot0_0.LegalPosition = function(slot0, slot1, slot2)
	return slot0:InSide(slot1) and (slot0:IsEmptyPosition(slot1) or slot2:GetDeathType() == CourtYardConst.DEPTH_TYPE_MAT)
end

slot0_0.GetItems = function(slot0)
	return slot0.depthMap.sortedItems
end

slot0_0.GetMatItems = function(slot0)
	table.sort(slot0.mats, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:GetInitSizeCnt()
		slot3 = slot1:GetInitSizeCnt()

		if slot2 == slot3 then
			slot4 = slot0:GetPosition()
			slot5 = slot1:GetPosition()

			return slot4.x + slot4.y > slot5.x + slot5.y
		else
			return slot3 < slot2
		end
	end)

	return slot0.mats
end

slot0_0.GetEmptyPositions = function(slot0_1, slot1_1)
	return _.select(slot0_1:GetPositions(), function (slot0)
		return slot0_1:LegalPosition(slot0, slot1_1)
	end)
end

slot0_0.GetRandomPosition = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetEmptyPositions(slot1)

	if #slot2 > 0 then
		return slot2[math.random(1, #slot2)]
	end

	return nil
end

slot0_0.GetEmptyArea = function(slot0, slot1)
	local slot8
	for slot6, slot7 in ipairs(slot1:GetInitSize()) do
		slot8 = slot0:_GetEmptyArea(slot1, slot7[1], slot7[2])

		if slot8 then
			return slot8
		end
	end

	return nil
end

slot0_0._GetEmptyArea = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = function(slot0)
		local slot1
		slot1 = {}

		for slot5 = slot0.x, slot0.x + slot2_1 - 1 do
			for slot9 = slot0.y, slot0.y + slot3_1 - 1 do
				table.insert(slot1, Vector2(slot5, slot9))
			end
		end

		return slot1
	end

	for slot8 = slot0_1.sizeX, slot0_1.minSizeX, -1 do
		for slot12 = slot0_1.sizeY, slot0_1.minSizeY, -1 do
			if _.all(slot4(Vector2(slot8, slot12)), function (slot0)
				return slot0_1:LegalPosition(slot0, slot1_1)
			end) then
				return Vector2(slot8, slot12)
			end
		end
	end

	return nil
end

slot0_0._GetNextPositionForMove = function(slot0_1, slot1_1)
	local slot3
	slot3 = _.select(slot1_1:GetAroundPositions(), function (slot0)
		return slot0_1:LegalPosition(slot0, slot1_1)
	end)

	if #slot3 > 0 then
		return slot3[math.random(1, #slot3)]
	end

	return nil
end

slot0_0.GetMapNotIncludeItem = function(slot0, slot1)
	local slot3
	slot2 = slot1:GetAreaByPosition(slot1:GetPosition())
	slot3 = {}

	for slot7, slot8 in pairs(slot0.map) do
		slot3[slot7] = {}

		for slot12, slot13 in pairs(slot8) do
			if table.contains(slot2, Vector2(slot7, slot12)) then
				slot3[slot7][slot12] = false
			else
				slot3[slot7][slot12] = slot13
			end
		end
	end

	return slot3
end

slot0_0.__GetNextPositionForMove = function(slot0_1, slot1_1)
	local slot5, slot2_1
	slot2_1 = slot0_1:GetMapNotIncludeItem(slot1_1)
	slot5 = _.select(slot1_1:GetAroundPositions(), function (slot0)
		local slot2
		slot2 = nil

		return _.all((not slot1_1:IsDifferentDirection(slot0) or not slot0_1:CanRotateItem(slot1_1) or slot1_1:_GetRotatePositions(slot0)) and slot1_1:GetAreaByPosition(slot0), function (slot0)
			return slot2_1[slot0.x] and slot2_1[slot0.x][slot0.y] == false and slot0_1:InSide(slot0) and slot1_1:InActivityRange(slot0)
		end)
	end)

	if #slot5 > 0 then
		return slot5[math.random(1, #slot5)]
	end

	return nil
end

slot0_0.GetNextPositionForMove = function(slot0, slot1)
	if slot1:GetInitSizeCnt() == 1 then
		return slot0:_GetNextPositionForMove(slot1)
	else
		return slot0:__GetNextPositionForMove(slot1)
	end
end

slot0_0.AreaWithInfo = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1)
	return _.map(slot1_1:GetAreaByPosition(slot2), function (slot0)
		return {
			flag = (slot4_1 or slot0_1:LegalPosition(slot0, slot1_1)) and 1 or 2,
			position = slot0,
			offset = slot3_1
		}
	end)
end

slot0_0.CanRotateItem = function(slot0_1, slot1_1)
	if slot1_1:HasParent() then
		return slot1_1:GetParent():CanRotateChild(slot1_1)
	elseif isa(slot1_1, CourtYardCanPutFurniture) and slot1_1:AnyNotRotateChilds() then
		return false
	else
		local slot2_1
		slot2_1 = slot0_1:GetMapNotIncludeItem(slot1_1)

		return _.all(slot1_1:GetRotatePositions(), function (slot0)
			return slot2_1[slot0.x] and slot2_1[slot0.x][slot0.y] == false and slot0_1:InSide(slot0) and slot1_1:InActivityRange(slot0)
		end)
	end
end

slot0_0.GetAroundEmptyPosition = function(slot0, slot1)
	local slot2, slot3, slot5
	slot2 = {}
	slot3 = {}
	slot4 = slot1:GetPosition()

	table.insert(slot2, Vector2(slot4.x, slot4.y - 1))

	while #slot2 > 0 do
		slot5 = table.remove(slot2, 1)

		if slot0:IsEmptyPosition(slot5) then
			return slot5
		end

		table.insert(slot3, slot5)

		slot9 = slot5.x
		slot10 = slot5.y + 1

		for slot9, slot10 in ipairs({
			Vector2(slot5.x, slot5.y - 1),
			Vector2(slot5.x - 1, slot5.y),
			Vector2(slot5.x + 1, slot5.y),
			Vector2(slot9, slot10)
		}) do
			if not table.contains(slot3, slot10) and slot0:InSide(slot10) then
				table.insert(slot2, slot10)
			end
		end
	end

	assert(false)
end

slot0_0.GetAroundEmptyArea = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5, slot8, slot14, slot7_1
	slot3 = slot1_1:GetInitSize()
	slot4 = slot3[1][1]
	slot5 = slot3[1][2]

	slot7_1 = function(slot0, slot1)
		return math.abs(slot0.x + slot0.y - (slot1.x + slot1.y))
	end

	slot8 = _.map(slot0_1:GetPositions(), function (slot0)
		return {
			cost = slot7_1(slot0, slot2_1),
			value = slot0
		}
	end)

	table.sort(slot8, function (slot0, slot1)
		return slot0.cost < slot1.cost
	end)

	for slot12, slot13 in ipairs(slot8) do
		slot14 = slot13.value

		if _.all(slot1_1:GetAreaByPosition(slot14), function (slot0)
			return slot0_1:LegalPosition(slot0, slot1_1)
		end) then
			return slot14
		end
	end

	return nil
end

slot0_0.Dispose = function(slot0)
	slot0:ClearListeners()
end

return slot0_0
