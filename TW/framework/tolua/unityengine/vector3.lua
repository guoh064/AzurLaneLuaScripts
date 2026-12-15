local slot0, slot6, slot9, slot11, slot15, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot7_0, slot8_0, slot10_0, slot12_0, slot13_0, slot14_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0
slot0 = math
slot1_0 = slot0.acos
slot2_0 = slot0.sqrt
slot3_0 = slot0.max
slot4_0 = slot0.min
slot5_0 = Mathf.Clamp
slot6 = slot0.cos
slot7_0 = slot0.sin
slot8_0 = slot0.abs
slot9 = Mathf.Sign
slot10_0 = setmetatable
slot11 = rawset
slot12_0 = rawget
slot13_0 = type
slot14_0 = 57.295779513082
slot15 = 0.017453292519943
slot16_0 = {}
slot17_0 = tolua.initget(slot16_0)

slot16_0.__index = function(slot0, slot1)
	local slot2
	slot2 = slot12_0(slot16_0, slot1)

	if slot2 == nil then
		slot2 = slot12_0(slot17_0, slot1)

		if slot2 ~= nil then
			return slot2(slot0)
		end
	end

	return slot2
end

slot16_0.New = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = {}
	slot4 = slot0 or 0
	slot3.x = slot4
	slot4 = slot1 or 0
	slot3.y = slot4
	slot3.z = slot2 or 0

	slot10_0(slot3, slot16_0)

	return slot3
end

slot18_0 = slot16_0.New

slot16_0.__call = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = {}
	slot5 = slot1 or 0
	slot4.x = slot5
	slot5 = slot2 or 0
	slot4.y = slot5
	slot4.z = slot3 or 0

	slot10_0(slot4, slot16_0)

	return slot4
end

slot16_0.Set = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot1 or 0
	slot0.x = slot4
	slot4 = slot2 or 0
	slot0.y = slot4
	slot0.z = slot3 or 0
end

slot16_0.Get = function(slot0)
	return slot0.x, slot0.y, slot0.z
end

slot16_0.Clone = function(slot0)
	return slot10_0({
		x = slot0.x,
		y = slot0.y,
		z = slot0.z
	}, slot16_0)
end

slot16_0.Copy = function(slot0, slot1)
	slot0.x = slot1.x
	slot0.y = slot1.y
	slot0.z = slot1.z

	return slot0
end

slot16_0.Copy2 = function(slot0, slot1)
	if slot1 then
		slot1.x = slot0.x
		slot1.y = slot0.y
		slot1.z = slot0.z

		return slot1
	else
		return slot18_0(slot0.x, slot0.y, slot0.z)
	end
end

slot16_0.Distance = function(slot0, slot1)
	return slot2_0((slot0.x - slot1.x)^2 + (slot0.y - slot1.y)^2 + (slot0.z - slot1.z)^2)
end

slot16_0.BattleDistance = function(slot0, slot1)
	return slot2_0((slot0.x - slot1.x)^2 + (slot0.z - slot1.z)^2)
end

slot16_0.SqrDistance = function(slot0, slot1)
	return (slot0.x - slot1.x)^2 + (slot0.y - slot1.y)^2 + (slot0.z - slot1.z)^2
end

slot16_0.Dot = function(slot0, slot1)
	return slot0.x * slot1.x + slot0.y * slot1.y + slot0.z * slot1.z
end

slot16_0.Lerp = function(slot0, slot1, slot2)
	slot2 = slot5_0(slot2, 0, 1)

	return slot18_0(slot0.x + (slot1.x - slot0.x) * slot2, slot0.y + (slot1.y - slot0.y) * slot2, slot0.z + (slot1.z - slot0.z) * slot2)
end

slot16_0.Magnitude = function(slot0)
	return slot2_0(slot0.x * slot0.x + slot0.y * slot0.y + slot0.z * slot0.z)
end

slot16_0.Max = function(slot0, slot1)
	return slot18_0(slot3_0(slot0.x, slot1.x), slot3_0(slot0.y, slot1.y), slot3_0(slot0.z, slot1.z))
end

slot16_0.Min = function(slot0, slot1)
	return slot18_0(slot4_0(slot0.x, slot1.x), slot4_0(slot0.y, slot1.y), slot4_0(slot0.z, slot1.z))
end

slot16_0.Normalize = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0.x
	slot2 = slot0.y
	slot3 = slot0.z
	slot4 = slot2_0(slot1 * slot1 + slot2 * slot2 + slot3 * slot3)

	if slot4 > 1e-05 then
		return slot10_0({
			x = slot1 / slot4,
			y = slot2 / slot4,
			z = slot3 / slot4
		}, slot16_0)
	end

	return slot10_0({
		z = 0,
		x = 0,
		y = 0
	}, slot16_0)
end

slot16_0.SetNormalize = function(slot0)
	local slot1
	slot1 = slot2_0(slot0.x * slot0.x + slot0.y * slot0.y + slot0.z * slot0.z)

	if slot1 > 1e-05 then
		slot0.x = slot0.x / slot1
		slot0.y = slot0.y / slot1
		slot0.z = slot0.z / slot1
	else
		slot0.x = 0
		slot0.y = 0
		slot0.z = 0
	end

	return slot0
end

slot16_0.SqrMagnitude = function(slot0)
	return slot0.x * slot0.x + slot0.y * slot0.y + slot0.z * slot0.z
end

slot19_0 = slot16_0.Dot

slot16_0.Angle = function(slot0, slot1)
	return slot1_0(slot5_0(slot19_0(slot0:Normalize(), slot1:Normalize()), -1, 1)) * slot14_0
end

slot16_0.ClampMagnitude = function(slot0, slot1)
	if slot0:SqrMagnitude() > slot1 * slot1 then
		slot0:SetNormalize()
		slot0:Mul(slot1)
	end

	return slot0
end

slot16_0.OrthoNormalize = function(slot0, slot1, slot2)
	slot0:SetNormalize()
	slot1:Sub(slot1:Project(slot0))
	slot1:SetNormalize()

	if slot2 == nil then
		return slot0, slot1
	end

	slot2:Sub(slot2:Project(slot0))
	slot2:Sub(slot2:Project(slot1))
	slot2:SetNormalize()

	return slot0, slot1, slot2
end

slot16_0.MoveTowards = function(slot0, slot1, slot2)
	local slot3, slot4, slot6
	slot3 = slot1 - slot0
	slot4 = slot3:SqrMagnitude()

	if slot4 > slot2 * slot2 then
		slot6 = slot2_0(slot4)

		if slot6 > 1e-06 then
			slot3:Mul(slot2 / slot6)
			slot3:Add(slot0)

			return slot3
		else
			return slot0:Clone()
		end
	end

	return slot1:Clone()
end

ClampedMove = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1 - slot0

	if slot3 > 0 then
		return slot0 + slot4_0(slot3, slot2)
	else
		return slot0 - slot4_0(-slot3, slot2)
	end
end

slot20_0 = 0.7071067811865476

slot21_0 = function(slot0)
	local slot1, slot3
	slot1 = slot18_0()

	if slot20_0 < slot8_0(slot0.z) then
		slot3 = 1 / slot2_0(slot0.y * slot0.y + slot0.z * slot0.z)
		slot1.x = 0
		slot1.y = -slot0.z * slot3
		slot1.z = slot0.y * slot3
	else
		slot3 = 1 / slot2_0(slot0.x * slot0.x + slot0.y * slot0.y)
		slot1.x = -slot0.y * slot3
		slot1.y = slot0.x * slot3
		slot1.z = 0
	end

	return slot1
end

slot16_0.RotateTowards = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12
	slot4 = slot0:Magnitude()
	slot5 = slot1:Magnitude()

	if slot4 > 1e-06 and slot5 > 1e-06 then
		slot6 = slot0 / slot4
		slot7 = slot1 / slot5
		slot8 = slot19_0(slot6, slot7)

		if slot8 > 0.999999 then
			return slot16_0.MoveTowards(slot0, slot1, slot3)
		elseif slot8 < -0.999999 then
			slot11 = Quaternion.AngleAxis(slot2 * slot14_0, slot21_0(slot6)):MulVec3(slot6)

			slot11:Mul(ClampedMove(slot4, slot5, slot3))

			return slot11
		else
			slot9 = slot1_0(slot8)
			slot10 = slot16_0.Cross(slot6, slot7)

			slot10:SetNormalize()

			slot12 = Quaternion.AngleAxis(slot4_0(slot2, slot9) * slot14_0, slot10):MulVec3(slot6)

			slot12:Mul(ClampedMove(slot4, slot5, slot3))

			return slot12
		end
	end

	return slot16_0.MoveTowards(slot0, slot1, slot3)
end

slot16_0.SmoothDamp = function(slot0, slot1, slot2, slot3)
	local slot5, slot6, slot7, slot8, slot9, slot11, slot12, slot13
	slot5 = Time.deltaTime
	slot3 = slot3_0(0.0001, slot3)
	slot6 = 2 / slot3
	slot7 = slot6 * slot5
	slot8 = 1 / (1 + slot7 + 0.48 * slot7 * slot7 + 0.235 * slot7 * slot7 * slot7)
	slot9 = slot1:Clone()
	slot11 = slot0 - slot1

	slot11:ClampMagnitude(Mathf.Infinity * slot3)

	slot12 = (slot2 + slot11 * slot6) * slot5
	slot2 = (slot2 - slot12 * slot6) * slot8
	slot13 = slot0 - slot11 + (slot11 + slot12) * slot8

	if slot16_0.Dot(slot9 - slot0, slot13 - slot9) > 0 then
		slot13 = slot9

		slot2:Set(0, 0, 0)
	end

	return slot13, slot2
end

slot16_0.Scale = function(slot0, slot1)
	return slot18_0(slot0.x * slot1.x, slot0.y * slot1.y, slot0.z * slot1.z)
end

slot16_0.Cross2 = function(slot0, slot1)
	slot2 = slot0
	slot0.z = slot2.x * slot1.y - slot2.y * slot1.x
	slot0.y = slot2.z * slot1.x - slot2.x * slot1.z
	slot0.x = slot2.y * slot1.z - slot2.z * slot1.y

	return slot0
end

slot16_0.Cross = function(slot0, slot1)
	return slot18_0(slot0.y * slot1.z - slot0.z * slot1.y, slot0.z * slot1.x - slot0.x * slot1.z, slot0.x * slot1.y - slot0.y * slot1.x)
end

slot16_0.Equals = function(slot0, slot1)
	return slot0.x == slot1.x and slot0.y == slot1.y and slot0.z == slot1.z
end

slot16_0.EqualZero = function(slot0)
	return slot0.x * slot0.x + slot0.y * slot0.y + slot0.z * slot0.z < 1e-10
end

slot16_0.Reflect = function(slot0, slot1)
	slot1 = slot1 * -2 * slot19_0(slot1, slot0)

	slot1:Add(slot0)

	return slot1
end

slot16_0.Project = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot1:SqrMagnitude()

	if slot2 < 1.175494e-38 then
		return slot18_0(0, 0, 0)
	end

	slot4 = slot1:Clone()

	slot4:Mul(slot19_0(slot0, slot1) / slot2)

	return slot4
end

slot16_0.ProjectOnPlane = function(slot0, slot1)
	local slot2
	slot2 = slot16_0.Project(slot0, slot1)

	slot2:Mul(-1)
	slot2:Add(slot0)

	return slot2
end

slot16_0.Slerp = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot15
	slot3, slot4, slot5, slot6 = nil

	if slot2 <= 0 then
		return slot0:Clone()
	elseif slot2 >= 1 then
		return slot1:Clone()
	end

	slot7 = slot1:Clone()
	slot8 = slot0:Clone()
	slot9 = slot1:Magnitude()
	slot10 = slot0:Magnitude()

	slot7:Div(slot9)
	slot8:Div(slot10)

	slot11 = (slot9 - slot10) * slot2 + slot10
	slot12 = slot8.x * slot7.x + slot8.y * slot7.y + slot8.z * slot7.z

	if slot12 > 0.999999 then
		slot5 = 1 - slot2
		slot6 = slot2
	elseif slot12 < -0.999999 then
		slot15 = Quaternion.AngleAxis(180 * slot2, slot21_0(slot0)):MulVec3(slot0)

		slot15:Mul(slot11)

		return slot15
	else
		slot3 = slot1_0(slot12)
		slot4 = slot7_0(slot3)
		slot5 = slot7_0((1 - slot2) * slot3) / slot4
		slot6 = slot7_0(slot2 * slot3) / slot4
	end

	slot8:Mul(slot5)
	slot7:Mul(slot6)
	slot7:Add(slot8)
	slot7:Mul(slot11)

	return slot7
end

slot16_0.Mul = function(slot0, slot1)
	if slot13_0(slot1) == "number" then
		slot0.x = slot0.x * slot1
		slot0.y = slot0.y * slot1
		slot0.z = slot0.z * slot1
	else
		slot0:MulQuat(slot1)
	end

	return slot0
end

slot16_0.Div = function(slot0, slot1)
	slot0.x = slot0.x / slot1
	slot0.y = slot0.y / slot1
	slot0.z = slot0.z / slot1

	return slot0
end

slot16_0.Add = function(slot0, slot1)
	slot0.x = slot0.x + slot1.x
	slot0.y = slot0.y + slot1.y
	slot0.z = slot0.z + slot1.z

	return slot0
end

slot16_0.Sub = function(slot0, slot1)
	slot0.x = slot0.x - slot1.x
	slot0.y = slot0.y - slot1.y
	slot0.z = slot0.z - slot1.z

	return slot0
end

slot16_0.MulQuat = function(slot0, slot1)
	slot2 = slot1.x * 2
	slot3 = slot1.y * 2
	slot4 = slot1.z * 2
	slot5 = slot1.x * slot2
	slot6 = slot1.y * slot3
	slot7 = slot1.z * slot4
	slot8 = slot1.x * slot3
	slot9 = slot1.x * slot4
	slot10 = slot1.y * slot4
	slot11 = slot1.w * slot2
	slot12 = slot1.w * slot3
	slot13 = slot1.w * slot4

	slot0:Set((1 - (slot6 + slot7)) * slot0.x + (slot8 - slot13) * slot0.y + (slot9 + slot12) * slot0.z, (slot8 + slot13) * slot0.x + (1 - (slot5 + slot7)) * slot0.y + (slot10 - slot11) * slot0.z, (slot9 - slot12) * slot0.x + (slot10 + slot11) * slot0.y + (1 - (slot5 + slot6)) * slot0.z)

	return slot0
end

slot16_0.AngleAroundAxis = function(slot0, slot1, slot2)
	slot0 = slot0 - slot16_0.Project(slot0, slot2)
	slot1 = slot1 - slot16_0.Project(slot1, slot2)

	return slot16_0.Angle(slot0, slot1) * (slot16_0.Dot(slot2, slot16_0.Cross(slot0, slot1)) < 0 and -1 or 1)
end

slot16_0.__tostring = function(slot0)
	return "[" .. slot0.x .. "," .. slot0.y .. "," .. slot0.z .. "]"
end

slot16_0.__div = function(slot0, slot1)
	return slot18_0(slot0.x / slot1, slot0.y / slot1, slot0.z / slot1)
end

slot16_0.__mul = function(slot0, slot1)
	local slot2
	if slot13_0(slot1) == "number" then
		return slot18_0(slot0.x * slot1, slot0.y * slot1, slot0.z * slot1)
	else
		slot2 = slot0:Clone()

		slot2:MulQuat(slot1)

		return slot2
	end
end

slot16_0.__add = function(slot0, slot1)
	return slot18_0(slot0.x + slot1.x, slot0.y + slot1.y, slot0.z + slot1.z)
end

slot16_0.__sub = function(slot0, slot1)
	return slot18_0(slot0.x - slot1.x, slot0.y - slot1.y, slot0.z - slot1.z)
end

slot16_0.__unm = function(slot0)
	return slot18_0(-slot0.x, -slot0.y, -slot0.z)
end

slot16_0.__eq = function(slot0, slot1)
	return (slot0.x - slot1.x) * (slot0.x - slot1.x) + (slot0.y - slot1.y) * (slot0.y - slot1.y) + (slot0.z - slot1.z) * (slot0.z - slot1.z) < 1e-10
end

slot17_0.up = function()
	return slot18_0(0, 1, 0)
end

slot17_0.down = function()
	return slot18_0(0, -1, 0)
end

slot17_0.right = function()
	return slot18_0(1, 0, 0)
end

slot17_0.left = function()
	return slot18_0(-1, 0, 0)
end

slot17_0.forward = function()
	return slot18_0(0, 0, 1)
end

slot17_0.back = function()
	return slot18_0(0, 0, -1)
end

slot17_0.zero = function()
	return slot18_0(0, 0, 0)
end

slot17_0.one = function()
	return slot18_0(1, 1, 1)
end

slot17_0.magnitude = slot16_0.Magnitude
slot17_0.normalized = slot16_0.Normalize
slot17_0.sqrMagnitude = slot16_0.SqrMagnitude
UnityEngine.Vector3 = slot16_0

slot10_0(slot16_0, slot16_0)

return slot16_0
