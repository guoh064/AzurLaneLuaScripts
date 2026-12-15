local slot0_0, slot1_0, slot2_0
slot0_0 = class("WSBaseCommand")

slot1_0 = function(slot0, slot1)
	return slot0 ~= nil and type(slot0) == slot1
end

slot2_0 = {}

slot2_0.__index = function(slot0, slot1_1)
	local slot2, slot3
	slot2 = rawget(slot0, "class")

	if slot1_0(rawget(slot0_0, slot1_1), "function") then
		return slot2[slot1_1]
	elseif slot1_0(rawget(slot2, slot1_1), "function") then
		return function (slot0, ...)
			slot0:Op(slot1_1, ...)
		end
	else
		slot3 = rawget(slot0, slot1_1)

		if slot3 == nil then
			return slot2[slot1_1]
		else
			return slot3
		end
	end
end

slot0_0.Ctor = function(slot0, slot1)
	slot0.index = slot1
	slot0.wsOps = {}

	setmetatable(slot0, slot2_0)
end

slot0_0.Dispose = function(slot0)
end

slot0_0.Op = function(slot0, slot1, ...)
	assert(slot1 and #slot1 > 0)

	if #slot0.wsOps > 0 then
		WorldConst.Print("ignore operation: " .. slot1 .. ", current operation: " .. slot0.wsOps[#slot0.wsOps])

		return
	end

	WorldConst.Print(slot0.index .. " do operation: " .. slot1)
	table.insert(slot0.wsOps, slot1)
	slot0.class[slot1](slot0, ...)
end

slot0_0.OpDone = function(slot0, slot1, ...)
	local slot2
	assert(#slot0.wsOps > 0, "current operation can not be nil.")

	slot2 = slot0.wsOps[#slot0.wsOps]

	if slot1 ~= nil and slot2 .. "Done" ~= slot1 then
		assert(false, "current operation " .. slot2 .. " mismatch with " .. slot1)

		return
	end

	WorldConst.Print(slot0.index .. " operation done: " .. slot2)
	table.remove(slot0.wsOps, #slot0.wsOps)

	if slot1 then
		slot0.class[slot1](slot0, ...)
	end
end

slot0_0.OpRaw = function(slot0, slot1, ...)
	slot2 = setmetatable({
		Op = function (slot0, slot1, ...)
			slot0.class[slot1](slot0, ...)
		end,
		OpDone = function (slot0, slot1, ...)
			if slot1 then
				slot0[slot1](slot0, ...)
			end
		end
	}, {
		__index = slot0,
		__newindex = slot0
	})

	slot2[slot1](slot2, ...)
end

slot0_0.OpClear = function(slot0)
	slot0.wsOps = {}
end

return slot0_0
