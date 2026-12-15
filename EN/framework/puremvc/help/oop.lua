string.split = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot0_1 = tostring(slot0_1)
	slot1_1 = tostring(slot1_1)

	if slot1_1 == "" then
		return false
	end

	slot2_1 = 0
	slot3 = {}

	for slot7, slot8 in function ()
		return string.find(slot0_1, slot1_1, slot2_1, true)
	end, nil, nil do
		table.insert(slot3, string.sub(slot0_1, slot2_1, slot7 - 1))

		slot2_1 = slot8 + 1
	end

	table.insert(slot3, string.sub(slot0_1, slot2_1))

	return slot3
end

import = function(slot0, slot1)
	local slot2, slot4
	slot2 = nil
	slot3 = slot0
	slot4 = 1

	while true do
		if string.byte(slot0, slot4) ~= 46 then
			slot3 = string.sub(slot0, slot4)

			if slot2 and #slot2 > 0 then
				slot3 = table.concat(slot2, ".") .. "." .. slot3
			end

			break
		end

		slot4 = slot4 + 1

		if not slot2 then
			if not slot1 then
				slot5, slot1 = debug.getlocal(3, 1)
			end

			slot2 = string.split(slot1, ".")
		end

		table.remove(slot2, #slot2)
	end

	return require(slot3)
end
