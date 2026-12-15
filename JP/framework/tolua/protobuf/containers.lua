local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = setmetatable
slot1_0 = table
slot2_0 = rawset
slot3_0 = error

module("protobuf.containers")

slot4_0 = {}

slot4_0.add = function(slot0)
	local slot1, slot2
	slot1 = slot0._message_descriptor._concrete_class()
	slot2 = slot0._listener

	slot2_0(slot0, #slot0 + 1, slot1)
	slot1:_SetListener(slot2)

	if slot2.dirty == false then
		slot2:Modified()
	end

	return slot1
end

slot4_0.remove = function(slot0, slot1)
	slot1_0.remove(slot0, slot1)
	slot0._listener:Modified()
end

slot4_0.__newindex = function(slot0, slot1, slot2)
	slot3_0("RepeatedCompositeFieldContainer Can't set value directly")
end

slot4_0.__index = slot4_0

RepeatedCompositeFieldContainer = function(slot0, slot1)
	return slot0_0({
		_listener = slot0,
		_message_descriptor = slot1
	}, slot4_0)
end

slot5_0 = {}

slot5_0.append = function(slot0, slot1)
	slot0._type_checker(slot1)
	slot2_0(slot0, #slot0 + 1, slot1)
	slot0._listener:Modified()
end

slot5_0.remove = function(slot0, slot1)
	slot1_0.remove(slot0, slot1)
	slot0._listener:Modified()
end

slot5_0.__newindex = function(slot0, slot1, slot2)
	slot3_0("RepeatedCompositeFieldContainer Can't set value directly")
end

slot5_0.__index = slot5_0

RepeatedScalarFieldContainer = function(slot0, slot1)
	return slot0_0({
		_listener = slot0,
		_type_checker = slot1
	}, slot5_0)
end
