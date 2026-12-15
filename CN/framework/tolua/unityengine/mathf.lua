local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = math
slot1_0 = slot0_0.floor
slot2_0 = slot0_0.abs
slot3_0 = Mathf
slot3_0.Deg2Rad = slot0_0.rad(1)
slot3_0.Epsilon = 1.4013e-45
slot3_0.Infinity = slot0_0.huge
slot3_0.NegativeInfinity = -slot0_0.huge
slot3_0.PI = slot0_0.pi
slot3_0.Rad2Deg = slot0_0.deg(1)
slot3_0.Abs = slot0_0.abs
slot3_0.Acos = slot0_0.acos
slot3_0.Asin = slot0_0.asin
slot3_0.Atan = slot0_0.atan
slot3_0.Atan2 = slot0_0.atan2
slot3_0.Ceil = slot0_0.ceil
slot3_0.Cos = slot0_0.cos
slot3_0.Exp = slot0_0.exp
slot3_0.Floor = slot0_0.floor
slot3_0.Log = slot0_0.log
slot3_0.Log10 = slot0_0.log10
slot3_0.Max = slot0_0.max
slot3_0.Min = slot0_0.min
slot3_0.Pow = slot0_0.pow
slot3_0.Sin = slot0_0.sin
slot3_0.Sqrt = slot0_0.sqrt
slot3_0.Tan = slot0_0.tan
slot3_0.Deg = slot0_0.deg
slot3_0.Rad = slot0_0.rad
slot3_0.Random = slot0_0.random

slot3_0.Approximately = function(slot0, slot1)
	return slot2_0(slot1 - slot0) < slot0_0.max(1e-06 * slot0_0.max(slot2_0(slot0), slot2_0(slot1)), 1.121039e-44)
end

slot3_0.Clamp = function(slot0, slot1, slot2)
	if slot0 < slot1 then
		slot0 = slot1
	elseif slot2 < slot0 then
		slot0 = slot2
	end

	return slot0
end

slot3_0.Clamp01 = function(slot0)
	if slot0 < 0 then
		return 0
	elseif slot0 > 1 then
		return 1
	end

	return slot0
end

slot3_0.DeltaAngle = function(slot0, slot1)
	local slot2
	slot2 = slot3_0.Repeat(slot1 - slot0, 360)

	if slot2 > 180 then
		slot2 = slot2 - 360
	end

	return slot2
end

slot3_0.Gamma = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = false

	if slot0 < 0 then
		slot3 = true
	end

	slot5 = slot0
	slot4 = slot2_0(slot5)

	if slot1 < slot4 then
		return not slot3 and slot4 or -slot4
	end

	slot6 = slot4 / slot1
	slot5 = slot0_0.pow(slot6, slot2) * slot1

	return not slot3 and slot5 or -slot5
end

slot3_0.InverseLerp = function(slot0, slot1, slot2)
	if slot0 < slot1 then
		if slot2 < slot0 then
			return 0
		end

		if slot1 < slot2 then
			return 1
		end

		slot2 = (slot2 - slot0) / (slot1 - slot0)

		return slot2
	end

	if slot0 <= slot1 then
		return 0
	end

	if slot2 < slot1 then
		return 1
	end

	if slot0 < slot2 then
		return 0
	end

	return 1 - (slot2 - slot1) / (slot0 - slot1)
end

slot3_0.Lerp = function(slot0, slot1, slot2)
	return slot0 + (slot1 - slot0) * slot3_0.Clamp01(slot2)
end

slot3_0.LerpAngle = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot3_0.Repeat(slot1 - slot0, 360)

	if slot3 > 180 then
		slot3 = slot3 - 360
	end

	return slot0 + slot3 * slot3_0.Clamp01(slot2)
end

slot3_0.LerpUnclamped = function(slot0, slot1, slot2)
	return slot0 + (slot1 - slot0) * slot2
end

slot3_0.MoveTowards = function(slot0, slot1, slot2)
	if slot2_0(slot1 - slot0) <= slot2 then
		return slot1
	end

	return slot0 + slot3_0.Sign(slot1 - slot0) * slot2
end

slot3_0.MoveTowardsAngle = function(slot0, slot1, slot2)
	return slot3_0.MoveTowards(slot0, slot0 + slot3_0.DeltaAngle(slot0, slot1), slot2)
end

slot3_0.PingPong = function(slot0, slot1)
	return slot1 - slot2_0(slot3_0.Repeat(slot0, slot1 * 2) - slot1)
end

slot3_0.Repeat = function(slot0, slot1)
	return slot0 - slot1_0(slot0 / slot1) * slot1
end

slot3_0.Round = function(slot0)
	return slot1_0(slot0 + 0.5)
end

slot3_0.Sign = function(slot0)
	return slot0 > 0 and 1 or slot0 < 0 and -1 or 0
end

slot3_0.SmoothDamp = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13
	slot5 = slot5 or Time.deltaTime
	slot3 = slot3_0.Max(0.0001, slot3)
	slot6 = 2 / slot3
	slot7 = slot6 * slot5
	slot8 = 1 / (1 + slot7 + 0.48 * slot7 * slot7 + 0.235 * slot7 * slot7 * slot7)
	slot10 = slot1
	slot11 = (slot4 or slot3_0.Infinity) * slot3
	slot9 = slot3_0.Clamp(slot0 - slot1, -slot11, slot11)
	slot12 = (slot2 + slot6 * slot9) * slot5
	slot2 = (slot2 - slot6 * slot12) * slot8
	slot13 = slot0 - slot9 + (slot9 + slot12) * slot8

	if slot0 < slot10 == (slot10 < slot13) then
		slot13 = slot10
		slot2 = (slot13 - slot10) / slot5
	end

	return slot13, slot2
end

slot3_0.SmoothDampAngle = function(slot0, slot1, slot2, slot3, slot4, slot5)
	return slot3_0.SmoothDamp(slot0, slot0 + slot3_0.DeltaAngle(slot0, slot1), slot2, slot3, slot4 or slot3_0.Infinity, slot5 or Time.deltaTime)
end

slot3_0.SmoothStep = function(slot0, slot1, slot2)
	slot2 = slot3_0.Clamp01(slot2)
	slot2 = -2 * slot2 * slot2 * slot2 + 3 * slot2 * slot2

	return slot1 * slot2 + slot0 * (1 - slot2)
end

slot3_0.HorizontalAngle = function(slot0)
	return slot0_0.deg(slot0_0.atan2(slot0.x, slot0.z))
end

slot3_0.IsNan = function(slot0)
	return slot0 ~= slot0
end

slot3_0.MultiRandom = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(slot0) do
		table.insert(slot3, slot7)
	end

	slot1 = slot0_0.min(#slot0, slot1)

	while slot1 > 0 do
		table.insert(slot2, slot0[table.remove(slot3, slot0_0.random(#slot3))])

		slot1 = slot1 - 1
	end

	return slot2
end

slot3_0.RandomFloat = function(slot0, slot1, slot2)
	slot2 = slot2 or 10000

	return slot0_0.random((slot1 or 0) * slot2, slot0 * slot2) / slot2
end

UnityEngine.Mathf = slot3_0

return slot3_0
