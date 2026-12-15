local slot0_0
slot0_0 = class("AgoraTheme", import(".AgoraBaseTheme"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1)
	slot0:Flush(slot1, slot2)
end

slot0_0.Flush = function(slot0, slot1, slot2)
	local slot8
	for slot6, slot7 in ipairs(slot1:GetPlacedList()) do
		slot8 = slot2[slot7.id]

		if slot8 then
			slot9 = Clone(slot8)

			slot9:FlushDataFromPlacementData(slot7)
			table.insert(slot0.placedlist, slot9)
		end
	end

	for slot6, slot7 in ipairs(slot1:GetFloorLayer()) do
		slot8 = AgoraLayerCell.New(slot7.position)

		slot8:Fill(slot7.id, slot7.shapeId)
		table.insert(slot0.floorData, slot8)
	end

	for slot6, slot7 in ipairs(slot1:GetTileLayer()) do
		slot8 = AgoraLayerCell.New(slot7.position)

		slot8:Fill(slot7.id, slot7.shapeId)
		table.insert(slot0.tileData, slot8)
	end
end

return slot0_0
