local slot3, slot4, slot7, slot8, slot1_0, slot2_0, slot5_0, slot6_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0
slot1_0 = setmetatable
slot2_0 = string
slot3 = error
slot4 = unpack
slot5_0 = require("Framework.notify.double-queue")
slot6_0 = ":"
slot7 = {}
slot8 = {}
slot9_0 = {
	__index = slot8
}

slot10_0 = function()
	return {
		handlers = slot5_0.New(),
		pre_emits = slot5_0.New(),
		post_emits = slot5_0.New(),
		blocked_handlers = {},
		subevents = {}
	}
end

slot11_0 = function(slot0)
	local slot1, slot5
	slot1 = {}
	slot5 = slot6_0

	for slot5 in slot2_0.gmatch(slot0, "[^" .. slot5 .. "]+") do
		slot1[#slot1 + 1] = slot5
	end

	return slot1
end

slot12_0 = function(slot0, slot1)
	local slot2, slot3, slot8
	slot2 = slot11_0(slot1)
	slot3 = slot0.events[slot2[1]]
	slot3 = slot3 or slot10_0()
	slot0.events[slot2[1]] = slot3

	for slot7 = 2, #slot2 do
		slot8 = slot3.subevents[slot2[slot7]]
		slot8 = slot8 or slot10_0()
		slot3.subevents[slot2[slot7]] = slot8
		slot3 = slot8
	end

	return slot3
end

slot13_0 = function(slot0, slot1)
	local slot2, slot3, slot8
	slot2 = slot11_0(slot1)
	slot3 = slot0.events[slot2[1]]

	if not slot3 then
		return true
	end

	for slot7 = 2, #slot2 do
		slot8 = slot3.subevents[slot2[slot7]]

		if not slot8 then
			return true
		end

		slot3 = slot8
	end

	return false
end

slot14_0 = function(slot0, slot1)
	local slot2_1, slot3_1, slot4_1
	slot2_1 = slot11_0(slot1)
	slot3_1 = 2
	slot4_1 = slot0.events[slot2_1[1]]

	return function ()
		local slot0
		if not slot4_1 then
			return
		end

		slot0 = slot4_1

		if slot2_1[slot3_1] then
			slot4_1 = slot4_1.subevents[slot2_1[slot3_1]]
			slot3_1 = slot3_1 + 1
		else
			slot4_1 = nil
		end

		return slot0
	end
end

slot15_0 = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot5_0.New()
	slot3 = slot5_0.New()

	for slot7 in slot14_0(slot0, slot1) do
		for slot11 in slot7.pre_emits:get_iterator() do
			slot11(slot1)
		end

		slot2:push_back(slot7)
		slot3:push_front(slot7)
	end

	return slot2, slot3
end

slot16_0 = function(slot0, slot1)
	for slot5 in slot1:get_iterator() do
		for slot9 in slot5.post_emits:get_iterator() do
			slot9(slot0)
		end
	end
end

slot17_0 = function(slot0, slot1)
	for slot5 in slot1.nodes:get_iterator() do
		for slot9 in slot5.handlers:get_iterator() do
			if slot0.stopped then
				return
			end

			if slot5.blocked_handlers[slot9] == 0 then
				if slot1.accumulator then
					slot1.accumulator(slot9(slot1.event_name, unpackEx(slot1.args)))
				else
					slot9(slot1.event_name, unpackEx(slot1.args))
				end
			end
		end
	end
end

slot7.New = function()
	return slot1_0({
		stopped = false,
		events = {}
	}, slot9_0)
end

slot8.connect = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot12_0(slot0, slot1)

	slot3.handlers:push_back(slot2)

	if not slot3.blocked_handlers[slot2] then
		slot3.blocked_handlers[slot2] = 0
	end
end

slot8.disconnect = function(slot0, slot1, slot2)
	local slot3
	if slot13_0(slot0, slot1) then
		return
	end

	slot3 = slot12_0(slot0, slot1)

	slot3.handlers:remove(slot2)

	slot3.blocked_handlers[slot2] = nil
end

slot8.chectConnect = function(slot0, slot1)
	return not slot13_0(slot0, slot1)
end

slot8.block = function(slot0, slot1, slot2)
	local slot3, slot4
	if slot13_0(slot0, slot1) then
		return
	end

	slot3 = slot12_0(slot0, slot1)
	slot4 = slot3.blocked_handlers[slot2]

	if slot4 then
		slot3.blocked_handlers[slot2] = slot4 + 1
	end
end

slot8.unblock = function(slot0, slot1, slot2)
	local slot3
	if slot13_0(slot0, slot1) then
		return
	end

	slot3 = slot12_0(slot0, slot1)

	if slot3.blocked_handlers[slot2] and slot3.blocked_handlers[slot2] > 0 then
		slot3.blocked_handlers[slot2] = slot3.blocked_handlers[slot2] - 1
	end
end

slot8.emit = function(slot0, slot1, ...)
	local slot2, slot3
	slot0.stopped = false
	slot2, slot3 = slot15_0(slot0, slot1)

	slot17_0(slot0, {
		event_name = slot1,
		nodes = slot2,
		args = packEx(...)
	})
	slot16_0(slot1, slot3)
end

slot8.emit_with_accumulator = function(slot0, slot1, slot2, ...)
	local slot3, slot4
	slot0.stopped = false
	slot3, slot4 = slot15_0(slot0, slot1)

	slot17_0(slot0, {
		event_name = slot1,
		nodes = slot3,
		accumulator = slot2,
		args = packEx(...)
	})
	slot16_0(slot1, slot4)
end

slot8.add_pre_emit = function(slot0, slot1, slot2)
	slot12_0(slot0, slot1).pre_emits:push_back(slot2)
end

slot8.remove_pre_emit = function(slot0, slot1, slot2)
	if slot13_0(slot0, slot1) then
		return
	end

	slot12_0(slot0, slot1).pre_emits:remove(slot2)
end

slot8.add_post_emit = function(slot0, slot1, slot2)
	slot12_0(slot0, slot1).post_emits:push_front(slot2)
end

slot8.remove_post_emit = function(slot0, slot1, slot2)
	if slot13_0(slot0, slot1) then
		return
	end

	slot12_0(slot0, slot1).post_emits:remove(slot2)
end

slot8.stop = function(slot0)
	slot0.stopped = true
end

slot8.clear = function(slot0, slot1)
	if not slot1 then
		slot0.events = {}

		return
	end
end

slot18_0 = slot7.New()

slot7.get_global_event = function()
	return slot18_0
end

return slot7
