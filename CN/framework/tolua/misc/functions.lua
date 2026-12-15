local slot0_0, slot1_0, slot2_0
slot0_0 = require
slot1_0 = string
slot2_0 = table
int64.zero = int64.new(0, 0)
uint64.zero = uint64.new(0, 0)

slot1_0.split = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot0_1 = tostring(slot0_1)
	slot1_1 = tostring(slot1_1)

	if slot1_1 == "" then
		return false
	end

	slot2_1 = 0
	slot3 = {}

	for slot7, slot8 in function ()
		return slot1_0.find(slot0_1, slot1_1, slot2_1, true)
	end, nil, nil do
		slot2_0.insert(slot3, slot1_0.sub(slot0_1, slot2_1, slot7 - 1))

		slot2_1 = slot8 + 1
	end

	slot2_0.insert(slot3, slot1_0.sub(slot0_1, slot2_1))

	return slot3
end

import = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = nil
	slot3 = slot0
	slot4 = 1

	while true do
		if slot1_0.byte(slot0, slot4) ~= 46 then
			slot3 = slot1_0.sub(slot0, slot4)

			if slot2 and #slot2 > 0 then
				slot3 = slot2_0.concat(slot2, ".") .. "." .. slot3
			end

			break
		end

		slot4 = slot4 + 1

		if not slot2 then
			if not slot1 then
				slot5, slot1 = debug.getlocal(3, 1)
			end

			slot2 = slot1_0.split(slot1, ".")
		end

		slot2_0.remove(slot2, #slot2)
	end

	return slot0_0(slot3)
end

reimport = function(slot0)
	local slot1
	slot1 = package
	slot1.loaded[slot0] = nil
	slot1.preload[slot0] = nil

	return slot0_0(slot0)
end
