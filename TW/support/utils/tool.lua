local slot0_0
pg = pg or {}
slot0_0 = pg
slot0_0.Tool = class("Tool")

slot0_0.Tool.Seq = function(slot0)
	local slot1
	slot1 = {}

	for slot5 = 1, slot0 do
		slot1[slot5] = slot5
	end

	return slot1
end

slot0_0.Tool.Swap = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0[slot1]
	slot0[slot1] = slot0[slot2]
	slot0[slot2] = slot3
end

slot0_0.Tool.RandomMN = function(slot0, slot1)
	local slot2, slot3, slot4, slot9
	slot2 = {}
	slot3 = slot0_0.Tool.Seq(slot0)
	slot4 = #slot3

	for slot8 = 1, slot1 do
		slot9 = math.random(slot4)
		slot2[slot8] = slot3[slot9]

		slot0_0.Tool.Swap(slot3, slot9, slot4)

		slot4 = slot4 - 1
	end

	return slot2
end

slot0_0.Tool.FilterY = function(slot0)
	return Vector3(slot0.x, 0, slot0.z)
end

slot0_0.Tool.FilterZ = function(slot0)
	return Vector3(slot0.x, slot0.y, 0)
end

slot0_0.Tool.GetShortName = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot7, slot12, slot13, slot14
	if slot0 == nil or slot1 == nil then
		return
	end

	slot3 = slot0
	slot4 = {}
	slot5 = {}
	slot6 = #slot3
	slot7 = 0

	if slot2 == nil then
		slot2 = slot1 - 3
	end

	for slot11 = 1, slot6 do
		slot12 = string.byte(slot3, slot11)
		slot13 = 0

		if slot12 > 0 and slot12 <= 127 then
			slot13 = 1
		elseif slot12 >= 192 and slot12 < 223 then
			slot13 = 2
		elseif slot12 >= 224 and slot12 < 239 then
			slot13 = 3
		elseif slot12 >= 240 and slot12 <= 247 then
			slot13 = 4
		end

		slot14 = nil

		if slot13 > 0 then
			slot14 = string.sub(slot3, slot11, slot11 + slot13 - 1)
			slot11 = slot11 + slot13 - 1
		end

		if slot13 == 1 then
			slot7 = slot7 + 1

			table.insert(slot5, slot14)
			table.insert(slot4, 1)
		elseif slot13 > 1 then
			slot7 = slot7 + 2

			table.insert(slot5, slot14)
			table.insert(slot4, 2)
		end
	end

	if slot1 < slot7 then
		slot8 = ""
		slot9 = 0

		for slot13 = 1, #slot5 do
			slot8 = slot8 .. slot5[slot13]

			if slot2 <= slot9 + slot4[slot13] then
				break
			end
		end

		slot0 = slot8 .. "..."
	end

	return slot0
end

slot0_0.Tool.Distances = function(slot0, slot1, slot2, slot3)
	slot4 = slot0 / 180 * math.pi
	slot5 = slot2 / 180 * math.pi

	return 2 * math.asin(math.sqrt(math.pow(math.sin((slot4 - slot5) / 2), 2) + math.cos(slot4) * math.cos(slot5) * math.pow(math.sin((slot1 / 180 * math.pi - slot3 / 180 * math.pi) / 2), 2))) * 6378.137
end
