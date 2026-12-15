local slot2, slot1_0, slot3_0, slot4_0, slot5_0, slot8_0, slot10_0
slot1_0 = import(".SegmentUtil")
slot2 = UnityEngine.Vector2
slot3_0 = 1e-06

slot4_0 = function(slot0, slot1)
	return (slot0 - 1) % slot1 + 1
end

slot5_0 = function(slot0, slot1)
	local slot2, slot3, slot8, slot9
	slot2 = 0
	slot3 = #slot1

	for slot7 = 0, slot3 do
		slot8 = slot1[slot4_0(slot7)]
		slot9 = slot1[slot4_0(slot7 + 1)]

		if (slot8.y <= slot0.y and slot0.y < slot9.y - slot3_0 or slot9.y <= slot0.y and slot0.y < slot8.y - slot3_0) and (slot0.x <= slot8.x or slot0.x <= slot9.x) and slot0.x + slot3_0 < slot8.x + (slot0.y - slot8.y) / (slot9.y - slot8.y) * (slot9.x - slot8.x) then
			slot2 = slot2 + 1
		end
	end

	return slot2
end

slot8_0 = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7
	slot6 = slot4

	while slot6 ~= slot5 do
		slot7 = slot4_0(slot6 + 1, #slot3)

		if slot1_0.IsSegamentCross(slot0, slot1, slot2[slot3[slot6]], slot2[slot3[slot7]]) then
			return true
		end

		slot6 = slot7
	end

	return false
end

slot10_0 = function(slot0)
	local slot1, slot2, slot3, slot8, slot9
	slot1 = #slot0

	if slot1 < 3 then
		return 0
	end

	slot2 = 0
	slot3 = 0

	for slot7 = 1, slot1 do
		slot8 = slot0[slot7]
		slot9 = slot0[slot4_0(slot7 + 1, slot1)]
		slot2 = slot2 + slot8.x * slot9.y
		slot3 = slot3 + slot8.y * slot9.x
	end

	return (slot2 - slot3) / 2
end

return {
	CycleIndex = slot4_0,
	RayCross = slot5_0,
	Contains = function (slot0, slot1)
		return bit.band(slot5_0(slot0, slot1), 1) > 0
	end,
	IsPointInAngle = function (slot0, slot1, slot2, slot3)
		local slot5, slot6, slot8
		slot5 = slot1_0.VectorCross(slot0, slot2, slot1)
		slot6 = slot1_0.VectorCross(slot0, slot1, slot3)

		if slot1_0.IsZero(slot1_0.VectorCross(slot0, slot2, slot3)) then
			return slot5 <= slot1_0.eps or slot6 <= slot1_0.eps
		else
			slot8 = slot5 <= slot1_0.eps and slot6 <= slot1_0.eps

			return slot8
		end
	end,
	IsCrossAnyEdge = slot8_0,
	Triangulated = function (slot0)
		local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot18
		if #slot0 < 4 then
			return {
				0,
				1,
				2
			}
		end

		slot1 = {}
		slot2 = {}
		slot3 = {}

		for slot7 = 1, #slot0 do
			slot8 = slot1_0.CycleIndex(slot7 + 2)

			table.insert(slot2, slot7)
			table.insert(slot3, {
				slot7,
				Vector2.Distance(slot0[slot7], slot0[slot8])
			})
		end

		slot4 = function(slot0, slot1)
			return slot0[2] < slot1[2]
		end

		table.sort(slot3, slot4)

		while #slot2 > 2 and #slot3 > 0 do
			slot6 = slot3[1][1]
			slot7 = table.indexof(slot2, slot6)
			slot9 = slot4_0(slot7 + 2, #slot2)
			slot10 = slot2[slot4_0(slot7 + 1, #slot2)]
			slot11 = slot2[slot9]

			if slot1_0.VectorCross(slot0[slot6], slot0[slot11], slot0[slot10]) > 0 and not slot8_0(slot0[slot6], slot0[slot11], slot0, slot2, slot9, slot7) then
				table.insert(slot1, slot6)
				table.insert(slot1, slot10)
				table.insert(slot1, slot11)

				slot12 = slot2[slot4_0(slot7 - 1, #slot2)]
				slot13 = slot2[slot4_0(slot9 + 1, #slot2)]

				for slot17 = #slot3, 1, -1 do
					slot18 = slot3[slot17][1]

					if slot18 == slot10 or slot18 == slot12 then
						table.remove(slot3, slot17)
					end
				end

				table.insert(slot3, {
					slot12,
					Vector2.Distance(slot0[slot12], slot0[slot11])
				})
				table.insert(slot3, {
					slot6,
					Vector2.Distance(slot0[slot6], slot0[slot13])
				})
				table.remove(slot2, slot10)
				table.sort(slot3, slot4)
			end

			table.remove(slot3, 1)
		end

		return slot1
	end,
	CalculateArea = slot10_0,
	IsPolygonClockwise = function (slot0)
		return slot1_0.Sign(slot10_0(slot0))
	end
}
