local slot0_0
slot0_0 = {
	funcs = {}
}
slot0_0.__index = slot0_0

slot0_0.__call = function(slot0, slot1)
	return slot0_0:new(slot1)
end

slot0_0.new = function(slot0, slot1, slot2)
	return setmetatable({
		_val = slot1,
		chained = slot2 or false
	}, slot0)
end

slot0_0.iter = function(slot0_1)
	if type(slot0_1) == "function" then
		return slot0_1
	end

	return coroutine.wrap(function ()
		for slot3 = 1, #slot0_1 do
			coroutine.yield(slot0_1[slot3])
		end
	end)
end

slot0_0.range = function(slot0_1, slot1_1, slot2_1)
	if slot1_1 == nil then
		slot1_1 = slot0_1
		slot0_1 = 1
	end

	slot2_1 = slot2_1 or 1

	return slot0_0:new(coroutine.wrap(function ()
		for slot3 = slot0_1, slot1_1, slot2_1 do
			coroutine.yield(slot3)
		end
	end))
end

slot0_0.identity = function(slot0)
	return slot0
end

slot0_0.chain = function(slot0)
	slot0.chained = true

	return slot0
end

slot0_0.value = function(slot0)
	return slot0._val
end

slot0_0.funcs.each = function(slot0, slot1)
	for slot5 in slot0_0.iter(slot0) do
		slot1(slot5)
	end

	return slot0
end

slot0_0.funcs.map = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6 in slot0_0.iter(slot0) do
		slot2[#slot2 + 1] = slot1(slot6)
	end

	return slot2
end

slot0_0.funcs.reduce = function(slot0, slot1, slot2)
	for slot6 in slot0_0.iter(slot0) do
		slot1 = slot2(slot1, slot6)
	end

	return slot1
end

slot0_0.funcs.detect = function(slot0, slot1)
	for slot5 in slot0_0.iter(slot0) do
		if slot1(slot5) then
			return slot5
		end
	end

	return nil
end

slot0_0.funcs.select = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6 in slot0_0.iter(slot0) do
		if slot1(slot6) then
			slot2[#slot2 + 1] = slot6
		end
	end

	return slot2
end

slot0_0.funcs.reject = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6 in slot0_0.iter(slot0) do
		if not slot1(slot6) then
			slot2[#slot2 + 1] = slot6
		end
	end

	return slot2
end

slot0_0.funcs.all = function(slot0, slot1)
	slot1 = slot1 or slot0_0.identity

	for slot5 in slot0_0.iter(slot0) do
		if not slot1(slot5) then
			return false
		end
	end

	return true
end

slot0_0.funcs.any = function(slot0, slot1)
	slot1 = slot1 or slot0_0.identity

	for slot5 in slot0_0.iter(slot0) do
		if slot1(slot5) then
			return true
		end
	end

	return false
end

slot0_0.funcs.include = function(slot0, slot1)
	for slot5 in slot0_0.iter(slot0) do
		if slot5 == slot1 then
			return true
		end
	end

	return false
end

slot0_0.funcs.invoke = function(slot0, slot1_1, ...)
	local slot2_1
	slot2_1 = packEx(...)

	slot0_0.funcs.each(slot0, function (slot0)
		slot0[slot1_1](slot0, unpackEx(slot2_1))
	end)

	return slot0
end

slot0_0.funcs.pluck = function(slot0, slot1_1)
	return slot0_0.funcs.map(slot0, function (slot0)
		return slot0[slot1_1]
	end)
end

slot0_0.funcs.min = function(slot0, slot1_1)
	slot1_1 = slot1_1 or slot0_0.identity

	return slot0_0.funcs.reduce(slot0, {}, function (slot0, slot1)
		local slot2
		if slot0.item == nil then
			slot0.item = slot1
			slot0.value = slot1_1(slot1)
		else
			slot2 = slot1_1(slot1)

			if slot2 < slot0.value then
				slot0.item = slot1
				slot0.value = slot2
			end
		end

		return slot0
	end).item
end

slot0_0.funcs.max = function(slot0, slot1_1)
	slot1_1 = slot1_1 or slot0_0.identity

	return slot0_0.funcs.reduce(slot0, {}, function (slot0, slot1)
		local slot2
		if slot0.item == nil then
			slot0.item = slot1
			slot0.value = slot1_1(slot1)
		else
			slot2 = slot1_1(slot1)

			if slot0.value < slot2 then
				slot0.item = slot1
				slot0.value = slot2
			end
		end

		return slot0
	end).item
end

slot0_0.funcs.to_array = function(slot0)
	local slot1
	slot1 = {}

	for slot5 in slot0_0.iter(slot0) do
		slot1[#slot1 + 1] = slot5
	end

	return slot1
end

slot0_0.funcs.reverse = function(slot0)
	local slot1
	slot1 = {}

	for slot5 = #slot0, 1, -1 do
		table.insert(slot1, slot0[slot5])
	end

	return slot1
end

slot0_0.funcs.sort = function(slot0, slot1)
	local slot2
	slot2 = slot0

	if type(slot0) == "function" then
		slot2 = slot0_0.funcs.to_array(slot0)
	end

	table.sort(slot2, slot1)

	return slot2
end

slot0_0.funcs.first = function(slot0, slot1)
	local slot2
	if slot1 == nil then
		return slot0[1]
	else
		slot2 = {}
		slot1 = math.min(slot1, #slot0)

		for slot6 = 1, slot1 do
			slot2[slot6] = slot0[slot6]
		end

		return slot2
	end
end

slot0_0.funcs.rest = function(slot0, slot1)
	local slot2
	slot1 = slot1 or 2
	slot2 = {}

	for slot6 = slot1, #slot0 do
		slot2[#slot2 + 1] = slot0[slot6]
	end

	return slot2
end

slot0_0.funcs.slice = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = {}
	slot1 = math.max(slot1, 1)
	slot4 = math.min(slot1 + slot2 - 1, #slot0)

	for slot8 = slot1, slot4 do
		slot3[#slot3 + 1] = slot0[slot8]
	end

	return slot3
end

slot0_0.funcs.unfold = function(slot0, slot1)
	if type(slot0) == "table" then
		for slot5 in slot0_0.iter(slot0) do
			slot0_0.funcs.unfold(slot5, slot1)
		end
	else
		slot1(slot0)
	end
end

slot0_0.funcs.flatten = function(slot0)
	local slot1_1
	slot1_1 = {}

	slot0_0.funcs.unfold(slot0, function (slot0)
		slot1_1[#slot1_1 + 1] = slot0
	end)

	return slot1_1
end

slot0_0.funcs.push = function(slot0, slot1)
	table.insert(slot0, slot1)

	return slot0
end

slot0_0.funcs.pop = function(slot0)
	return table.remove(slot0)
end

slot0_0.funcs.shift = function(slot0)
	return table.remove(slot0, 1)
end

slot0_0.funcs.unshift = function(slot0, slot1)
	table.insert(slot0, 1, slot1)

	return slot0
end

slot0_0.funcs.join = function(slot0, slot1)
	return table.concat(slot0, slot1)
end

slot0_0.funcs.keys = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0) do
		slot1[#slot1 + 1] = slot5
	end

	return slot1
end

slot0_0.funcs.values = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0) do
		slot1[#slot1 + 1] = slot6
	end

	return slot1
end

slot0_0.funcs.extend = function(slot0, slot1)
	for slot5, slot6 in pairs(slot1) do
		slot0[slot5] = slot6
	end

	return slot0
end

slot0_0.funcs.is_empty = function(slot0)
	return next(slot0) == nil
end

slot0_0.funcs.is_equal = function(slot0, slot1, slot2)
	local slot3, slot5, slot6, slot12
	slot3 = type(slot0)

	if slot3 ~= type(slot1) then
		return false
	end

	if slot3 ~= "table" then
		return slot0 == slot1
	end

	slot5 = getmetatable(slot0)

	if not slot2 and slot5 and slot5.__eq then
		return slot0 == slot1
	end

	slot6 = slot0_0.funcs.is_equal

	for slot10, slot11 in pairs(slot0) do
		slot12 = slot1[slot10]

		if slot12 == nil or not slot6(slot11, slot12, slot2) then
			return false
		end
	end

	for slot10, slot11 in pairs(slot1) do
		if slot0[slot10] == nil then
			return false
		end
	end

	return true
end

slot0_0.funcs.compose = function(...)
	local slot0_1, slot1_1
	slot0_1 = function(slot0, ...)
		if #slot0 > 1 then
			return slot0[1](slot0_1(_.rest(slot0), ...))
		else
			return slot0[1](...)
		end
	end

	slot1_1 = {
		...
	}

	return function (...)
		return slot0_1(slot1_1, ...)
	end
end

slot0_0.funcs.wrap = function(slot0_1, slot1_1)
	return function (...)
		return slot1_1(slot0_1, ...)
	end
end

slot0_0.funcs.curry = function(slot0_1, slot1_1)
	return function (...)
		return slot0_1(slot1_1, ...)
	end
end

slot0_0.functions = function()
	return slot0_0.keys(slot0_0.funcs)
end

slot0_0.methods = slot0_0.functions
slot0_0.funcs.for_each = slot0_0.funcs.each
slot0_0.funcs.collect = slot0_0.funcs.map
slot0_0.funcs.inject = slot0_0.funcs.reduce
slot0_0.funcs.foldl = slot0_0.funcs.reduce
slot0_0.funcs.filter = slot0_0.funcs.select
slot0_0.funcs.every = slot0_0.funcs.all
slot0_0.funcs.some = slot0_0.funcs.any
slot0_0.funcs.head = slot0_0.funcs.first
slot0_0.funcs.tail = slot0_0.funcs.rest
slot0_0.funcs.contains = slot0_0.funcs.include;

(function ()
	local slot0_1, slot1_1
	slot0_1 = function(slot0)
		local slot1
		slot1 = false

		if getmetatable(slot0) == slot0_0 then
			slot1 = slot0.chained
			slot0 = slot0._val
		end

		return slot0, slot1
	end

	slot1_1 = function(slot0, slot1)
		if slot1 then
			slot0 = slot0_0:new(slot0, true)
		end

		return slot0
	end

	for slot5, slot6_1 in pairs(slot0_0.funcs) do
		slot0_0[slot5] = function (slot0, ...)
			local slot1, slot2
			slot1, slot2 = slot0_1(slot0)

			return slot1_1(slot6_1(slot1, ...), slot2)
		end
	end
end)()

return slot0_0:new()
