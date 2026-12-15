local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = {}
slot1_0 = 0
slot2_0 = true

slot3_0 = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = collectgarbage("count") - slot1_0

	if slot2 <= 1e-06 then
		slot1_0 = collectgarbage("count")

		return
	end

	slot3 = debug.getinfo(2, "S").source

	if slot2_0 then
		slot3 = string.format("%s__%d", slot3, slot1 - 1)
	end

	slot4 = slot0_0[slot3]

	if not slot4 then
		slot0_0[slot3] = {
			slot3,
			1,
			slot2
		}
	else
		slot4[2] = slot4[2] + 1
		slot4[3] = slot4[3] + slot2
	end

	slot1_0 = collectgarbage("count")
end

return {
	StartRecordAlloc = function (slot0)
		if debug.gethook() then
			SC_MemLeakDetector.SC_StopRecordAllocAndDumpStat()

			return
		end

		slot0_0 = {}
		slot1_0 = collectgarbage("count")
		slot2_0 = not slot0

		debug.sethook(slot3_0, "l")
	end,
	StopRecordAllocAndDumpStat = function (slot0)
		local slot1, slot2
		debug.sethook()

		if not slot0_0 then
			return
		end

		slot1 = {}

		for slot5, slot6 in pairs(slot0_0) do
			table.insert(slot1, slot6)
		end

		table.sort(slot1, function (slot0, slot1)
			return slot1[3] < slot0[3]
		end)

		slot0 = slot0 or "memAlloc.csv"
		slot2 = io.open(slot0, "w")

		if not slot2 then
			logw.error("can't open file:", slot0)

			return
		end

		slot2.write(slot2, "fileLine, count, mem K, avg K\n")

		for slot6, slot7 in ipairs(slot1) do
			slot2.write(slot2, string.format("%s, %d, %f, %f\n", slot7[1], slot7[2], slot7[3], slot7[3] / slot7[2]))
		end

		slot2.close(slot2)

		slot0_0 = nil
	end
}
