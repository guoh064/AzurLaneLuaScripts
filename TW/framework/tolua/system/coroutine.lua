local slot5, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0
slot0_0 = coroutine.create
slot1_0 = coroutine.running
slot2_0 = coroutine.resume
slot3_0 = coroutine.yield
slot4_0 = error
slot5 = unpack
slot6_0 = debug
slot7_0 = FrameTimer
slot8_0 = CoTimer
slot9_0 = {}
slot10_0 = {}

setmetatable(slot9_0, {
	__mode = "kv"
})

coroutine.start = function(slot0, ...)
	local slot4, slot1_1, slot2_1, slot3_1
	slot1_1 = slot0_0(slot0)

	if slot1_0() == nil then
		slot2_1, slot3_1 = slot2_0(slot1_1, ...)

		if not slot2_1 then
			slot4_0(slot6_0.traceback(slot1_1, slot3_1))
		end
	else
		slot2_1 = packEx(...)
		slot3_1 = nil

		slot4 = function()
			local slot0, slot1
			slot9_0[slot1_1] = nil
			slot3_1.func = nil
			slot0, slot1 = slot2_0(slot1_1, unpackEx(slot2_1))

			table.insert(slot10_0, slot3_1)

			if not slot0 then
				slot3_1:Stop()
				slot4_0(slot6_0.traceback(slot1_1, slot1))
			end
		end

		if #slot10_0 > 0 then
			slot3_1 = table.remove(slot10_0)

			slot3_1:Reset(slot4, 0, 1)
		else
			slot3_1 = slot7_0.New(slot4, 0, 1)
		end

		slot9_0[slot1_1] = slot3_1

		slot3_1:Start()
	end

	return slot1_1
end

coroutine.wait = function(slot0, slot1_1, ...)
	local slot2_1, slot3_1
	slot2_1 = packEx(...)
	slot1_1 = slot1_1 or slot1_0()
	slot3_1 = nil
	slot3_1 = slot8_0.New(function ()
		local slot0, slot1
		slot9_0[slot1_1] = nil
		slot3_1.func = nil
		slot0, slot1 = slot2_0(slot1_1, unpackEx(slot2_1))

		if not slot0 then
			slot3_1:Stop()
			slot4_0(slot6_0.traceback(slot1_1, slot1))

			return
		end
	end, slot0, 1)
	slot9_0[slot1_1] = slot3_1

	slot3_1:Start()

	return slot3_0()
end

coroutine.step = function(slot0, slot1_1, ...)
	local slot4, slot2_1, slot3_1
	slot2_1 = packEx(...)
	slot1_1 = slot1_1 or slot1_0()
	slot3_1 = nil

	slot4 = function()
		local slot0, slot1
		slot9_0[slot1_1] = nil
		slot3_1.func = nil
		slot0, slot1 = slot2_0(slot1_1, unpackEx(slot2_1))

		table.insert(slot10_0, slot3_1)

		if not slot0 then
			slot3_1:Stop()
			slot4_0(slot6_0.traceback(slot1_1, slot1))

			return
		end
	end

	if #slot10_0 > 0 then
		slot3_1 = table.remove(slot10_0)

		slot3_1:Reset(slot4, slot0 or 1, 1)
	else
		slot3_1 = slot7_0.New(slot4, slot0 or 1, 1)
	end

	slot9_0[slot1_1] = slot3_1

	slot3_1:Start()

	return slot3_0()
end

coroutine.www = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot1_1 = slot1_1 or slot1_0()
	slot2_1 = nil

	slot3 = function()
		local slot0, slot1
		if not slot0_1.isDone then
			return
		end

		slot9_0[slot1_1] = nil

		slot2_1:Stop()

		slot2_1.func = nil
		slot0, slot1 = slot2_0(slot1_1)

		table.insert(slot10_0, slot2_1)

		if not slot0 then
			slot4_0(slot6_0.traceback(slot1_1, slot1))

			return
		end
	end

	if #slot10_0 > 0 then
		slot2_1 = table.remove(slot10_0)

		slot2_1:Reset(slot3, 1, -1)
	else
		slot2_1 = slot7_0.New(slot3, 1, -1)
	end

	slot9_0[slot1_1] = slot2_1

	slot2_1:Start()

	return slot3_0()
end

coroutine.stop = function(slot0)
	local slot1
	slot1 = slot9_0[slot0]

	if slot1 ~= nil then
		slot9_0[slot0] = nil

		slot1:Stop()

		slot1.func = nil
	end
end
