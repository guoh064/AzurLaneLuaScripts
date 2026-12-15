local slot5, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot6_0, slot7_0
slot0_0 = math.sqrt
slot1_0 = setmetatable
slot2_0 = rawget
slot3_0 = math
slot4_0 = slot3_0.acos
slot5 = slot3_0.max
slot6_0 = {}
slot7_0 = tolua.initget(slot6_0)

slot6_0.__index = function(slot0, slot1)
	local slot2
	slot2 = slot2_0(slot6_0, slot1)

	if slot2 == nil then
		slot2 = slot2_0(slot7_0, slot1)

		if slot2 ~= nil then
			return slot2(slot0)
		end
	end

	return slot2
end

slot6_0.__call = function(slot0, slot1, slot2)
	local slot4, slot5
	slot4 = {}
	slot5 = slot1 or 0
	slot4.x = slot5
	slot4.y = slot2 or 0

	return slot1_0(slot4, slot6_0)
end

slot6_0.New = function(slot0, slot1)
	local slot3, slot4
	slot3 = {}
	slot4 = slot0 or 0
	slot3.x = slot4
	slot3.y = slot1 or 0

	return slot1_0(slot3, slot6_0)
end

slot6_0.Set = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1 or 0
	slot0.x = slot3
	slot0.y = slot2 or 0
end

slot6_0.Get = function(slot0)
	return slot0.x, slot0.y
end

slot6_0.SqrMagnitude = function(slot0)
	return slot0.x * slot0.x + slot0.y * slot0.y
end

slot6_0.Clone = function(slot0)
	return slot1_0({
		x = slot0.x,
		y = slot0.y
	}, slot6_0)
end

slot6_0.Normalize = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.x
	slot2 = slot0.y
	slot3 = slot0_0(slot1 * slot1 + slot2 * slot2)

	if slot3 > 1e-05 then
		slot1 = slot1 / slot3
		slot2 = slot2 / slot3
	else
		slot1 = 0
		slot2 = 0
	end

	return slot1_0({
		x = slot1,
		y = slot2
	}, slot6_0)
end

slot6_0.SetNormalize = function(slot0)
	local slot1
	slot1 = slot0_0(slot0.x * slot0.x + slot0.y * slot0.y)

	if slot1 > 1e-05 then
		slot0.x = slot0.x / slot1
		slot0.y = slot0.y / slot1
	else
		slot0.x = 0
		slot0.y = 0
	end

	return slot0
end

slot6_0.Dot = function(slot0, slot1)
	return slot0.x * slot1.x + slot0.y * slot1.y
end

slot6_0.Angle = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot0.x
	slot3 = slot0.y
	slot4 = slot0_0(slot2 * slot2 + slot3 * slot3)

	if slot4 > 1e-05 then
		slot2 = slot2 / slot4
		slot3 = slot3 / slot4
	else
		slot3 = 0
		slot2 = 0
	end

	slot5 = slot1.x
	slot6 = slot1.y
	slot4 = slot0_0(slot5 * slot5 + slot6 * slot6)

	if slot4 > 1e-05 then
		slot5 = slot5 / slot4
		slot6 = slot6 / slot4
	else
		slot6 = 0
		slot5 = 0
	end

	slot4 = slot2 * slot5 + slot3 * slot6

	if slot4 < -1 then
		slot4 = -1
	elseif slot4 > 1 then
		slot4 = 1
	end

	return slot4_0(slot4) * 57.29578
end

slot6_0.Magnitude = function(slot0)
	return slot0_0(slot0.x * slot0.x + slot0.y * slot0.y)
end

slot6_0.Reflect = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot0.x
	slot3 = slot0.y
	slot4 = slot1.x
	slot5 = slot1.y
	slot6 = -2 * (slot2 * slot4 + slot3 * slot5)

	return slot1_0({
		x = slot6 * slot4 + slot2,
		y = slot6 * slot5 + slot3
	}, slot6_0)
end

slot6_0.Distance = function(slot0, slot1)
	return slot0_0((slot0.x - slot1.x)^2 + (slot0.y - slot1.y)^2)
end

slot6_0.Lerp = function(slot0, slot1, slot2)
	if slot2 < 0 then
		slot2 = 0
	elseif slot2 > 1 then
		slot2 = 1
	end

	return slot1_0({
		x = slot0.x + (slot1.x - slot0.x) * slot2,
		y = slot0.y + (slot1.y - slot0.y) * slot2
	}, slot6_0)
end

slot6_0.LerpUnclamped = function(slot0, slot1, slot2)
	return slot1_0({
		x = slot0.x + (slot1.x - slot0.x) * slot2,
		y = slot0.y + (slot1.y - slot0.y) * slot2
	}, slot6_0)
end

slot6_0.MoveTowards = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7
	slot3 = slot0.x
	slot4 = slot0.y
	slot5 = slot1.x - slot3
	slot6 = slot1.y - slot4
	slot7 = slot5 * slot5 + slot6 * slot6

	if slot7 > slot2 * slot2 and slot7 ~= 0 then
		slot7 = slot2 / slot0_0(slot7)

		return slot1_0({
			x = slot3 + slot5 * slot7,
			y = slot4 + slot6 * slot7
		}, slot6_0)
	end

	return slot1_0({
		x = slot1.x,
		y = slot1.y
	}, slot6_0)
end

slot6_0.ClampMagnitude = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0.x
	slot3 = slot0.y
	slot4 = slot2 * slot2 + slot3 * slot3

	if slot4 > slot1 * slot1 then
		slot5 = slot1 / slot0_0(slot4)
		slot2 = slot2 * slot5
		slot3 = slot3 * slot5

		return slot1_0({
			x = slot2,
			y = slot3
		}, slot6_0)
	end

	return slot1_0({
		x = slot2,
		y = slot3
	}, slot6_0)
end

slot6_0.SmoothDamp = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17
	slot5 = slot5 or Time.deltaTime
	slot3 = slot3_0.max(0.0001, slot3)
	slot6 = 2 / slot3
	slot7 = slot6 * slot5
	slot7 = 1 / (1 + slot7 + 0.48 * slot7 * slot7 + 0.235 * slot7 * slot7 * slot7)
	slot8 = slot1.x
	slot9 = slot1.y
	slot10 = slot0.x
	slot11 = slot0.y
	slot12 = slot10 - slot8
	slot13 = slot11 - slot9
	slot14 = slot12 * slot12 + slot13 * slot13
	slot15 = (slot4 or slot3_0.huge) * slot3

	if slot14 > slot15 * slot15 then
		slot14 = slot15 / slot0_0(slot14)
		slot12 = slot12 * slot14
		slot13 = slot13 * slot14
	end

	slot14 = slot2.x
	slot15 = slot2.y
	slot16 = (slot14 + slot6 * slot12) * slot5
	slot17 = (slot15 + slot6 * slot13) * slot5
	slot2.x = (slot14 - slot6 * slot16) * slot7
	slot2.y = (slot15 - slot6 * slot17) * slot7

	if (slot8 - slot10) * (slot10 - slot12 + (slot12 + slot16) * slot7 - slot8) + (slot9 - slot11) * (slot11 - slot13 + (slot13 + slot17) * slot7 - slot9) > 0 then
		slot14 = slot8
		slot15 = slot9
		slot2.x = 0
		slot2.y = 0
	end

	return slot1_0({
		x = slot14,
		y = slot15
	}, slot6_0), slot2
end

slot6_0.Max = function(slot0, slot1)
	return slot1_0({
		x = slot3_0.max(slot0.x, slot1.x),
		y = slot3_0.max(slot0.y, slot1.y)
	}, slot6_0)
end

slot6_0.Min = function(slot0, slot1)
	return slot1_0({
		x = slot3_0.min(slot0.x, slot1.x),
		y = slot3_0.min(slot0.y, slot1.y)
	}, slot6_0)
end

slot6_0.Scale = function(slot0, slot1)
	return slot1_0({
		x = slot0.x * slot1.x,
		y = slot0.y * slot1.y
	}, slot6_0)
end

slot6_0.Div = function(slot0, slot1)
	slot0.x = slot0.x / slot1
	slot0.y = slot0.y / slot1

	return slot0
end

slot6_0.Mul = function(slot0, slot1)
	slot0.x = slot0.x * slot1
	slot0.y = slot0.y * slot1

	return slot0
end

slot6_0.Add = function(slot0, slot1)
	slot0.x = slot0.x + slot1.x
	slot0.y = slot0.y + slot1.y

	return slot0
end

slot6_0.Sub = function(slot0, slot1)
	slot0.x = slot0.x - slot1.x
	slot0.y = slot0.y - slot1.y

	return slot0
end

slot6_0.__tostring = function(slot0)
	return string.format("(%f,%f)", slot0.x, slot0.y)
end

slot6_0.__div = function(slot0, slot1)
	return slot1_0({
		x = slot0.x / slot1,
		y = slot0.y / slot1
	}, slot6_0)
end

slot6_0.__mul = function(slot0, slot1)
	if type(slot1) == "number" then
		return slot1_0({
			x = slot0.x * slot1,
			y = slot0.y * slot1
		}, slot6_0)
	else
		return slot1_0({
			x = slot0 * slot1.x,
			y = slot0 * slot1.y
		}, slot6_0)
	end
end

slot6_0.__add = function(slot0, slot1)
	return slot1_0({
		x = slot0.x + slot1.x,
		y = slot0.y + slot1.y
	}, slot6_0)
end

slot6_0.__sub = function(slot0, slot1)
	return slot1_0({
		x = slot0.x - slot1.x,
		y = slot0.y - slot1.y
	}, slot6_0)
end

slot6_0.__unm = function(slot0)
	return slot1_0({
		x = -slot0.x,
		y = -slot0.y
	}, slot6_0)
end

slot6_0.__eq = function(slot0, slot1)
	return (slot0.x - slot1.x)^2 + (slot0.y - slot1.y)^2 < 9.999999e-11
end

slot7_0.up = function()
	return slot1_0({
		x = 0,
		y = 1
	}, slot6_0)
end

slot7_0.right = function()
	return slot1_0({
		x = 1,
		y = 0
	}, slot6_0)
end

slot7_0.zero = function()
	return slot1_0({
		x = 0,
		y = 0
	}, slot6_0)
end

slot7_0.one = function()
	return slot1_0({
		x = 1,
		y = 1
	}, slot6_0)
end

slot7_0.magnitude = slot6_0.Magnitude
slot7_0.normalized = slot6_0.Normalize
slot7_0.sqrMagnitude = slot6_0.SqrMagnitude
UnityEngine.Vector2 = slot6_0

slot1_0(slot6_0, slot6_0)

return slot6_0
