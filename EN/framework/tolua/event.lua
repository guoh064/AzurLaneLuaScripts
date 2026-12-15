local slot4, slot0_0, slot1_0, slot2_0, slot3_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0
slot0_0 = setmetatable
slot1_0 = xpcall
slot2_0 = pcall
slot3_0 = assert
slot4 = rawget
slot5_0 = error
slot6_0 = print
slot7_0 = tolua.traceback
slot8_0 = ilist
slot9_0 = {}

slot9_0.__call = function(slot0_1, ...)
	if jit then
		if slot0_1.obj == nil then
			return slot1_0(slot0_1.func, slot7_0, ...)
		else
			return slot1_0(slot0_1.func, slot7_0, slot0_1.obj, ...)
		end
	else
		local slot1_1
		slot1_1 = packEx(...)

		if slot0_1.obj == nil then
			return slot1_0(function ()
				slot0_1.func(unpackEx(slot1_1))
			end, slot7_0)
		else
			return slot1_0(function ()
				slot0_1.func(slot0_1.obj, unpackEx(slot1_1))
			end, slot7_0)
		end
	end
end

slot9_0.__eq = function(slot0, slot1)
	return slot0.func == slot1.func and slot0.obj == slot1.obj
end

slot10_0 = function(slot0, slot1)
	return slot0_0({
		func = slot0,
		obj = slot1
	}, slot9_0)
end

slot11_0 = {}

slot11_0.__call = function(slot0, ...)
	if slot0.obj == nil then
		return slot2_0(slot0.func, ...)
	else
		return slot2_0(slot0.func, slot0.obj, ...)
	end
end

slot11_0.__eq = function(slot0, slot1)
	return slot0.func == slot1.func and slot0.obj == slot1.obj
end

slot12_0 = function(slot0, slot1)
	return slot0_0({
		func = slot0,
		obj = slot1
	}, slot11_0)
end

slot13_0 = {}
slot13_0.__index = slot13_0

slot13_0.Add = function(slot0_1, slot1, slot2)
	slot3_0(slot1)

	slot1 = (not slot0_1.keepSafe or slot10_0(slot1, slot2)) and slot12_0(slot1, slot2)

	if slot0_1.lock then
		local slot3_1
		slot3_1 = {
			_next = 0,
			removed = true,
			_prev = 0,
			value = slot1
		}

		table.insert(slot0_1.opList, function ()
			slot0_1.list:pushnode(slot3_1)
		end)

		return slot3_1
	else
		return slot0_1.list:push(slot1)
	end
end

slot13_0.Remove = function(slot0_1, slot1, slot2)
	for slot6_1, slot7 in slot8_0(slot0_1.list) do
		if slot7.func == slot1 and slot7.obj == slot2 then
			if slot0_1.lock then
				table.insert(slot0_1.opList, function ()
					slot0_1.list:remove(slot6_1)
				end)
			else
				slot0_1.list:remove(slot6_1)
			end

			break
		end
	end
end

slot13_0.CreateListener = function(slot0, slot1, slot2)
	return {
		_next = 0,
		removed = true,
		_prev = 0,
		value = (not slot0.keepSafe or slot10_0(slot1, slot2)) and slot12_0(slot10_0(slot1, slot2), slot2)
	}
end

slot13_0.AddListener = function(slot0_1, slot1_1)
	slot3_0(slot1_1)

	if slot0_1.lock then
		table.insert(slot0_1.opList, function ()
			slot0_1.list:pushnode(slot1_1)
		end)
	else
		slot0_1.list:pushnode(slot1_1)
	end
end

slot13_0.RemoveListener = function(slot0_1, slot1_1)
	slot3_0(slot1_1)

	if slot0_1.lock then
		table.insert(slot0_1.opList, function ()
			slot0_1.list:remove(slot1_1)
		end)
	else
		slot0_1.list:remove(slot1_1)
	end
end

slot13_0.Count = function(slot0)
	return slot0.list.length
end

slot13_0.Clear = function(slot0)
	slot0.list:clear()

	slot0.opList = {}
	slot0.lock = false
	slot0.keepSafe = false
	slot0.current = nil
end

slot13_0.Dump = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in slot8_0(slot0.list) do
		if slot6.obj then
			slot6_0("update function:", slot6.func, "object name:", slot6.obj.name)
		else
			slot6_0("update function: ", slot6.func)
		end

		slot1 = slot1 + 1
	end

	slot6_0("all function is:", slot1)
end

slot13_0.__call = function(slot0, ...)
	local slot1, slot3, slot8, slot9
	slot1 = slot0.list
	slot0.lock = true

	for slot6, slot7 in slot8_0(slot1) do
		slot0.current = slot6
		slot8, slot9 = slot7(...)

		if not slot8 then
			slot1:remove(slot6)

			slot0.lock = false

			slot5_0(slot9)
		end
	end

	slot3 = slot0.opList
	slot0.lock = false

	for slot7, slot8 in ipairs(slot3) do
		slot8()

		slot3[slot7] = nil
	end
end

event = function(slot0, slot1)
	return slot0_0({
		lock = false,
		name = slot0,
		keepSafe = slot1 or false,
		opList = {},
		list = list:new()
	}, slot13_0)
end

UpdateBeat = event("Update", true)
LateUpdateBeat = event("LateUpdate", true)
FixedUpdateBeat = event("FixedUpdate", true)
CoUpdateBeat = event("CoUpdate")
slot14_0 = Time
slot15_0 = UpdateBeat
slot16_0 = LateUpdateBeat
slot17_0 = FixedUpdateBeat
slot18_0 = CoUpdateBeat

Update = function(slot0, slot1)
	slot14_0:SetDeltaTime(slot0, slot1)
	slot15_0()
end

LateUpdate = function()
	slot16_0()
	slot18_0()
	slot14_0:SetFrameCount()
end

FixedUpdate = function(slot0)
	slot14_0:SetFixedDelta(slot0)
	slot17_0()
end

PrintEvents = function()
	slot15_0:Dump()
	slot17_0:Dump()
end
