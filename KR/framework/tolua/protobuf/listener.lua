local slot0_0, slot1_0, slot2_0
slot0_0 = setmetatable

module("protobuf.listener")

slot1_0 = {
	Modified = function ()
	end
}

NullMessageListener = function()
	return slot1_0
end

slot2_0 = {
	Modified = function (slot0)
		if slot0.dirty then
			return
		end

		if slot0._parent_message then
			slot0._parent_message:_Modified()
		end
	end
}
slot2_0.__index = slot2_0

Listener = function(slot0)
	return slot0_0({
		__mode = "v",
		_parent_message = slot0,
		dirty = false
	}, slot2_0)
end
