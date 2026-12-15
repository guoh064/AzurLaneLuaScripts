local slot1, slot17, slot0_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0
slot0_0 = require("jit")

assert(slot0_0.version_num == 20100, "LuaJIT core/library version mismatch")

slot1 = require("jit.util")
slot2_0 = require("jit.vmdef")
slot3_0 = slot1.funcinfo
slot4_0 = slot1.traceinfo
slot5_0 = type
slot6_0 = string.format
slot7_0 = io.stdout
slot8_0 = io.stderr
slot9_0, slot10_0, slot11_0, slot12_0 = nil

slot13_0 = function(slot0, slot1)
	local slot2
	slot2 = slot3_0(slot0, slot1)

	if slot2.loc then
		return slot2.loc
	elseif slot2.ffid then
		return slot2_0.ffnames[slot2.ffid]
	elseif slot2.addr then
		return slot6_0("C:%x", slot2.addr)
	else
		return "(?)"
	end
end

slot14_0 = function(slot0, slot1)
	if slot5_0(slot0) == "number" then
		if slot5_0(slot1) == "function" then
			slot1 = slot13_0(slot1)
		end

		slot0 = slot6_0(slot2_0.traceerr[slot0], slot1)
	end

	return slot0
end

slot15_0 = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8
	if slot0 == "start" then
		slot11_0 = slot13_0(slot2, slot3)
		slot12_0 = slot4 and "(" .. slot4 .. "/" .. (slot5 == -1 and "stitch" or slot5) .. ") " or ""
	else
		if slot0 == "abort" then
			slot6 = slot13_0(slot2, slot3)

			if slot6 ~= slot11_0 then
				print(slot6_0("[TRACE --- %s%s -- %s at %s]\n", slot12_0, slot11_0, slot14_0(slot4, slot5), slot6))
			else
				print(slot6_0("[TRACE --- %s%s -- %s]\n", slot12_0, slot11_0, slot14_0(slot4, slot5)))
			end
		elseif slot0 == "stop" then
			slot6 = slot4_0(slot1)
			slot7 = slot6.link
			slot8 = slot6.linktype

			if slot8 == "interpreter" then
				print(slot6_0("[TRACE %3s %s%s -- fallback to interpreter]\n", slot1, slot12_0, slot11_0))
			elseif slot8 == "stitch" then
				print(slot6_0("[TRACE %3s %s%s %s %s]\n", slot1, slot12_0, slot11_0, slot8, slot13_0(slot2, slot3)))
			elseif slot7 == slot1 or slot7 == 0 then
				print(slot6_0("[TRACE %3s %s%s %s]\n", slot1, slot12_0, slot11_0, slot8))
			elseif slot8 == "root" then
				print(slot6_0("[TRACE %3s %s%s -> %d]\n", slot1, slot12_0, slot11_0, slot7))
			else
				print(slot6_0("[TRACE %3s %s%s -> %d %s]\n", slot1, slot12_0, slot11_0, slot7, slot8))
			end
		else
			print(slot6_0("[TRACE %s]\n", slot0))
		end

		slot10_0:flush()
	end
end

slot16_0 = function()
	if slot9_0 then
		slot9_0 = false

		slot0_0.attach(slot15_0)

		if slot10_0 and slot10_0 ~= slot7_0 and slot10_0 ~= slot8_0 then
			slot10_0:close()
		end

		slot10_0 = nil
	end
end

slot17 = function(slot0)
	local slot1
	if slot9_0 then
		slot16_0()
	end

	slot0 = slot0 or os.getenv("LUAJIT_VERBOSEFILE")

	if slot0 then
		slot1 = slot0 == "-" and slot7_0
		slot10_0 = slot1 or assert(io.open(slot0, "w"))
	else
		slot10_0 = slot8_0
	end

	slot0_0.attach(slot15_0, "trace")

	slot9_0 = true
end

return {
	on = slot17,
	off = slot16_0,
	start = slot17
}
