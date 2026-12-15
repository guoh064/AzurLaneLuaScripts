local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
printf = function(slot0, ...)
	print(string.format(tostring(slot0), ...))
end

AssureTable = function(slot0)
	if type(slot0) ~= "table" then
		slot0 = {}
	end

	return slot0
end

checknumber = function(slot0, slot1)
	return tonumber(slot0, slot1) or 0
end

math.round = function(slot0)
	return math.floor(checknumber(slot0) + 0.5)
end

checkint = function(slot0)
	return math.round(checknumber(slot0))
end

handler = function(slot0_1, slot1_1)
	return function (...)
		return slot1_1(slot0_1, ...)
	end
end

handlerArg1 = function(slot0_1, slot1_1, slot2_1)
	return function (...)
		return slot1_1(slot0_1, slot2_1, ...)
	end
end

slot0_0 = print
slot1_0 = table.concat
slot2_0 = table.insert
slot3_0 = string.rep
slot4_0 = type
slot5_0 = pairs
slot6_0 = tostring
slot7_0 = next

print_r = function(slot0)
	local slot1_1, slot2_1
	if slot4_0(slot0) ~= "table" then
		slot0_0("root is not table")

		return
	end

	slot1_1 = {}
	slot2_1 = "."
	slot1_1[slot0] = slot2_1

	slot2_1 = function(slot0, slot1, slot2)
		local slot3, slot9, slot10
		slot3 = {}

		for slot7, slot8 in slot5_0(slot0) do
			slot9 = slot6_0(slot7)

			if slot1_1[slot8] then
				slot2_0(slot3, "+" .. slot9 .. " {" .. slot1_1[slot8] .. "}")
			elseif slot4_0(slot8) == "table" then
				slot10 = slot2 .. "." .. slot9
				slot1_1[slot8] = slot10

				slot2_0(slot3, "+" .. slot9 .. slot2_1(slot8, slot1 .. (slot7_0(slot0, slot7) and "|" or " ") .. slot3_0(" ", #slot9), slot10))
			else
				slot2_0(slot3, "+" .. slot9 .. " [" .. slot6_0(slot8) .. "]")
			end
		end

		return slot1_0(slot3, "\n" .. slot1)
	end

	slot0_0(slot2_1(slot0, "", ""))
end
