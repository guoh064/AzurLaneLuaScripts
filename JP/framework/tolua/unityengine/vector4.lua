local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
slot0_0 = Mathf.Clamp
slot1_0 = Mathf.Sqrt
slot2_0 = Mathf.Min
slot3_0 = Mathf.Max
slot4_0 = setmetatable
slot5_0 = rawget
slot6_0 = {}
slot7_0 = tolua.initget(slot6_0)

slot6_0.__index = function(slot0, slot1)
	local slot2
	slot2 = slot5_0(slot6_0, slot1)

	if slot2 == nil then
		slot2 = slot5_0(slot7_0, slot1)

		if slot2 ~= nil then
			return slot2(slot0)
		end
	end

	return slot2
end

slot6_0.__call = function(slot0, slot1, slot2, slot3, slot4)
	local slot6, slot7
	slot6 = {}
	slot7 = slot1 or 0
	slot6.x = slot7
	slot7 = slot2 or 0
	slot6.y = slot7
	slot7 = slot3 or 0
	slot6.z = slot7
	slot6.w = slot4 or 0

	return slot4_0(slot6, slot6_0)
end

slot6_0.New = function(slot0, slot1, slot2, slot3)
	local slot5, slot6
	slot5 = {}
	slot6 = slot0 or 0
	slot5.x = slot6
	slot6 = slot1 or 0
	slot5.y = slot6
	slot6 = slot2 or 0
	slot5.z = slot6
	slot5.w = slot3 or 0

	return slot4_0(slot5, slot6_0)
end

slot6_0.Set = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot1 or 0
	slot0.x = slot5
	slot5 = slot2 or 0
	slot0.y = slot5
	slot5 = slot3 or 0
	slot0.z = slot5
	slot0.w = slot4 or 0
end

slot6_0.Get = function(slot0)
	return slot0.x, slot0.y, slot0.z, slot0.w
end

slot6_0.Lerp = function(slot0, slot1, slot2)
	slot2 = slot0_0(slot2, 0, 1)

	return slot6_0.New(slot0.x + (slot1.x - slot0.x) * slot2, slot0.y + (slot1.y - slot0.y) * slot2, slot0.z + (slot1.z - slot0.z) * slot2, slot0.w + (slot1.w - slot0.w) * slot2)
end

slot6_0.MoveTowards = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1 - slot0
	slot4 = slot3:Magnitude()

	if slot2 < slot4 and slot4 ~= 0 then
		slot3:Mul(slot2 / slot4)
		slot3:Add(slot0)

		return slot3
	end

	return slot1
end

slot6_0.Scale = function(slot0, slot1)
	return slot6_0.New(slot0.x * slot1.x, slot0.y * slot1.y, slot0.z * slot1.z, slot0.w * slot1.w)
end

slot6_0.SetScale = function(slot0, slot1)
	slot0.x = slot0.x * slot1.x
	slot0.y = slot0.y * slot1.y
	slot0.z = slot0.z * slot1.z
	slot0.w = slot0.w * slot1.w
end

slot6_0.Normalize = function(slot0)
	return vector4.New(slot0.x, slot0.y, slot0.z, slot0.w):SetNormalize()
end

slot6_0.SetNormalize = function(slot0)
	local slot1
	slot1 = slot0:Magnitude()

	if slot1 == 1 then
		return slot0
	elseif slot1 > 1e-05 then
		slot0:Div(slot1)
	else
		slot0:Set(0, 0, 0, 0)
	end

	return slot0
end

slot6_0.Div = function(slot0, slot1)
	slot0.x = slot0.x / slot1
	slot0.y = slot0.y / slot1
	slot0.z = slot0.z / slot1
	slot0.w = slot0.w / slot1

	return slot0
end

slot6_0.Mul = function(slot0, slot1)
	slot0.x = slot0.x * slot1
	slot0.y = slot0.y * slot1
	slot0.z = slot0.z * slot1
	slot0.w = slot0.w * slot1

	return slot0
end

slot6_0.Add = function(slot0, slot1)
	slot0.x = slot0.x + slot1.x
	slot0.y = slot0.y + slot1.y
	slot0.z = slot0.z + slot1.z
	slot0.w = slot0.w + slot1.w

	return slot0
end

slot6_0.Sub = function(slot0, slot1)
	slot0.x = slot0.x - slot1.x
	slot0.y = slot0.y - slot1.y
	slot0.z = slot0.z - slot1.z
	slot0.w = slot0.w - slot1.w

	return slot0
end

slot6_0.Dot = function(slot0, slot1)
	return slot0.x * slot1.x + slot0.y * slot1.y + slot0.z * slot1.z + slot0.w * slot1.w
end

slot6_0.Project = function(slot0, slot1)
	return slot1 * slot6_0.Dot(slot0, slot1) / slot6_0.Dot(slot1, slot1)
end

slot6_0.Distance = function(slot0, slot1)
	return slot6_0.Magnitude(slot0 - slot1)
end

slot6_0.Magnitude = function(slot0)
	return slot1_0(slot0.x * slot0.x + slot0.y * slot0.y + slot0.z * slot0.z + slot0.w * slot0.w)
end

slot6_0.SqrMagnitude = function(slot0)
	return slot0.x * slot0.x + slot0.y * slot0.y + slot0.z * slot0.z + slot0.w * slot0.w
end

slot6_0.Min = function(slot0, slot1)
	return slot6_0.New(slot3_0(slot0.x, slot1.x), slot3_0(slot0.y, slot1.y), slot3_0(slot0.z, slot1.z), slot3_0(slot0.w, slot1.w))
end

slot6_0.Max = function(slot0, slot1)
	return slot6_0.New(slot2_0(slot0.x, slot1.x), slot2_0(slot0.y, slot1.y), slot2_0(slot0.z, slot1.z), slot2_0(slot0.w, slot1.w))
end

slot6_0.__tostring = function(slot0)
	return string.format("[%f,%f,%f,%f]", slot0.x, slot0.y, slot0.z, slot0.w)
end

slot6_0.__div = function(slot0, slot1)
	return slot6_0.New(slot0.x / slot1, slot0.y / slot1, slot0.z / slot1, slot0.w / slot1)
end

slot6_0.__mul = function(slot0, slot1)
	return slot6_0.New(slot0.x * slot1, slot0.y * slot1, slot0.z * slot1, slot0.w * slot1)
end

slot6_0.__add = function(slot0, slot1)
	return slot6_0.New(slot0.x + slot1.x, slot0.y + slot1.y, slot0.z + slot1.z, slot0.w + slot1.w)
end

slot6_0.__sub = function(slot0, slot1)
	return slot6_0.New(slot0.x - slot1.x, slot0.y - slot1.y, slot0.z - slot1.z, slot0.w - slot1.w)
end

slot6_0.__unm = function(slot0)
	return slot6_0.New(-slot0.x, -slot0.y, -slot0.z, -slot0.w)
end

slot6_0.__eq = function(slot0, slot1)
	return slot6_0.SqrMagnitude(slot0 - slot1) < 1e-10
end

slot7_0.zero = function()
	return slot6_0.New(0, 0, 0, 0)
end

slot7_0.one = function()
	return slot6_0.New(1, 1, 1, 1)
end

slot7_0.magnitude = slot6_0.Magnitude
slot7_0.normalized = slot6_0.Normalize
slot7_0.sqrMagnitude = slot6_0.SqrMagnitude
UnityEngine.Vector4 = slot6_0

slot4_0(slot6_0, slot6_0)

return slot6_0
