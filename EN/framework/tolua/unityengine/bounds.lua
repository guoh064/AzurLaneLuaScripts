local slot4, slot0_0, slot1_0, slot2_0, slot3_0, slot5_0, slot6_0
slot0_0 = rawget
slot1_0 = setmetatable
slot2_0 = type
slot3_0 = Vector3
slot4 = slot3_0.zero
slot5_0 = {
	center = slot3_0.zero,
	extents = slot3_0.zero
}
slot6_0 = tolua.initget(slot5_0)

slot5_0.__index = function(slot0, slot1)
	local slot2
	slot2 = slot0_0(slot5_0, slot1)

	if slot2 == nil then
		slot2 = slot0_0(slot6_0, slot1)

		if slot2 ~= nil then
			return slot2(slot0)
		end
	end

	return slot2
end

slot5_0.__call = function(slot0, slot1, slot2)
	return slot1_0({
		center = slot1,
		extents = slot2 * 0.5
	}, slot5_0)
end

slot5_0.New = function(slot0, slot1)
	return slot1_0({
		center = slot0,
		extents = slot1 * 0.5
	}, slot5_0)
end

slot5_0.Get = function(slot0)
	return slot0.center, slot0:GetSize()
end

slot5_0.GetSize = function(slot0)
	return slot0.extents * 2
end

slot5_0.SetSize = function(slot0, slot1)
	slot0.extents = slot1 * 0.5
end

slot5_0.GetMin = function(slot0)
	return slot0.center - slot0.extents
end

slot5_0.SetMin = function(slot0, slot1)
	slot0:SetMinMax(slot1, slot0:GetMax())
end

slot5_0.GetMax = function(slot0)
	return slot0.center + slot0.extents
end

slot5_0.SetMax = function(slot0, slot1)
	slot0:SetMinMax(slot0:GetMin(), slot1)
end

slot5_0.SetMinMax = function(slot0, slot1, slot2)
	slot0.extents = (slot2 - slot1) * 0.5
	slot0.center = slot1 + slot0.extents
end

slot5_0.Encapsulate = function(slot0, slot1)
	slot0:SetMinMax(slot3_0.Min(slot0:GetMin(), slot1), slot3_0.Max(slot0:GetMax(), slot1))
end

slot5_0.Expand = function(slot0, slot1)
	if slot2_0(slot1) == "number" then
		slot1 = slot1 * 0.5

		slot0.extents:Add(slot3_0.New(slot1, slot1, slot1))
	else
		slot0.extents:Add(slot1 * 0.5)
	end
end

slot5_0.Intersects = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0:GetMin()
	slot3 = slot0:GetMax()
	slot4 = slot1:GetMin()
	slot5 = slot1:GetMax()

	return slot2.x <= slot5.x and slot4.x <= slot3.x and slot2.y <= slot5.y and slot4.y <= slot3.y and slot2.z <= slot5.z and slot4.z <= slot3.z
end

slot5_0.Contains = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:GetMin()
	slot3 = slot0:GetMax()

	if slot1.x < slot2.x or slot1.y < slot2.y or slot1.z < slot2.z or slot3.x < slot1.x or slot3.y < slot1.y or slot3.z < slot1.z then
		return false
	end

	return true
end

slot5_0.GetCenter = function(slot0)
	return slot0.center
end

slot5_0.IntersectRay = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = -Mathf.Infinity
	slot3 = Mathf.Infinity
	slot4, slot5, slot6 = nil
	slot7 = slot0:GetCenter() - slot1:GetOrigin()
	slot8 = {
		slot7.x,
		slot7.y,
		slot7.z
	}
	slot7 = slot0.extents
	slot9 = {
		slot7.x,
		slot7.y,
		slot7.z
	}
	slot7 = slot1:GetDirection()
	slot10 = {
		slot7.x,
		slot7.y,
		slot7.z
	}

	for slot14 = 1, 3 do
		slot6 = 1 / slot10[slot14]
		slot4 = (slot8[slot14] + slot9[slot14]) * slot6
		slot5 = (slot8[slot14] - slot9[slot14]) * slot6

		if slot4 < slot5 then
			if slot2 < slot4 then
				slot2 = slot4
			end

			if slot5 < slot3 then
				slot3 = slot5
			end

			if slot3 < slot2 then
				return false
			end

			if slot3 < 0 then
				return false
			end
		else
			if slot2 < slot5 then
				slot2 = slot5
			end

			if slot4 < slot3 then
				slot3 = slot4
			end

			if slot3 < slot2 then
				return false
			end

			if slot3 < 0 then
				return false
			end
		end
	end

	return true, slot2
end

slot5_0.ClosestPoint = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = slot1 - slot0:GetCenter()
	slot3 = {
		slot2.x,
		slot2.y,
		slot2.z
	}
	slot4 = slot0.extents
	slot5 = {
		slot4.x,
		slot4.y,
		slot4.z
	}
	slot6 = 0
	slot7 = nil

	for slot11 = 1, 3 do
		if slot3[slot11] < -slot5[slot11] then
			slot7 = slot3[slot11] + slot5[slot11]
			slot6 = slot6 + slot7 * slot7
			slot3[slot11] = -slot5[slot11]
		elseif slot5[slot11] < slot3[slot11] then
			slot7 = slot3[slot11] - slot5[slot11]
			slot6 = slot6 + slot7 * slot7
			slot3[slot11] = slot5[slot11]
		end
	end

	if slot6 == 0 then
		return rkPoint, 0
	else
		outPoint = slot3_0(slot3[1], slot3[2], slot3[3]) + slot0:GetCenter()

		return outPoint, slot6
	end
end

slot5_0.Destroy = function(slot0)
	slot0.center = nil
	slot0.size = nil
end

slot5_0.__tostring = function(slot0)
	return string.format("Center: %s, Extents %s", tostring(slot0.center), tostring(slot0.extents))
end

slot5_0.__eq = function(slot0, slot1)
	return slot0.center == slot1.center and slot0.extents == slot1.extents
end

slot6_0.size = slot5_0.GetSize
slot6_0.min = slot5_0.GetMin
slot6_0.max = slot5_0.GetMax
UnityEngine.Bounds = slot5_0

slot1_0(slot5_0, slot5_0)

return slot5_0
