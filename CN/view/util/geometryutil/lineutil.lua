local slot2, slot1_0, slot3_0
slot1_0 = import(".SegmentUtil")
slot2 = 1e-06

slot3_0 = function(slot0, slot1)
	slot2 = slot1 - slot0

	return {
		a = -slot2.y,
		b = slot2.x,
		c = slot0.x * slot2.y - slot0.y * slot2.x
	}
end

return {
	TwoPointToCommon = slot3_0,
	GetVerticalCrossPoint = function (slot0, slot1, slot2)
		local slot3, slot5, slot6
		slot3 = slot3_0(slot0, slot1)
		slot5 = (slot3.b * (slot3.b * slot2.x - slot3.a * slot2.y) - slot3.a * slot3.c) / (slot3.a * slot3.a + slot3.b * slot3.b)
		slot6 = nil

		return Vector2(slot5, slot1_0.IsZero(slot3.b) and (slot3.x * slot5 + slot3.c) / -slot3.b or slot0.y)
	end
}
