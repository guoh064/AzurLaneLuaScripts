local slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0
assert(require("jit").version_num == 20100, "LuaJIT core/library version mismatch")

slot1_0 = require("jit.profile")
slot2_0 = require("jit.vmdef")
slot3_0 = math
slot4_0 = pairs
slot5_0 = ipairs
slot6_0 = tonumber
slot7_0 = slot3_0.floor
slot8_0 = table.sort
slot9_0 = string.format
slot10_0 = io.stdout
slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0 = nil
slot24_0 = {
	G = "Garbage Collector",
	C = "C code",
	N = "Compiled",
	J = "JIT Compiler",
	I = "Interpreted"
}

slot25_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot23_0 = slot23_0 + slot1
	slot3, slot4, slot5 = nil

	if slot14_0 then
		slot5 = slot14_0 == "v" and (slot24_0[slot2] or slot2) or slot11_0:get() or "(none)"
	end

	if slot18_0 then
		slot3 = slot1_0.dumpstack(slot0, slot18_0, slot19_0):gsub("%[builtin#(%d+)%]", function (slot0)
			return slot2_0.ffnames[slot6_0(slot0)]
		end)

		if slot15_0 == 2 then
			slot6, slot7 = slot3:match("(.-) [<>] (.*)")

			if slot7 then
				slot4 = slot7
				slot3 = slot6
			end
		elseif slot15_0 == 3 then
			slot4 = slot1_0.dumpstack(slot0, "l", 1)
		end
	end

	slot6, slot7 = nil

	if slot15_0 == 1 then
		if slot5 then
			slot6 = slot5

			if slot3 then
				slot7 = slot3
			end
		end
	elseif slot3 then
		slot6 = slot3

		if slot4 then
			slot7 = slot4
		elseif slot5 then
			slot7 = slot5
		end
	end

	if slot6 then
		slot8 = slot21_0
		slot8[slot6] = (slot8[slot6] or 0) + slot1

		if slot7 then
			slot9 = slot22_0
			slot10 = slot9[slot6]

			if not slot10 then
				slot10 = {}
				slot9[slot6] = slot10
			end

			slot10[slot7] = (slot10[slot7] or 0) + slot1
		end
	end
end

slot26_0 = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot10, slot11, slot12, slot13
	slot4 = {}
	slot5 = 0

	for slot9 in slot4_0(slot0_1) do
		slot4[slot5 + 1] = slot9
	end

	slot8_0(slot4, function (slot0, slot1)
		return slot0_1[slot1] < slot0_1[slot0]
	end)

	for slot9 = 1, slot5 do
		slot10 = slot4[slot9]
		slot11 = slot0_1[slot10]
		slot12 = slot7_0(slot11 * 100 / slot2 + 0.5)

		if slot12 < slot16_0 then
			break
		end

		if not slot17_0 then
			slot12_0:write(slot9_0("%s%2d%%  %s\n", slot3, slot12, slot10))
		elseif slot17_0 == "r" then
			slot12_0:write(slot9_0("%s%5d  %s\n", slot3, slot11, slot10))
		else
			slot12_0:write(slot9_0("%s %d\n", slot10, slot11))
		end

		if slot1 then
			slot13 = slot1[slot10]

			if slot13 then
				slot26_0(slot13, nil, slot11, (slot15_0 == 3 or slot15_0 == 1) and "  -- " or slot19_0 < 0 and "  -> " or "  <- ")
			end
		end
	end
end

slot27_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot22, slot23
	slot2 = {}
	slot3 = 0

	for slot7, slot8 in slot4_0(slot0) do
		slot9 = slot7_0(slot8 * 100 / slot1 + 0.5)
		slot3 = slot3_0.max(slot3, slot8)

		if slot16_0 <= slot9 then
			slot10, slot11 = slot7:match("^(.*):(%d+)$")

			if not slot10 then
				slot10 = slot7
				slot11 = 0
			end

			slot12 = slot2[slot10]

			if not slot12 then
				slot12 = {}
				slot2[slot10] = slot12
				slot2[#slot2 + 1] = slot10
			end

			slot13 = slot17_0
			slot12[slot6_0(slot11)] = slot13 and slot8 or slot9
		end
	end

	slot8_0(slot2)

	slot4 = " %3d%% | %s\n"
	slot5 = "      | %s\n"

	if slot17_0 then
		slot6 = slot3_0.max(5, slot3_0.ceil(slot3_0.log10(slot3)))
		slot4 = "%" .. slot6 .. "d | %s\n"
		slot5 = (" "):rep(slot6) .. " | %s\n"
	end

	slot6 = slot20_0

	for slot10, slot11 in slot5_0(slot2) do
		slot12 = slot11:byte()

		if slot12 == 40 or slot12 == 91 then
			slot12_0:write(slot9_0([[

====== %s ======
[Cannot annotate non-file]
]], slot11))

			break
		end

		slot13, slot14 = io.open(slot11)

		if not slot13 then
			slot12_0:write(slot9_0("====== ERROR: %s: %s\n", slot11, slot14))

			break
		end

		slot12_0:write(slot9_0("\n====== %s ======\n", slot11))

		slot15 = slot2[slot11]
		slot16 = 1
		slot17 = false

		if slot6 ~= 0 then
			for slot21 = 1, slot6 do
				if slot15[slot21] then
					slot17 = true

					slot12_0:write("@@ 1 @@\n")

					break
				end
			end
		end

		for slot21 in slot13:lines() do
			if slot21:byte() == 27 then
				slot12_0:write("[Cannot annotate bytecode file]\n")

				break
			end

			slot22 = slot15[slot16]

			if slot6 ~= 0 then
				slot23 = slot15[slot16 + slot6]

				if slot17 then
					if slot23 then
						slot17 = slot16 + slot6
					elseif slot22 then
						slot17 = slot16
					elseif slot16 > slot17 + slot6 then
						slot17 = false
					end
				elseif slot23 then
					slot17 = slot16 + slot6

					slot12_0:write(slot9_0("@@ %d @@\n", slot16))
				end

				if not slot17 then
					-- Nothing
				end
			elseif slot22 then
				slot12_0:write(slot9_0(slot4, slot22, slot21))
			else
				slot12_0:write(slot9_0(slot5, slot21))
			end

			slot16 = slot16 + 1
		end

		slot13:close()
	end
end

slot28_0 = function()
	local slot0
	if slot13_0 then
		slot1_0.stop()

		slot0 = slot23_0

		if slot0 == 0 then
			if slot17_0 ~= true then
				slot12_0:write("[No samples collected]\n")
			end

			return
		end

		if slot20_0 then
			slot27_0(slot21_0, slot0)
		else
			slot26_0(slot21_0, slot22_0, slot0, "")
		end

		slot21_0 = nil
		slot22_0 = nil
		slot13_0 = nil
	end
end

slot29_0 = function(slot0)
	local slot2, slot3, slot4, slot5, slot1_1
	slot1_1 = ""
	slot16_0 = 3
	slot19_0 = 1
	slot0 = slot0:gsub("i%d*", function (slot0)
		slot1_1 = slot0

		return ""
	end):gsub("m(%d+)", function (slot0)
		slot16_0 = slot6_0(slot0)

		return ""
	end):gsub("%-?%d+", function (slot0)
		slot19_0 = slot6_0(slot0)

		return ""
	end)
	slot2 = {}

	for slot6 in slot0:gmatch(".") do
		slot2[slot6] = slot6
	end

	slot14_0 = slot2.z or slot2.v

	if slot14_0 == "z" then
		slot11_0 = require("jit.zone")
	end

	slot3 = slot2.l

	if not slot3 then
		slot3 = slot2.f

		if not slot3 then
			slot3 = slot2.F
			slot3 = slot3 or slot14_0 and "" or "f"
		end
	end

	slot4 = slot2.p
	slot4 = slot4 or ""
	slot17_0 = slot2.r

	if slot2.s then
		slot15_0 = 2

		if slot19_0 == -1 or slot2["-"] then
			slot19_0 = -2
		elseif slot19_0 == 1 then
			slot19_0 = 2
		end
	elseif slot0:find("[fF].*l") then
		slot3 = "l"
		slot15_0 = 3
	else
		slot5 = (slot3 == "" or slot0:find("[zv].*[lfF]")) and 1 or 0
		slot15_0 = slot5
	end

	slot20_0 = slot2.A and 0 or slot2.a and 3

	if slot20_0 then
		slot3 = "l"
		slot18_0 = "pl"
		slot15_0 = 0
		slot19_0 = 1
	elseif slot2.G and slot3 ~= "" then
		slot18_0 = slot4 .. slot3 .. "Z;"
		slot19_0 = -100
		slot17_0 = true
		slot16_0 = 0
	elseif slot3 == "" then
		slot18_0 = false
	else
		slot5 = slot15_0 == 3 and slot2.f or slot2.F or slot3
		slot18_0 = slot4 .. slot5 .. (slot19_0 >= 0 and "Z < " or "Z > ")
	end

	slot21_0 = {}
	slot22_0 = {}
	slot23_0 = 0

	slot1_0.start(slot3:lower() .. slot1_1, slot25_0)

	slot13_0 = newproxy(true)
	getmetatable(slot13_0).__gc = slot28_0
end

return {
	start = function (slot0, slot1)
		local slot2
		slot1 = slot1 or os.getenv("LUAJIT_PROFILEFILE")

		if slot1 then
			slot2 = slot1 == "-" and slot10_0
			slot12_0 = slot2 or assert(io.open(slot1, "w"))
		else
			slot12_0 = slot10_0
		end

		slot29_0(slot0 or "f")
	end,
	stop = slot28_0
}
