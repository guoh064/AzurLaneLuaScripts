local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = rawget
slot1_0 = setmetatable
slot2_0 = type
slot3_0 = Mathf
slot4_0 = {}
slot5_0 = tolua.initget(slot4_0)

slot4_0.__index = function(slot0, slot1)
	local slot2
	slot2 = slot0_0(slot4_0, slot1)

	if slot2 == nil then
		slot2 = slot0_0(slot5_0, slot1)

		if slot2 ~= nil then
			return slot2(slot0)
		end
	end

	return slot2
end

slot4_0.__call = function(slot0, slot1, slot2, slot3, slot4)
	local slot6, slot7
	slot6 = {}
	slot7 = slot1 or 0
	slot6.r = slot7
	slot7 = slot2 or 0
	slot6.g = slot7
	slot7 = slot3 or 0
	slot6.b = slot7
	slot6.a = slot4 or 1

	return slot1_0(slot6, slot4_0)
end

slot4_0.New = function(slot0, slot1, slot2, slot3)
	local slot5, slot6
	slot5 = {}
	slot6 = slot0 or 0
	slot5.r = slot6
	slot6 = slot1 or 0
	slot5.g = slot6
	slot6 = slot2 or 0
	slot5.b = slot6
	slot5.a = slot3 or 1

	return slot1_0(slot5, slot4_0)
end

slot4_0.Set = function(slot0, slot1, slot2, slot3, slot4)
	slot0.r = slot1
	slot0.g = slot2
	slot0.b = slot3
	slot0.a = slot4 or 1
end

slot4_0.Get = function(slot0)
	return slot0.r, slot0.g, slot0.b, slot0.a
end

slot4_0.Equals = function(slot0, slot1)
	return slot0.r == slot1.r and slot0.g == slot1.g and slot0.b == slot1.b and slot0.a == slot1.a
end

slot4_0.Lerp = function(slot0, slot1, slot2)
	slot2 = slot3_0.Clamp01(slot2)

	return slot4_0.New(slot0.r + slot2 * (slot1.r - slot0.r), slot0.g + slot2 * (slot1.g - slot0.g), slot0.b + slot2 * (slot1.b - slot0.b), slot0.a + slot2 * (slot1.a - slot0.a))
end

slot4_0.LerpUnclamped = function(slot0, slot1, slot2)
	return slot4_0.New(slot0.r + slot2 * (slot1.r - slot0.r), slot0.g + slot2 * (slot1.g - slot0.g), slot0.b + slot2 * (slot1.b - slot0.b), slot0.a + slot2 * (slot1.a - slot0.a))
end

slot4_0.HSVToRGB = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot14
	if slot3 then
		-- Nothing
	end

	slot3 = true
	slot4 = slot4_0.New(1, 1, 1, 1)

	if slot1 == 0 then
		slot4.r = slot2
		slot4.g = slot2
		slot4.b = slot2

		return slot4
	end

	if slot2 == 0 then
		slot4.r = 0
		slot4.g = 0
		slot4.b = 0

		return slot4
	end

	slot4.r = 0
	slot4.g = 0
	slot4.b = 0
	slot5 = slot1
	slot6 = slot2
	slot7 = slot0 * 6
	slot8 = slot3_0.Floor(slot7)
	slot9 = slot7 - slot8
	slot10 = slot6 * (1 - slot5)
	slot11 = slot6 * (1 - slot5 * slot9)
	slot12 = slot6 * (1 - slot5 * (1 - slot9))
	slot14 = slot8 + 1

	if slot14 == 0 then
		slot4.r = slot6
		slot4.g = slot10
		slot4.b = slot11
	elseif slot14 == 1 then
		slot4.r = slot6
		slot4.g = slot12
		slot4.b = slot10
	elseif slot14 == 2 then
		slot4.r = slot11
		slot4.g = slot6
		slot4.b = slot10
	elseif slot14 == 3 then
		slot4.r = slot10
		slot4.g = slot6
		slot4.b = slot12
	elseif slot14 == 4 then
		slot4.r = slot10
		slot4.g = slot11
		slot4.b = slot6
	elseif slot14 == 5 then
		slot4.r = slot12
		slot4.g = slot10
		slot4.b = slot6
	elseif slot14 == 6 then
		slot4.r = slot6
		slot4.g = slot10
		slot4.b = slot11
	elseif slot14 == 7 then
		slot4.r = slot6
		slot4.g = slot12
		slot4.b = slot10
	end

	if not slot3 then
		slot4.r = slot3_0.Clamp(slot4.r, 0, 1)
		slot4.g = slot3_0.Clamp(slot4.g, 0, 1)
		slot4.b = slot3_0.Clamp(slot4.b, 0, 1)
	end

	return slot4
end

slot6_0 = function(slot0, slot1, slot2, slot3)
	local slot4, slot6, slot7
	slot4 = slot1

	if slot4 ~= 0 then
		slot5 = 0
		slot6 = slot4 - (slot3 < slot2 and slot3 or slot2)
		slot7 = 0
		slot8 = 0

		if slot6 ~= 0 then
			slot8 = slot6 / slot4
			slot7 = slot0 + (slot2 - slot3) / slot6
		else
			slot8 = 0
			slot7 = slot0 + slot2 - slot3
		end

		slot7 = slot7 / 6

		if slot7 < 0 then
			slot7 = slot7 + 1
		end

		return slot7, slot8, slot4
	end

	return 0, 0, slot4
end

slot4_0.RGBToHSV = function(slot0)
	if slot0.g < slot0.b and slot0.r < slot0.b then
		return slot6_0(4, slot0.b, slot0.r, slot0.g)
	elseif slot0.r < slot0.g then
		return slot6_0(2, slot0.g, slot0.b, slot0.r)
	else
		return slot6_0(0, slot0.r, slot0.g, slot0.b)
	end
end

slot4_0.GrayScale = function(slot0)
	return 0.299 * slot0.r + 0.587 * slot0.g + 0.114 * slot0.b
end

slot4_0.NewHex = function(slot0)
	local slot1
	if string.sub(slot0, 1, 1) == "#" then
		slot0 = string.sub(slot0, 2)
	end

	slot0 = string.upper(slot0)
	slot1 = {}

	for slot5 = 1, 4 do
		if slot5 + slot5 > #slot0 then
			slot1[slot5] = 1
		else
			slot1[slot5] = tonumber(string.sub(slot0, slot5 + slot5 - 1, slot5 + slot5), 16) / 255
		end
	end

	return slot4_0.New(unpack(slot1))
end

slot4_0.ToHex = function(slot0, slot1)
	return slot1 and string.format("%.2X%.2X%.2X%.2X", slot0.r * 255, slot0.g * 255, slot0.b * 255, slot0.a * 255) or string.format("%.2X%.2X%.2X", slot0.r * 255, slot0.g * 255, slot0.b * 255)
end

slot4_0.__tostring = function(slot0)
	return string.format("RGBA(%f,%f,%f,%f)", slot0.r, slot0.g, slot0.b, slot0.a)
end

slot4_0.__add = function(slot0, slot1)
	return slot4_0.New(slot0.r + slot1.r, slot0.g + slot1.g, slot0.b + slot1.b, slot0.a + slot1.a)
end

slot4_0.__sub = function(slot0, slot1)
	return slot4_0.New(slot0.r - slot1.r, slot0.g - slot1.g, slot0.b - slot1.b, slot0.a - slot1.a)
end

slot4_0.__mul = function(slot0, slot1)
	if slot2_0(slot1) == "number" then
		return slot4_0.New(slot0.r * slot1, slot0.g * slot1, slot0.b * slot1, slot0.a * slot1)
	elseif getmetatable(slot1) == slot4_0 then
		return slot4_0.New(slot0.r * slot1.r, slot0.g * slot1.g, slot0.b * slot1.b, slot0.a * slot1.a)
	end
end

slot4_0.__div = function(slot0, slot1)
	return slot4_0.New(slot0.r / slot1, slot0.g / slot1, slot0.b / slot1, slot0.a / slot1)
end

slot4_0.__eq = function(slot0, slot1)
	return slot0.r == slot1.r and slot0.g == slot1.g and slot0.b == slot1.b and slot0.a == slot1.a
end

slot5_0.red = function()
	return slot4_0.New(1, 0, 0, 1)
end

slot5_0.green = function()
	return slot4_0.New(0, 1, 0, 1)
end

slot5_0.blue = function()
	return slot4_0.New(0, 0, 1, 1)
end

slot5_0.white = function()
	return slot4_0.New(1, 1, 1, 1)
end

slot5_0.black = function()
	return slot4_0.New(0, 0, 0, 1)
end

slot5_0.yellow = function()
	return slot4_0.New(1, 0.9215686, 0.01568628, 1)
end

slot5_0.cyan = function()
	return slot4_0.New(0, 1, 1, 1)
end

slot5_0.magenta = function()
	return slot4_0.New(1, 0, 1, 1)
end

slot5_0.gray = function()
	return slot4_0.New(0.5, 0.5, 0.5, 1)
end

slot5_0.clear = function()
	return slot4_0.New(0, 0, 0, 0)
end

slot5_0.buttonDisabled = function()
	return slot4_0.New(0.7843137254901961, 0.7843137254901961, 0.7843137254901961, 0.5)
end

slot5_0.ReisalinGold = function()
	return slot4_0.New(1, 0.90196, 0.50196, 1)
end

slot5_0.gamma = function(slot0)
	return slot4_0.New(slot3_0.LinearToGammaSpace(slot0.r), slot3_0.LinearToGammaSpace(slot0.g), slot3_0.LinearToGammaSpace(slot0.b), slot0.a)
end

slot5_0.linear = function(slot0)
	return slot4_0.New(slot3_0.GammaToLinearSpace(slot0.r), slot3_0.GammaToLinearSpace(slot0.g), slot3_0.GammaToLinearSpace(slot0.b), slot0.a)
end

slot5_0.maxColorComponent = function(slot0)
	return slot3_0.Max(slot3_0.Max(slot0.r, slot0.g), slot0.b)
end

slot5_0.grayscale = slot4_0.GrayScale
UnityEngine.Color = slot4_0

slot1_0(slot4_0, slot4_0)

return slot4_0
