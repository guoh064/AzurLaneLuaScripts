local slot0, slot7, slot8, slot28, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0
slot0 = math
slot1_0 = slot0.sin
slot2_0 = slot0.cos
slot3_0 = slot0.acos
slot4_0 = slot0.asin
slot5_0 = slot0.sqrt
slot6_0 = slot0.min
slot7 = slot0.max
slot8 = slot0.sign
slot9_0 = slot0.atan2
slot10_0 = Mathf.Clamp
slot11_0 = slot0.abs
slot12_0 = setmetatable
slot13_0 = getmetatable
slot14_0 = rawget
slot15_0 = rawset
slot16_0 = Vector3
slot17_0 = Mathf.Rad2Deg
slot18_0 = 0.5 * Mathf.Deg2Rad
slot19_0 = slot16_0.forward
slot20_0 = slot16_0.up
slot21_0 = {
	2,
	3,
	1
}
slot22_0 = {}
slot23_0 = tolua.initget(slot22_0)

slot22_0.__index = function(slot0, slot1)
	local slot2
	slot2 = slot14_0(slot22_0, slot1)

	if slot2 == nil then
		slot2 = slot14_0(slot23_0, slot1)

		if slot2 ~= nil then
			return slot2(slot0)
		end
	end

	return slot2
end

slot22_0.__newindex = function(slot0, slot1, slot2)
	if slot1 == "eulerAngles" then
		slot0:SetEuler(slot2)
	else
		slot15_0(slot0, slot1, slot2)
	end
end

slot22_0.New = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = {}
	slot5 = slot0 or 0
	slot4.x = slot5
	slot5 = slot1 or 0
	slot4.y = slot5
	slot5 = slot2 or 0
	slot4.z = slot5
	slot4.w = slot3 or 0

	slot12_0(slot4, slot22_0)

	return slot4
end

slot24_0 = slot22_0.New

slot22_0.__call = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6
	slot5 = {}
	slot6 = slot1 or 0
	slot5.x = slot6
	slot6 = slot2 or 0
	slot5.y = slot6
	slot6 = slot3 or 0
	slot5.z = slot6
	slot5.w = slot4 or 0

	slot12_0(slot5, slot22_0)

	return slot5
end

slot22_0.Set = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot1 or 0
	slot0.x = slot5
	slot5 = slot2 or 0
	slot0.y = slot5
	slot5 = slot3 or 0
	slot0.z = slot5
	slot0.w = slot4 or 0
end

slot22_0.Clone = function(slot0)
	return slot24_0(slot0.x, slot0.y, slot0.z, slot0.w)
end

slot22_0.Get = function(slot0)
	return slot0.x, slot0.y, slot0.z, slot0.w
end

slot22_0.Dot = function(slot0, slot1)
	return slot0.x * slot1.x + slot0.y * slot1.y + slot0.z * slot1.z + slot0.w * slot1.w
end

slot22_0.Angle = function(slot0, slot1)
	local slot2
	slot2 = slot22_0.Dot(slot0, slot1)

	if slot2 < 0 then
		slot2 = -slot2
	end

	return slot3_0(slot6_0(slot2, 1)) * 2 * 57.29578
end

slot22_0.AngleAxis = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:Normalize()
	slot0 = slot0 * slot18_0
	slot3 = slot1_0(slot0)

	return slot24_0(slot2.x * slot3, slot2.y * slot3, slot2.z * slot3, slot2_0(slot0))
end

slot22_0.Equals = function(slot0, slot1)
	return slot0.x == slot1.x and slot0.y == slot1.y and slot0.z == slot1.z and slot0.w == slot1.w
end

slot22_0.Euler = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot0 = slot0 * 0.0087266462599716
	slot1 = slot1 * 0.0087266462599716
	slot2 = slot2 * 0.0087266462599716
	slot3 = slot1_0(slot0)
	slot0 = slot2_0(slot0)
	slot4 = slot1_0(slot1)
	slot1 = slot2_0(slot1)
	slot5 = slot1_0(slot2)
	slot2 = slot2_0(slot2)
	slot6 = {
		x = slot1 * slot3 * slot2 + slot4 * slot0 * slot5,
		y = slot4 * slot0 * slot2 - slot1 * slot3 * slot5,
		z = slot1 * slot0 * slot5 - slot4 * slot3 * slot2,
		w = slot1 * slot0 * slot2 + slot4 * slot3 * slot5
	}

	slot12_0(slot6, slot22_0)

	return slot6
end

slot22_0.SetEuler = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9
	if slot2 == nil and slot3 == nil then
		slot2 = slot1.y
		slot3 = slot1.z
		slot1 = slot1.x
	end

	slot1 = slot1 * 0.0087266462599716
	slot2 = slot2 * 0.0087266462599716
	slot3 = slot3 * 0.0087266462599716
	slot4 = slot1_0(slot1)
	slot5 = slot2_0(slot1)
	slot6 = slot1_0(slot2)
	slot7 = slot2_0(slot2)
	slot8 = slot1_0(slot3)
	slot9 = slot2_0(slot3)
	slot0.w = slot7 * slot5 * slot9 + slot6 * slot4 * slot8
	slot0.x = slot7 * slot4 * slot9 + slot6 * slot5 * slot8
	slot0.y = slot6 * slot5 * slot9 - slot7 * slot4 * slot8
	slot0.z = slot7 * slot5 * slot8 - slot6 * slot4 * slot9

	return slot0
end

slot22_0.Normalize = function(slot0)
	slot1 = slot0:Clone()

	slot1:SetNormalize()

	return slot1
end

slot22_0.SetNormalize = function(slot0)
	local slot1
	slot1 = slot0.x * slot0.x + slot0.y * slot0.y + slot0.z * slot0.z + slot0.w * slot0.w

	if slot1 ~= 1 and slot1 > 0 then
		slot1 = 1 / slot5_0(slot1)
		slot0.x = slot0.x * slot1
		slot0.y = slot0.y * slot1
		slot0.z = slot0.z * slot1
		slot0.w = slot0.w * slot1
	end
end

slot22_0.FromToRotation = function(slot0, slot1)
	local slot2
	slot2 = slot22_0.New()

	slot2:SetFromToRotation(slot0, slot1)

	return slot2
end

slot22_0.SetFromToRotation1 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot8
	slot3 = slot1:Normalize()
	slot4 = slot2:Normalize()
	slot5 = slot16_0.Dot(slot3, slot4)

	if slot5 > -0.999999 then
		slot6 = slot5_0((1 + slot5) * 2)
		slot8 = slot16_0.Cross(slot3, slot4) * 1 / slot6

		slot0:Set(slot8.x, slot8.y, slot8.z, slot6 * 0.5)
	elseif slot5 > 0.999999 then
		return slot24_0(0, 0, 0, 1)
	else
		slot6 = slot16_0.Cross(slot16_0.right, slot3)

		if slot6:SqrMagnitude() < 1e-06 then
			slot6 = slot16_0.Cross(slot16_0.forward, slot3)
		end

		slot0:Set(slot6.x, slot6.y, slot6.z, 0)

		return slot0
	end

	return slot0
end

slot25_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8
	slot2 = slot0[1][1] + slot0[2][2] + slot0[3][3]

	if slot2 > 0 then
		slot3 = slot5_0(slot2 + 1)
		slot1.w = 0.5 * slot3
		slot3 = 0.5 / slot3
		slot1.x = (slot0[3][2] - slot0[2][3]) * slot3
		slot1.y = (slot0[1][3] - slot0[3][1]) * slot3
		slot1.z = (slot0[2][1] - slot0[1][2]) * slot3

		slot1:SetNormalize()
	else
		slot3 = 1
		slot4 = {
			0,
			0,
			0
		}

		if slot0[1][1] < slot0[2][2] then
			slot3 = 2
		end

		if slot0[slot3][slot3] < slot0[3][3] then
			slot3 = 3
		end

		slot5 = slot21_0[slot3]
		slot6 = slot21_0[slot5]
		slot7 = slot0[slot3][slot3] - slot0[slot5][slot5] - slot0[slot6][slot6] + 1
		slot8 = 0.5 / slot5_0(slot7)
		slot4[slot3] = slot8 * slot7
		slot4[slot5] = (slot0[slot5][slot3] + slot0[slot3][slot5]) * slot8
		slot4[slot6] = (slot0[slot6][slot3] + slot0[slot3][slot6]) * slot8

		slot1:Set(slot4[1], slot4[2], slot4[3], (slot0[slot6][slot5] - slot0[slot5][slot6]) * slot8)
		slot1:SetNormalize()
	end
end

slot22_0.SetFromToRotation = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot17, slot18, slot19, slot23, slot24, slot25
	slot1 = slot1:Normalize()
	slot2 = slot2:Normalize()
	slot3 = slot16_0.Dot(slot1, slot2)

	if slot3 > 0.999999 then
		slot0:Set(0, 0, 0, 1)
	elseif slot3 < -0.999999 then
		slot4 = {
			0,
			slot1.z,
			slot1.y
		}
		slot5 = slot4[2] * slot4[2] + slot4[3] * slot4[3]

		if slot5 < 1e-06 then
			slot4[1] = -slot1.z
			slot4[2] = 0
			slot4[3] = slot1.x
			slot5 = slot4[1] * slot4[1] + slot4[3] * slot4[3]
		end

		slot6 = 1 / slot5_0(slot5)
		slot4[1] = slot4[1] * slot6
		slot4[2] = slot4[2] * slot6
		slot4[3] = slot4[3] * slot6
		slot7 = {
			0,
			0,
			0
		}
		slot7[1] = slot4[2] * slot1.z - slot4[3] * slot1.y
		slot7[2] = slot4[3] * slot1.x - slot4[1] * slot1.z
		slot7[3] = slot4[1] * slot1.y - slot4[2] * slot1.x
		slot11 = -slot1.x * slot1.y
		slot12 = -slot1.x * slot1.z
		slot13 = -slot1.y * slot1.z
		slot17 = slot7[1] * slot7[2]
		slot18 = slot7[1] * slot7[3]
		slot19 = slot7[2] * slot7[3]
		slot23 = -slot4[1] * slot4[2]
		slot24 = -slot4[1] * slot4[3]
		slot25 = -slot4[2] * slot4[3]

		slot25_0({
			{
				-slot1.x * slot1.x + slot7[1] * slot7[1] + -slot4[1] * slot4[1],
				slot11 + slot17 + slot23,
				slot12 + slot18 + slot24
			},
			{
				slot11 + slot17 + slot23,
				-slot1.y * slot1.y + slot7[2] * slot7[2] + -slot4[2] * slot4[2],
				slot13 + slot19 + slot25
			},
			{
				slot12 + slot18 + slot24,
				slot13 + slot19 + slot25,
				-slot1.z * slot1.z + slot7[3] * slot7[3] + -slot4[3] * slot4[3]
			}
		}, slot0)
	else
		slot4 = slot16_0.Cross(slot1, slot2)
		slot5 = (1 - slot3) / slot16_0.Dot(slot4, slot4)
		slot6 = slot5 * slot4.x
		slot7 = slot5 * slot4.z
		slot8 = slot6 * slot4.y
		slot9 = slot6 * slot4.z
		slot10 = slot7 * slot4.y

		slot25_0({
			{
				slot3 + slot6 * slot4.x,
				slot8 - slot4.z,
				slot9 + slot4.y
			},
			{
				slot8 + slot4.z,
				slot3 + slot5 * slot4.y * slot4.y,
				slot10 - slot4.x
			},
			{
				slot9 - slot4.y,
				slot10 + slot4.x,
				slot3 + slot7 * slot4.z
			}
		}, slot0)
	end
end

slot22_0.Inverse = function(slot0)
	local slot1
	slot1 = slot22_0.New()
	slot1.x = -slot0.x
	slot1.y = -slot0.y
	slot1.z = -slot0.z
	slot1.w = slot0.w

	return slot1
end

slot22_0.Lerp = function(slot0, slot1, slot2)
	local slot3
	slot2 = slot10_0(slot2, 0, 1)
	slot3 = {
		w = 1,
		z = 0,
		x = 0,
		y = 0
	}

	if slot22_0.Dot(slot0, slot1) < 0 then
		slot3.x = slot0.x + slot2 * (-slot1.x - slot0.x)
		slot3.y = slot0.y + slot2 * (-slot1.y - slot0.y)
		slot3.z = slot0.z + slot2 * (-slot1.z - slot0.z)
		slot3.w = slot0.w + slot2 * (-slot1.w - slot0.w)
	else
		slot3.x = slot0.x + (slot1.x - slot0.x) * slot2
		slot3.y = slot0.y + (slot1.y - slot0.y) * slot2
		slot3.z = slot0.z + (slot1.z - slot0.z) * slot2
		slot3.w = slot0.w + (slot1.w - slot0.w) * slot2
	end

	slot22_0.SetNormalize(slot3)
	slot12_0(slot3, slot22_0)

	return slot3
end

slot22_0.LookRotation = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot13
	slot2 = slot0:Magnitude()

	if slot2 < 1e-06 then
		error("error input forward to Quaternion.LookRotation" .. tostring(slot0))

		return nil
	end

	slot0 = slot0 / slot2
	slot3 = slot16_0.Cross(slot1 or slot20_0, slot0)

	slot3:SetNormalize()

	slot1 = slot16_0.Cross(slot0, slot3)
	slot3 = slot16_0.Cross(slot1, slot0)
	slot4 = slot3.x + slot1.y + slot0.z

	if slot4 > 0 then
		slot5, slot6, slot7, slot8 = nil
		slot4 = slot4 + 1
		slot9 = 0.5 / slot5_0(slot4)
		slot10 = slot24_0((slot1.z - slot0.y) * slot9, (slot0.x - slot3.z) * slot9, (slot3.y - slot1.x) * slot9, slot9 * slot4)

		slot10:SetNormalize()

		return slot10
	else
		slot5 = {
			{
				slot3.x,
				slot1.x,
				slot0.x
			},
			{
				slot3.y,
				slot1.y,
				slot0.y
			},
			{
				slot3.z,
				slot1.z,
				slot0.z
			}
		}
		slot6 = {
			0,
			0,
			0
		}
		slot7 = 1

		if slot3.x < slot1.y then
			slot7 = 2
		end

		if slot5[slot7][slot7] < slot0.z then
			slot7 = 3
		end

		slot8 = slot21_0[slot7]
		slot9 = slot21_0[slot8]
		slot10 = slot5[slot7][slot7] - slot5[slot8][slot8] - slot5[slot9][slot9] + 1
		slot11 = 0.5 / slot5_0(slot10)
		slot6[slot7] = slot11 * slot10
		slot6[slot8] = (slot5[slot8][slot7] + slot5[slot7][slot8]) * slot11
		slot6[slot9] = (slot5[slot9][slot7] + slot5[slot7][slot9]) * slot11
		slot13 = slot24_0(slot6[1], slot6[2], slot6[3], (slot5[slot9][slot8] - slot5[slot8][slot9]) * slot11)

		slot13:SetNormalize()

		return slot13
	end
end

slot22_0.SetIdentity = function(slot0)
	slot0.x = 0
	slot0.y = 0
	slot0.z = 0
	slot0.w = 1
end

slot26_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7
	slot3 = slot0.x * slot1.x + slot0.y * slot1.y + slot0.z * slot1.z + slot0.w * slot1.w

	if slot3 < 0 then
		slot3 = -slot3
		slot1 = slot12_0({
			x = -slot1.x,
			y = -slot1.y,
			z = -slot1.z,
			w = -slot1.w
		}, slot22_0)
	end

	if slot3 < 0.95 then
		slot4 = slot3_0(slot3)
		slot5 = 1 / slot1_0(slot4)
		slot6 = slot1_0((1 - slot2) * slot4) * slot5
		slot7 = slot1_0(slot2 * slot4) * slot5
		slot0 = {
			x = slot0.x * slot6 + slot1.x * slot7,
			y = slot0.y * slot6 + slot1.y * slot7,
			z = slot0.z * slot6 + slot1.z * slot7,
			w = slot0.w * slot6 + slot1.w * slot7
		}

		slot12_0(slot0, slot22_0)

		return slot0
	else
		slot0 = {
			x = slot0.x + slot2 * (slot1.x - slot0.x),
			y = slot0.y + slot2 * (slot1.y - slot0.y),
			z = slot0.z + slot2 * (slot1.z - slot0.z),
			w = slot0.w + slot2 * (slot1.w - slot0.w)
		}

		slot22_0.SetNormalize(slot0)
		slot12_0(slot0, slot22_0)

		return slot0
	end
end

slot22_0.Slerp = function(slot0, slot1, slot2)
	if slot2 < 0 then
		slot2 = 0
	elseif slot2 > 1 then
		slot2 = 1
	end

	return slot26_0(slot0, slot1, slot2)
end

slot22_0.RotateTowards = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot22_0.Angle(slot0, slot1)

	if slot3 == 0 then
		return slot1
	end

	return slot26_0(slot0, slot1, slot6_0(1, slot2 / slot3))
end

slot27_0 = function(slot0, slot1)
	return slot11_0(slot0 - slot1) < 1e-06
end

slot22_0.ToAngleAxis = function(slot0)
	local slot1, slot2
	slot1 = 2 * slot3_0(slot0.w)

	if slot27_0(slot1, 0) then
		return slot1 * 57.29578, slot16_0.New(1, 0, 0)
	end

	slot2 = 1 / slot5_0(1 - slot5_0(slot0.w))

	return slot1 * 57.29578, slot16_0.New(slot0.x * slot2, slot0.y * slot2, slot0.z * slot2)
end

slot28 = Mathf.PI
slot29_0 = slot28 * 0.5
slot30_0 = 2 * slot28
slot31_0 = -0.0001
slot32_0 = slot30_0 - 0.0001

slot33_0 = function(slot0)
	if slot0.x < slot31_0 then
		slot0.x = slot0.x + slot30_0
	elseif slot32_0 < slot0.x then
		slot0.x = slot0.x - slot30_0
	end

	if slot0.y < slot31_0 then
		slot0.y = slot0.y + slot30_0
	elseif slot32_0 < slot0.y then
		slot0.y = slot0.y - slot30_0
	end

	if slot0.z < slot31_0 then
		slot0.z = slot0.z + slot30_0
	elseif slot32_0 < slot0.z then
		slot0.z = slot0.z + slot30_0
	end
end

slot22_0.ToEulerAngles = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1 = slot0.x
	slot2 = slot0.y
	slot3 = slot0.z
	slot4 = slot0.w
	slot5 = 2 * (slot2 * slot3 - slot4 * slot1)

	if slot5 < 0.999 then
		if slot5 > -0.999 then
			slot6 = slot16_0.New(-slot4_0(slot5), slot9_0(2 * (slot1 * slot3 + slot4 * slot2), 1 - 2 * (slot1 * slot1 + slot2 * slot2)), slot9_0(2 * (slot1 * slot2 + slot4 * slot3), 1 - 2 * (slot1 * slot1 + slot3 * slot3)))

			slot33_0(slot6)
			slot6:Mul(slot17_0)

			return slot6
		else
			slot6 = slot16_0.New(slot29_0, slot9_0(2 * (slot1 * slot2 - slot4 * slot3), 1 - 2 * (slot2 * slot2 + slot3 * slot3)), 0)

			slot33_0(slot6)
			slot6:Mul(slot17_0)

			return slot6
		end
	else
		slot6 = slot16_0.New(-slot29_0, slot9_0(-2 * (slot1 * slot2 - slot4 * slot3), 1 - 2 * (slot2 * slot2 + slot3 * slot3)), 0)

		slot33_0(slot6)
		slot6:Mul(slot17_0)

		return slot6
	end
end

slot22_0.Forward = function(slot0)
	return slot0:MulVec3(slot19_0)
end

slot22_0.MulVec3 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14
	slot2 = slot16_0.New()
	slot3 = slot0.x * 2
	slot4 = slot0.y * 2
	slot5 = slot0.z * 2
	slot6 = slot0.x * slot3
	slot7 = slot0.y * slot4
	slot8 = slot0.z * slot5
	slot9 = slot0.x * slot4
	slot10 = slot0.x * slot5
	slot11 = slot0.y * slot5
	slot12 = slot0.w * slot3
	slot13 = slot0.w * slot4
	slot14 = slot0.w * slot5
	slot2.x = (1 - (slot7 + slot8)) * slot1.x + (slot9 - slot14) * slot1.y + (slot10 + slot13) * slot1.z
	slot2.y = (slot9 + slot14) * slot1.x + (1 - (slot6 + slot8)) * slot1.y + (slot11 - slot12) * slot1.z
	slot2.z = (slot10 - slot13) * slot1.x + (slot11 + slot12) * slot1.y + (1 - (slot6 + slot7)) * slot1.z

	return slot2
end

slot22_0.__mul = function(slot0, slot1)
	if slot22_0 == slot13_0(slot1) then
		return slot22_0.New(slot0.w * slot1.x + slot0.x * slot1.w + slot0.y * slot1.z - slot0.z * slot1.y, slot0.w * slot1.y + slot0.y * slot1.w + slot0.z * slot1.x - slot0.x * slot1.z, slot0.w * slot1.z + slot0.z * slot1.w + slot0.x * slot1.y - slot0.y * slot1.x, slot0.w * slot1.w - slot0.x * slot1.x - slot0.y * slot1.y - slot0.z * slot1.z)
	elseif slot16_0 == slot13_0(slot1) then
		return slot0:MulVec3(slot1)
	end
end

slot22_0.__unm = function(slot0)
	return slot22_0.New(-slot0.x, -slot0.y, -slot0.z, -slot0.w)
end

slot22_0.__eq = function(slot0, slot1)
	return slot22_0.Dot(slot0, slot1) > 0.999999
end

slot22_0.__tostring = function(slot0)
	return "[" .. slot0.x .. "," .. slot0.y .. "," .. slot0.z .. "," .. slot0.w .. "]"
end

slot23_0.identity = function()
	return slot24_0(0, 0, 0, 1)
end

slot23_0.eulerAngles = slot22_0.ToEulerAngles
UnityEngine.Quaternion = slot22_0

slot12_0(slot22_0, slot22_0)

return slot22_0
