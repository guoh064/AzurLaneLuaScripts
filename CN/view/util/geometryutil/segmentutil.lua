local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot12_0
slot0_0 = {}
slot1_0 = 1e-06

slot2_0 = function(slot0)
	return slot0 >= -slot1_0 and slot0 <= slot1_0
end

slot3_0 = function(slot0)
	if slot0_0.IsZero(slot0) then
		return 0
	else
		return slot0
	end
end

slot4_0 = function(slot0)
	if slot0 < -slot1_0 then
		return -1
	elseif slot0 <= slot1_0 then
		return 0
	else
		return 1
	end
end

slot5_0 = function(slot0, slot1)
	return Vector2.Min(slot0, slot1), Vector2.Max(slot0, slot1)
end

slot6_0 = function(slot0, slot1)
	return slot0.x * slot1.y - slot0.y * slot1.x
end

slot7_0 = function(slot0, slot1)
	return slot0.x * slot1.x + slot0.y * slot1.y
end

slot8_0 = function(slot0, slot1, slot2, slot3)
	return slot3_0(slot6_0(slot1 - slot0, slot3 and slot3 - slot2 or slot2 - slot0))
end

slot9_0 = function(slot0, slot1, slot2, slot3)
	return slot3_0(slot7_0(slot1 - slot0, slot3 and slot3 - slot2 or slot2 - slot0))
end

slot12_0 = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot7
	slot4 = slot8_0(slot0, slot2, slot1)
	slot5 = slot8_0(slot0, slot1, slot3)
	slot7 = slot4_0(slot4) == 0 and slot4_0(slot5)

	if slot4 * slot5 < -slot1_0 then
		return false
	end

	return slot8_0(slot2, slot3, slot0) * slot8_0(slot2, slot1, slot3) >= -slot1_0, slot7
end

slot0_0.IsZero = slot2_0
slot0_0.DistinguishZero = slot3_0
slot0_0.Sign = slot4_0
slot0_0.GetRect = slot5_0
slot0_0.VectorCross = slot8_0
slot0_0.VectorDot = slot9_0

slot0_0.IsRectCross = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot4, slot5 = slot5_0(slot0, slot1)
	slot6, slot7 = slot5_0(slot2, slot3)

	return slot4.x <= slot7.x and slot6.x <= slot5.x and slot4.y <= slot7.y and slot6.y <= slot5.y
end

slot0_0.GetCrossPoint = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12
	slot4, slot5 = slot12_0(slot0, slot1, slot2, slot3)

	if not slot4 then
		return false
	end

	slot6 = slot1.x - slot0.x
	slot7 = slot1.y - slot0.y
	slot8 = slot3.x - slot2.x
	slot9 = slot3.y - slot2.y
	slot10 = slot6 * slot9 - slot7 * slot8

	if slot2_0(slot10) then
		return false
	end

	slot11 = slot0.x * slot1.y - slot0.y * slot1.x
	slot12 = slot2.x * slot3.y - slot2.y * slot3.x

	return true, Vector2((-slot8 * slot11 - -slot6 * slot12) / slot10, (-slot9 * slot11 - -slot7 * slot12) / slot10)
end

slot0_0.IntersectLineandSegament = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6
	slot4 = slot1.x - slot0.x

	if slot2_0(slot4) then
		return slot4_0(slot2.x - slot0.x) * slot4_0(slot0.x - slot3.x) >= 0
	end

	slot5 = (slot1.y - slot0.y) / slot4
	slot6 = slot1.y - slot5 * slot1.x

	return slot4_0(slot5 * slot2.x + slot6 - slot2.y) * slot4_0(slot5 * slot3.x + slot6 - slot3.y) <= 0
end

slot0_0.IsSegamentTouch = slot12_0

slot0_0.IsSegamentCross = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot8_0(slot0, slot2, slot1)

	if slot4 * slot8_0(slot0, slot1, slot3) <= slot1_0 then
		return false
	end

	return slot1_0 < slot8_0(slot2, slot3, slot0) * slot8_0(slot2, slot1, slot3), slot4_0(slot4)
end

slot0_0.IsSegamentParallel = function(slot0, slot1, slot2, slot3)
	return slot2_0(slot8_0(slot0, slot1, slot2, slot3)), slot9_0(slot1, slot0, slot2, slot3) <= slot1_0
end

return slot0_0
