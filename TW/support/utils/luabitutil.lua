local slot0_0, slot1_0, slot2_0
slot0_0 = {
	[0] = "0",
	"1",
	"2",
	"3",
	"4",
	"5",
	"6",
	"7",
	"8",
	"9",
	"A",
	"B",
	"C",
	"D",
	"E",
	"F",
	"G"
}

slot1_0 = function(slot0)
	for slot4, slot5 in pairs(slot0_0) do
		if slot5 == slot0 then
			return slot4
		end
	end

	return 0
end

slot2_0 = function(slot0, slot1_1)
	local slot3, slot2_1
	slot2_1 = function(slot0, slot1)
		if slot0 < slot1_1 then
			table.insert(slot1, slot0)
		else
			slot2_1(math.floor(slot0 / slot1_1), slot1)
			table.insert(slot1, slot0 % slot1_1)
		end
	end

	slot3 = {}

	slot2_1(slot0, slot3)

	return slot3
end

ConvertDec2X = function(slot0, slot1)
	local slot3
	slot3 = ""

	for slot7, slot8 in ipairs(slot2_0(slot0, slot1)) do
		slot3 = slot3 .. slot0_0[slot8]
	end

	return slot3
end

ConvertStr2Dec = function(slot0, slot1)
	local slot2, slot4, slot5
	slot2 = {}
	slot4 = string.len(slot0)

	while slot4 > 0 do
		slot2[#slot2 + 1] = slot1_0(string.sub(slot0, slot4, slot4))
		slot4 = slot4 - 1
	end

	slot5 = 0

	for slot9, slot10 in ipairs(slot2) do
		slot5 = slot5 + slot10 * math.pow(slot1, slot9 - 1)
	end

	return slot5
end
