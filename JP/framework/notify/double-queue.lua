local slot2, slot0_0, slot3_0, slot4_0
slot0_0 = setmetatable
slot2 = {}
slot3_0 = {
	__index = slot2
}

slot4_0 = function(slot0)
	while slot0.first <= slot0.last do
		if slot0.data[slot0.first] then
			return true
		end

		slot0.first = slot0.first + 1
	end
end

slot2.is_empty = function(slot0)
	return slot0.last < slot0.first
end

slot2.push_front = function(slot0, slot1)
	if slot0.data_position[slot1] then
		return
	end

	slot0.first = slot0.first - 1
	slot0.data[slot0.first] = slot1
	slot0.data_position[slot1] = slot0.first
end

slot2.push_back = function(slot0, slot1)
	if slot0.data_position[slot1] then
		return
	end

	slot0.last = slot0.last + 1
	slot0.data[slot0.last] = slot1
	slot0.data_position[slot1] = slot0.last
end

slot2.get_iterator = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.first

	return function ()
		local slot0
		while slot1_1 <= slot0_1.last do
			slot0 = slot0_1.data[slot1_1]
			slot1_1 = slot1_1 + 1

			if slot0 then
				return slot0
			end
		end
	end
end

slot2.remove = function(slot0, slot1)
	if not slot0.data_position[slot1] then
		return
	end

	slot0.data[slot0.data_position[slot1]] = nil
	slot0.data_position[slot1] = nil

	slot4_0(slot0)
end

return {
	New = function ()
		return slot0_0({
			first = 1,
			last = 0,
			data = {},
			data_position = {}
		}, slot3_0)
	end
}
