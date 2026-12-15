local slot0_0
slot0_0 = class("AgoraPlaceableArea", import("...IslandDispatcher"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0)

	slot0.size = slot1
	slot0.placedlist = {}
	slot0.maps = {
		[IslandConst.AGORA_MAP_TYPE_COMMON] = AgoraMap.New(slot1),
		[IslandConst.AGORA_MAP_TYPE_NEWTILE] = AgoraMap.New(slot1),
		[IslandConst.AGORA_MAP_TYPE_BUILDING] = AgoraBuildingMap.New()
	}
	slot0.floorLayer = slot0:GenLayer()
	slot0.tileLayer = slot0:GenLayer()
end

slot0_0.GetFloorLayer = function(slot0)
	return slot0.floorLayer
end

slot0_0.GetTileLayer = function(slot0)
	return slot0.tileLayer
end

slot0_0.GetFloorCell = function(slot0, slot1)
	return slot0.floorLayer[slot1.x][slot1.y]
end

slot0_0.GetTileCell = function(slot0, slot1)
	return slot0.tileLayer[slot1.x][slot1.y]
end

slot0_0.GenLayer = function(slot0)
	local slot1, slot2, slot9
	slot1 = {}
	slot2 = IslandConst.AGORA_LEVEL_2_SIZE[#IslandConst.AGORA_LEVEL_2_SIZE]
	slot7 = slot2

	for slot7, slot8 in ipairs(AgoraCalc.GetArea(Vector2.zero, Vector2(slot2, slot7))) do
		slot9 = slot8.x
		slot10 = slot8.y

		if not slot1[slot9] then
			slot1[slot9] = {}
		end

		slot1[slot9][slot10] = AgoraLayerCell.New(Vector2(slot9, slot10))
	end

	return slot1
end

slot0_0.FillFloorLayer = function(slot0, slot1, slot2, slot3)
	local slot5
	slot5 = (slot0.floorLayer[slot3.x] or {})[slot3.y]

	if not slot5 then
		return
	end

	slot5:Fill(slot1, slot2)
end

slot0_0.ClearFloorLayer = function(slot0, slot1)
	local slot3
	slot3 = (slot0.floorLayer[slot1.x] or {})[slot1.y]

	if not slot3 then
		return
	end

	slot3:Clear()
end

slot0_0.FillTileLayer = function(slot0, slot1, slot2, slot3)
	local slot5
	slot5 = (slot0.tileLayer[slot3.x] or {})[slot3.y]

	if not slot5 then
		return
	end

	slot5:Fill(slot1, slot2)
end

slot0_0.ClearTileLayer = function(slot0, slot1)
	local slot3
	slot3 = (slot0.tileLayer[slot1.x] or {})[slot1.y]

	if not slot3 then
		return
	end

	slot3:Clear()
end

slot0_0.UpdateSize = function(slot0, slot1)
	slot0.size = slot1

	for slot5, slot6 in pairs(slot0.maps) do
		slot6:UpdateSize(slot1)
	end

	slot0:DispatchEvent(ISLAND_AGORA_EVT.MAP_SIZE_UPDATE, slot0.size)
end

slot0_0.GetSize = function(slot0)
	return slot0.size
end

slot0_0.GetRangeCoord = function(slot0)
	return AgoraCalc.GetSizeCoord(slot0.size)
end

slot0_0.InRange = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:GetRangeCoord()

	return slot3.x <= slot1 and slot1 <= slot3.z and slot2 <= slot3.y and slot3.w <= slot2
end

slot0_0._InRange = function(slot0, slot1, slot2, slot3)
	return slot1.x <= slot2 and slot2 <= slot1.z and slot3 <= slot1.y and slot1.w <= slot3
end

slot0_0.ClampRange = function(slot0, slot1, slot2, slot3)
	slot5 = AgoraCalc.GetSizeCoord(slot3:GetSizeWithRotation())
	slot6 = slot0:GetRangeCoord()

	return Vector2(Mathf.Clamp(slot1, slot6.x - slot5.x, slot6.z - slot5.z), Mathf.Clamp(slot2, slot6.w - slot5.w, slot6.y - slot5.y))
end

slot0_0._ClampRange = function(slot0, slot1, slot2)
	if slot0:_InRange(slot1, slot2.x, slot2.y) then
		return slot2
	end

	return Vector2(Mathf.Clamp(slot2.x, slot1.x, slot1.z), Mathf.Clamp(slot2.y, slot1.y, slot1.w))
end

slot0_0.IsUsing = function(slot0, slot1)
	return slot0.placedlist[slot1] ~= nil
end

slot0_0.GetPlacedlist = function(slot0)
	return slot0.placedlist
end

slot0_0.GetPlacedItem = function(slot0, slot1)
	return slot0.placedlist[slot1]
end

slot0_0.GetMap = function(slot0, slot1)
	return slot0.maps[slot1:GetMapType()]
end

slot0_0.AddItem = function(slot0, slot1)
	slot3 = slot0:GetMap(slot1)

	for slot7, slot8 in ipairs(slot1:GetArea()) do
		slot3:UpdateMapState(slot8.x, slot8.y, false)
	end

	slot0.placedlist[slot1.id] = slot1
end

slot0_0.RemoveItem = function(slot0, slot1)
	slot3 = slot0:GetMap(slot1)

	for slot7, slot8 in ipairs(slot1:GetArea()) do
		slot3:UpdateMapState(slot8.x, slot8.y, true)
	end

	slot0.placedlist[slot1.id] = nil
end

slot0_0.IsEmptyArea = function(slot0_1, slot1)
	local slot3_1, slot4_1
	slot3_1 = slot0_1:GetMap(slot1)
	slot4_1 = slot0_1:GetRangeCoord()

	return _.all(slot1:GetArea(), function (slot0)
		return slot0_1:_InRange(slot4_1, slot0.x, slot0.y) and slot3_1:GetMapState(slot0.x, slot0.y) == true
	end)
end

slot0_0.IsEmptyAreaInPoint = function(slot0_1, slot1, slot2)
	local slot4_1, slot5_1
	slot4_1 = slot0_1:GetMap(slot1)
	slot5_1 = slot0_1:GetRangeCoord()

	return _.all(slot1:GenAreaByPosition(slot2), function (slot0)
		return slot0_1:_InRange(slot5_1, slot0.x, slot0.y) and slot4_1:GetMapState(slot0.x, slot0.y) == true
	end)
end

slot0_0.IsEmptyPoint = function(slot0, slot1, slot2)
	return slot0:GetMap(slot1):IsEmptyPoint(slot2)
end

slot0_0.GetItemInArea = function(slot0, slot1, slot2)
	local slot4, slot5, slot3_1
	slot3_1 = slot0.maps[slot1]
	slot4 = _.detect(slot2, function (slot0)
		return slot3_1:GetMapState(slot0.x, slot0.y) == false
	end)

	if slot4 then
		slot5 = slot0:GetItemInPosition(slot1, slot4)

		if slot5 then
			return slot5
		end
	end

	return nil
end

slot0_0.GetAnyMapItemInPosition = function(slot0, slot1)
	local slot7
	for slot5, slot6 in pairs(slot0.maps) do
		slot7 = slot0:GetItemInPosition(slot5, slot1)

		if slot7 then
			return slot7
		end
	end

	return nil
end

slot0_0.GetItemInPosition = function(slot0, slot1, slot2)
	if not slot0:InRange(slot2.x, slot2.y) then
		return nil
	end

	if slot0.maps[slot1]:GetMapState(slot2.x, slot2.y) == false then
		return slot0:FindItemInPosition(slot1, slot2)
	end

	return nil
end

slot0_0.FindItemInPosition = function(slot0, slot1, slot2)
	for slot6, slot7 in pairs(slot0.placedlist) do
		if slot7:GetMapType() == slot1 then
			for slot12, slot13 in ipairs(slot7:GetArea()) do
				if slot13 == slot2 then
					return slot7
				end
			end
		end
	end

	return nil
end

slot0_0.FindEmptyArea4Item = function(slot0_1, slot1, slot2_1)
	local slot4, slot9, slot10, slot12, slot13, slot17, slot22, slot23, slot3_1, slot5_1, slot6_1, slot7_1, slot8_1, slot11_1
	slot3_1 = slot0_1:GetRangeCoord()
	slot4 = AgoraCalc.GetSizeCoord(slot2_1:GetSizeWithRotation())
	slot5_1 = slot3_1.x - slot4.x
	slot6_1 = slot3_1.z - slot4.z
	slot7_1 = slot3_1.w - slot4.w
	slot8_1 = slot3_1.y - slot4.y

	if slot6_1 < slot5_1 or slot8_1 < slot7_1 then
		return nil
	end

	slot9 = Mathf.Clamp(slot1.x, slot5_1, slot6_1)
	slot10 = Mathf.Clamp(slot1.y, slot7_1, slot8_1)
	slot11_1 = slot0_1:GetMap(slot2_1)
	slot17 = math.abs(slot10 - slot8_1)
	slot12 = math.max(math.abs(slot9 - slot5_1) + math.abs(slot10 - slot7_1), math.abs(slot9 - slot5_1) + math.abs(slot10 - slot8_1), math.abs(slot9 - slot6_1) + math.abs(slot10 - slot7_1), math.abs(slot9 - slot6_1) + slot17)

	slot13 = function(slot0, slot1)
		local slot3
		if slot0 < slot5_1 or slot6_1 < slot0 or slot1 < slot7_1 or slot8_1 < slot1 then
			return false
		end

		slot3 = slot2_1

		return _.all(slot3:GenAreaByPosition(Vector2(slot0, slot1)), function (slot0)
			return slot0_1:_InRange(slot3_1, slot0.x, slot0.y) and slot11_1:GetMapState(slot0.x, slot0.y) == true
		end)
	end

	for slot17 = 0, slot12 do
		for slot21 = -slot17, slot17 do
			slot22 = slot17 - math.abs(slot21)
			slot23 = slot9 + slot21

			if slot13(slot23, slot10 + slot22) then
				return Vector2(slot23, slot10 + slot22)
			end

			if slot22 ~= 0 and slot13(slot23, slot10 - slot22) then
				return Vector2(slot23, slot10 - slot22)
			end
		end
	end

	return nil
end

slot0_0.SerializePlacementData = function(slot0)
	local slot1, slot2, slot3
	slot1 = {}

	for slot5, slot6 in pairs(slot0:GetPlacedlist()) do
		table.insert(slot1, slot6:ToPlacementData())
	end

	slot2 = {}

	for slot6, slot7 in pairs(slot0:GetFloorLayer()) do
		for slot11, slot12 in pairs(slot7) do
			if not slot12:IsEmpty() then
				table.insert(slot2, slot12:ToPlacementData())
			end
		end
	end

	slot3 = {}

	for slot7, slot8 in pairs(slot0:GetTileLayer()) do
		for slot12, slot13 in pairs(slot8) do
			if not slot13:IsEmpty() then
				table.insert(slot3, slot13:ToPlacementData())
			end
		end
	end

	return slot1, slot2, slot3
end

slot0_0.ToString = function(slot0)
	local slot6, slot7, slot8
	slot1, slot2, slot3 = slot0:SerializePlacementData()
	slot6 = _.map(slot1, function (slot0)
		return string.format("\t\t\t{id = %s,x = %s,y = %s,dir = %s,configId = %s},", slot0.id, slot0.x, slot0.y, slot0.dir, slot0.configId)
	end)
	slot7 = _.map(AgoraCalc.EncodeLayer(slot2), function (slot0)
		return "\t\t\t" .. tostring(slot0)
	end)
	slot8 = _.map(AgoraCalc.EncodeLayer(slot3), function (slot0)
		return "\t\t\t" .. tostring(slot0)
	end)
	slot9 = {}

	table.insert(slot9, "return {")
	table.insert(slot9, "\tid = 0,")
	table.insert(slot9, "\tname = '',")
	table.insert(slot9, "\tplaced_data = {")
	table.insert(slot9, "\t\tplaced_list = {")
	table.insert(slot9, table.concat(slot6, "\n"))
	table.insert(slot9, "\t\t},")
	table.insert(slot9, "\t\tfloor_data = {")
	table.insert(slot9, table.concat(slot7, ",\n"))
	table.insert(slot9, "\t\t},")
	table.insert(slot9, "\t\ttile_data = {")
	table.insert(slot9, table.concat(slot8, ",\n"))
	table.insert(slot9, "\t\t},")
	table.insert(slot9, "\t}")
	table.insert(slot9, "}")

	return table.concat(slot9, "\n")
end

return slot0_0
