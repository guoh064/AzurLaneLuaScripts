local slot0_0, slot1_0
slot0_0 = setmetatable
slot1_0 = {}
slot1_0.__index = slot1_0

slot1_0.new = function(slot0)
	local slot1
	slot1 = {
		_next = 0,
		length = 0,
		_prev = 0
	}
	slot1._prev = slot1
	slot1._next = slot1

	return slot0_0(slot1, slot1_0)
end

slot1_0.clear = function(slot0)
	slot0._next = slot0
	slot0._prev = slot0
	slot0.length = 0
end

slot1_0.push = function(slot0, slot1)
	slot2 = {
		_next = 0,
		removed = false,
		_prev = 0,
		value = slot1
	}
	slot0._prev._next = slot2
	slot2._next = slot0
	slot2._prev = slot0._prev
	slot0._prev = slot2
	slot0.length = slot0.length + 1

	return slot2
end

slot1_0.pushnode = function(slot0, slot1)
	if not slot1.removed then
		return
	end

	slot0._prev._next = slot1
	slot1._next = slot0
	slot1._prev = slot0._prev
	slot0._prev = slot1
	slot1.removed = false
	slot0.length = slot0.length + 1
end

slot1_0.pop = function(slot0)
	slot1 = slot0._prev

	slot0:remove(slot1)

	return slot1.value
end

slot1_0.unshift = function(slot0, slot1)
	slot2 = {
		_next = 0,
		removed = false,
		_prev = 0,
		value = slot1
	}
	slot0._next._prev = slot2
	slot2._prev = slot0
	slot2._next = slot0._next
	slot0._next = slot2
	slot0.length = slot0.length + 1

	return slot2
end

slot1_0.shift = function(slot0)
	slot1 = slot0._next

	slot0:remove(slot1)

	return slot1.value
end

slot1_0.remove = function(slot0, slot1)
	if slot1.removed then
		return
	end

	slot2 = slot1._prev
	slot3 = slot1._next
	slot3._prev = slot2
	slot2._next = slot3
	slot0.length = math.max(0, slot0.length - 1)
	slot1.removed = true
end

slot1_0.find = function(slot0, slot1, slot2)
	slot2 = slot2 or slot0

	repeat
		if slot1 == slot2.value then
			return slot2
		else
			slot2 = slot2._next
		end
	until slot2 == slot0

	return nil
end

slot1_0.findlast = function(slot0, slot1, slot2)
	slot2 = slot2 or slot0

	repeat
		if slot1 == slot2.value then
			return slot2
		end
	until slot2._prev == slot0

	return nil
end

slot1_0.next = function(slot0, slot1)
	local slot2
	slot2 = slot1._next

	if slot2 ~= slot0 then
		return slot2, slot2.value
	end

	return nil
end

slot1_0.prev = function(slot0, slot1)
	local slot2
	slot2 = slot1._prev

	if slot2 ~= slot0 then
		return slot2, slot2.value
	end

	return nil
end

slot1_0.erase = function(slot0, slot1)
	local slot2
	slot2 = slot0:find(slot1)

	if slot2 then
		slot0:remove(slot2)
	end
end

slot1_0.insert = function(slot0, slot1, slot2)
	local slot3
	if not slot2 then
		return slot0:push(slot1)
	end

	slot3 = {
		_next = 0,
		removed = false,
		_prev = 0,
		value = slot1
	}

	if slot2._next then
		slot2._next._prev = slot3
		slot3._next = slot2._next
	else
		slot0.last = slot3
	end

	slot3._prev = slot2
	slot2._next = slot3
	slot0.length = slot0.length + 1

	return slot3
end

slot1_0.head = function(slot0)
	return slot0._next.value
end

slot1_0.tail = function(slot0)
	return slot0._prev.value
end

slot1_0.clone = function(slot0)
	local slot1
	slot1 = slot1_0:new()

	for slot5, slot6 in slot1_0.next, slot0, slot0 do
		slot1:push(slot6)
	end

	return slot1
end

ilist = function(slot0)
	return slot1_0.next, slot0, slot0
end

rilist = function(slot0)
	return slot1_0.prev, slot0, slot0
end

slot0_0(slot1_0, {
	__call = slot1_0.new
})

return slot1_0
