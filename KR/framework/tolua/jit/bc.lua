local slot1, slot3, slot25, slot0_0, slot2_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0
slot0_0 = require("jit")

assert(slot0_0.version_num == 20100, "LuaJIT core/library version mismatch")

slot1 = require("jit.util")
slot2_0 = require("jit.vmdef")
slot3 = require("bit")
slot4_0 = string.sub
slot5_0 = string.gsub
slot6_0 = string.format
slot7_0 = string.byte
slot8_0 = slot3.band
slot9_0 = slot3.rshift
slot10_0 = slot1.funcinfo
slot11_0 = slot1.funcbc
slot12_0 = slot1.funck
slot13_0 = slot1.funcuvname
slot14_0 = slot2_0.bcnames
slot15_0 = io.stdout
slot16_0 = io.stderr

slot17_0 = function(slot0)
	if slot0 == "\n" then
		return "\\n"
	elseif slot0 == "\r" then
		return "\\r"
	elseif slot0 == "\t" then
		return "\\t"
	else
		return slot6_0("\\%03d", slot7_0(slot0))
	end
end

slot18_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14
	slot3, slot4 = slot11_0(slot0, slot1)

	if not slot3 then
		return
	end

	slot5 = slot8_0(slot4, 7)
	slot6 = slot8_0(slot4, 120)
	slot7 = slot8_0(slot4, 1920)
	slot8 = slot8_0(slot9_0(slot3, 8), 255)
	slot9 = 6 * slot8_0(slot3, 255)
	slot10 = slot4_0(slot14_0, slot9 + 1, slot9 + 6)
	slot11 = slot6_0("%04d %s %-6s %3s ", slot1, slot2 or "  ", slot10, slot5 == 0 and "" or slot8)
	slot12 = slot9_0(slot3, 16)

	if slot7 == 1664 then
		return slot6_0("%s=> %04d\n", slot11, slot1 + slot12 - 32767)
	end

	if slot6 ~= 0 then
		slot12 = slot8_0(slot12, 255)
	elseif slot7 == 0 then
		return slot11 .. "\n"
	end

	slot13 = nil

	if slot7 == 1280 then
		slot13 = slot12_0(slot0, -slot12 - 1)
		slot13 = slot6_0(#slot13 > 40 and "\"%.40s\"~" or "\"%s\"", slot5_0(slot13, "%c", slot17_0))
	elseif slot7 == 1152 then
		slot13 = slot12_0(slot0, slot12)

		if slot10 == "TSETM " then
			slot13 = slot13 - 4503599627370496.0
		end
	elseif slot7 == 1536 then
		slot14 = slot10_0(slot12_0(slot0, -slot12 - 1))

		if slot14.ffid then
			slot13 = slot2_0.ffnames[slot14.ffid]
		else
			slot13 = slot14.loc
		end
	elseif slot7 == 640 then
		slot13 = slot13_0(slot0, slot12)
	end

	if slot5 == 5 then
		slot14 = slot13_0(slot0, slot8)
		slot13 = slot13 and slot14 .. " ; " .. slot13 or slot14
	end

	if slot6 ~= 0 then
		slot14 = slot9_0(slot3, 24)

		if slot13 then
			return slot6_0("%s%3d %3d  ; %s\n", slot11, slot14, slot12, slot13)
		end

		return slot6_0("%s%3d %3d\n", slot11, slot14, slot12)
	end

	if slot13 then
		return slot6_0("%s%3d      ; %s\n", slot11, slot12, slot13)
	end

	if slot7 == 896 and slot12 > 32767 then
		slot12 = slot12 - 65536
	end

	return slot6_0("%s%3d\n", slot11, slot12)
end

slot19_0 = function(slot0)
	local slot1, slot6, slot7
	slot1 = {}

	for slot5 = 1, 1000000000 do
		slot6, slot7 = slot11_0(slot0, slot5)

		if not slot6 then
			break
		end

		if slot8_0(slot7, 1920) == 1664 then
			slot1[slot5 + slot9_0(slot6, 16) - 32767] = true
		end
	end

	return slot1
end

slot20_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot8, slot9
	slot1 = slot1 or slot15_0
	slot3 = slot10_0(slot0)

	if slot2 and slot3.children then
		for slot7 = -1, -1000000000, -1 do
			slot8 = slot12_0(slot0, slot7)

			if not slot8 then
				break
			end

			if type(slot8) == "proto" then
				slot20_0(slot8, slot1, true)
			end
		end
	end

	slot8 = slot3.loc

	slot1:write(slot6_0("-- BYTECODE -- %s-%d\n", slot8, slot3.lastlinedefined))

	slot4 = slot19_0(slot0)

	for slot8 = 1, 1000000000 do
		slot9 = slot18_0(slot0, slot8, slot4[slot8] and "=>")

		if not slot9 then
			break
		end

		slot1:write(slot9)
	end

	slot1:write("\n")
	slot1:flush()
end

slot21_0, slot22_0 = nil

slot23_0 = function(slot0)
	return slot20_0(slot0, slot22_0)
end

slot24_0 = function()
	if slot21_0 then
		slot21_0 = false

		slot0_0.attach(slot23_0)

		if slot22_0 and slot22_0 ~= slot15_0 and slot22_0 ~= slot16_0 then
			slot22_0:close()
		end

		slot22_0 = nil
	end
end

slot25 = function(slot0)
	local slot1
	if slot21_0 then
		slot24_0()
	end

	slot0 = slot0 or os.getenv("LUAJIT_LISTFILE")

	if slot0 then
		slot1 = slot0 == "-" and slot15_0
		slot22_0 = slot1 or assert(io.open(slot0, "w"))
	else
		slot22_0 = slot16_0
	end

	slot0_0.attach(slot23_0, "bc")

	slot21_0 = true
end

return {
	line = slot18_0,
	dump = slot20_0,
	targets = slot19_0,
	on = slot25,
	off = slot24_0,
	start = slot25
}
