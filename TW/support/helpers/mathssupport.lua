local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
uuid = function()
	return string.gsub("xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx", "[xy]", function (slot0)
		return string.format("%x", slot0 == "x" and math.random(0, 15) or math.random(8, 11))
	end)
end

map = function(slot0, slot1, slot2, slot3, slot4)
	return (slot0 - slot1) / (slot2 - slot1) * (slot4 - slot3) + slot3
end

shuffle = function(slot0)
	local slot6
	for slot4 = #slot0, 2, -1 do
		slot5 = math.random(slot4)
		slot6 = slot0[slot4]
		slot0[slot4] = slot0[slot5]
		slot0[slot5] = slot6
	end
end

slot0_0 = math.floor
slot1_0 = math.abs

math.round = function(slot0)
	return slot0_0(slot0 + 0.5)
end

math.sign = function(slot0)
	return slot0 > 0 and 1 or slot0 < 0 and -1 or 0
end

math.clamp = function(slot0, slot1, slot2)
	if slot0 < slot1 then
		slot0 = slot1
	elseif slot2 < slot0 then
		slot0 = slot2
	end

	return slot0
end

slot2_0 = math.clamp

math.lerp = function(slot0, slot1, slot2)
	return slot0 + (slot1 - slot0) * slot2_0(slot2, 0, 1)
end

math.Repeat = function(slot0, slot1)
	return slot0 - slot0_0(slot0 / slot1) * slot1
end

math.LerpAngle = function(slot0, slot1, slot2)
	local slot3
	slot3 = math.Repeat(slot1 - slot0, 360)

	if slot3 > 180 then
		slot3 = slot3 - 360
	end

	return slot0 + slot3 * slot2_0(slot2, 0, 1)
end

math.MoveTowards = function(slot0, slot1, slot2)
	if slot1_0(slot1 - slot0) <= slot2 then
		return slot1
	end

	return slot0 + math.sign(slot1 - slot0) * slot2
end

math.DeltaAngle = function(slot0, slot1)
	local slot2
	slot2 = math.Repeat(slot1 - slot0, 360)

	if slot2 > 180 then
		slot2 = slot2 - 360
	end

	return slot2
end

math.MoveTowardsAngle = function(slot0, slot1, slot2)
	return math.MoveTowards(slot0, slot0 + math.DeltaAngle(slot0, slot1), slot2)
end

math.Approximately = function(slot0, slot1)
	return slot1_0(slot1 - slot0) < math.max(1e-06 * math.max(slot1_0(slot0), slot1_0(slot1)), 1.121039e-44)
end

math.InverseLerp = function(slot0, slot1, slot2)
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

math.PingPong = function(slot0, slot1)
	return slot1 - slot1_0(math.Repeat(slot0, slot1 * 2) - slot1)
end

math.deg2Rad = math.pi / 180
math.rad2Deg = 180 / math.pi
math.epsilon = 1.401298e-45

math.Random = function(slot0, slot1)
	return math.random() * (slot1 - slot0) + slot0
end

math.isnan = function(slot0)
	return slot0 ~= slot0
end

slot3_0 = math.pi
slot4_0 = 2 * math.pi
slot5_0 = math.pi / 2

math.sin16 = function(slot0)
	local slot1
	slot1 = nil

	if slot0 < 0 or slot4_0 <= slot0 then
		slot0 = slot0 - slot0_0(slot0 / slot4_0) * slot4_0
	end

	if slot0 < slot3_0 then
		if slot5_0 < slot0 then
			slot0 = slot3_0 - slot0
		end
	else
		slot0 = slot0 > slot3_0 + slot5_0 and slot0 - slot4_0 or slot3_0 - slot0
	end

	slot1 = slot0 * slot0

	return slot0 * (((((-2.39e-08 * slot1 + 2.7526e-06) * slot1 - 0.000198409) * slot1 + 0.0083333315) * slot1 - 0.1666666664) * slot1 + 1)
end

math.atan16 = function(slot0)
	local slot1
	slot1 = nil

	if slot1_0(slot0) > 1 then
		slot0 = 1 / slot0
		slot1 = slot0 * slot0
		slot1 = -((((((((0.0028662257 * slot1 - 0.0161657367) * slot1 + 0.0429096138) * slot1 - 0.07528964) * slot1 + 0.1065626393) * slot1 - 0.1420889944) * slot1 + 0.1999355085) * slot1 - 0.3333314528) * slot1 + 1) * slot0

		if FLOATSIGNBITSET(slot0) then
			return slot1 - slot5_0
		else
			return slot1 + slot5_0
		end
	else
		slot1 = slot0 * slot0

		return ((((((((0.0028662257 * slot1 - 0.0161657367) * slot1 + 0.0429096138) * slot1 - 0.07528964) * slot1 + 0.1065626393) * slot1 - 0.1420889944) * slot1 + 0.1999355085) * slot1 - 0.3333314528) * slot1 + 1) * slot0
	end
end

getExpPercent = function(slot0, slot1, slot2)
	return (slot0 - slot1) / (slot2 - slot1) / 100
end

intProperties = function(slot0)
	for slot4, slot5 in pairs(slot0) do
		slot0[slot4] = calcFloor(slot5)
	end

	return slot0
end

defaultValue = function(slot0, slot1)
	if slot0 == nil then
		return slot1
	else
		return slot0
	end
end

calcFloor = function(slot0)
	return math.floor(slot0 + 1e-09)
end

getCompareFuncByPunctuation = function(slot0)
	local slot1
	slot1 = math.compareFuncList
	slot1 = slot1 or {
		["="] = function (slot0, slot1)
			return slot0 == slot1
		end,
		["=="] = function (slot0, slot1)
			return slot0 == slot1
		end,
		[">="] = function (slot0, slot1)
			return slot1 <= slot0
		end,
		["<="] = function (slot0, slot1)
			return slot0 <= slot1
		end,
		[">"] = function (slot0, slot1)
			return slot1 < slot0
		end,
		["<"] = function (slot0, slot1)
			return slot0 < slot1
		end,
		["!="] = function (slot0, slot1)
			return slot0 ~= slot1
		end,
		["~="] = function (slot0, slot1)
			return slot0 ~= slot1
		end
	}
	math.compareFuncList = slot1

	return slot1[slot0]
end

getArithmeticFuncByOperator = function(slot0)
	local slot1
	slot1 = math.arithmeticFuncList
	slot1 = slot1 or {
		["+"] = function (slot0, slot1)
			return slot0 + slot1
		end,
		["-"] = function (slot0, slot1)
			return slot0 - slot1
		end,
		["*"] = function (slot0, slot1)
			return slot0 * slot1
		end,
		["/"] = function (slot0, slot1)
			return slot0 / slot1
		end
	}
	math.arithmeticFuncList = slot1

	return slot1[slot0]
end
