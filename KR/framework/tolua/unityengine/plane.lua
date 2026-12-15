local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = setmetatable
slot1_0 = Mathf
slot2_0 = Vector3
slot3_0 = {}

slot3_0.__index = function(slot0, slot1)
	return rawget(slot3_0, slot1)
end

slot3_0.__call = function(slot0, slot1)
	return slot3_0.New(slot1)
end

slot3_0.New = function(slot0, slot1)
	return slot0_0({
		normal = slot0:Normalize(),
		distance = slot1
	}, slot3_0)
end

slot3_0.Get = function(slot0)
	return slot0.normal, slot0.distance
end

slot3_0.Raycast = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot2_0.Dot(slot1.direction, slot0.normal)
	slot3 = -slot2_0.Dot(slot1.origin, slot0.normal) - slot0.distance

	if slot1_0.Approximately(slot2, 0) then
		return false, 0
	end

	slot4 = slot3 / slot2

	return slot4 > 0, slot4
end

slot3_0.SetNormalAndPosition = function(slot0, slot1, slot2)
	slot0.normal = slot1:Normalize()
	slot0.distance = -slot2_0.Dot(slot1, slot2)
end

slot3_0.Set3Points = function(slot0, slot1, slot2, slot3)
	slot0.normal = slot2_0.Normalize(slot2_0.Cross(slot2 - slot1, slot3 - slot1))
	slot0.distance = -slot2_0.Dot(slot0.normal, slot1)
end

slot3_0.GetDistanceToPoint = function(slot0, slot1)
	return slot2_0.Dot(slot0.normal, slot1) + slot0.distance
end

slot3_0.GetSide = function(slot0, slot1)
	return slot2_0.Dot(slot0.normal, slot1) + slot0.distance > 0
end

slot3_0.SameSide = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0:GetDistanceToPoint(slot1)
	slot4 = slot0:GetDistanceToPoint(slot2)

	return slot3 > 0 and slot4 > 0 or slot3 <= 0 and slot4 <= 0
end

UnityEngine.Plane = slot3_0

slot0_0(slot3_0, slot3_0)

return slot3_0
