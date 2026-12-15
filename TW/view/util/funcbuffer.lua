local slot0_0
slot0_0 = class("FuncBuffer")

slot0_0.Ctor = function(slot0)
	slot0.buffers = {}
	slot0.notifier = false
end

slot0_0.SetNotifier = function(slot0, slot1)
	slot0.notifier = defaultValue(slot1, false)
end

slot0_0.IsEmpty = function(slot0)
	return #slot0.buffers <= 0
end

slot0_0.Pop = function(slot0)
	return table.remove(slot0.buffers, 1)
end

slot0_0.Push = function(slot0, slot1, ...)
	table.insert(slot0.buffers, {
		funcName = slot1,
		params = {
			...
		},
		paramLength = select("#", ...)
	})
	slot0:ExcuteAll()
end

slot0_0.ExcuteAll = function(slot0)
	if slot0.notifier then
		while not slot0:IsEmpty() do
			slot1 = slot0:Pop()

			slot0.notifier[slot1.funcName](slot0.notifier, unpack(slot1.params, 1, slot1.paramLength))
		end
	end
end

slot0_0.Clear = function(slot0)
	table.clear(slot0.buffers)
end

slot0_0.__index = function(slot0_1, slot1_1)
	return rawget(slot0_1, slot1_1) or slot0_0[slot1_1] or function (slot0, ...)
		slot0_1:Push(slot1_1, ...)
	end
end

return slot0_0
