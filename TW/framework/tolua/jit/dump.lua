local slot1, slot12, slot65, slot0_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0, slot34_0, slot35_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot41_0, slot42_0, slot43_0, slot44_0, slot45_0, slot46_0, slot47_0, slot48_0, slot49_0, slot50_0, slot51_0, slot52_0, slot53_0, slot54_0, slot55_0, slot56_0, slot57_0, slot58_0, slot59_0, slot60_0, slot61_0, slot62_0, slot63_0, slot64_0
slot0_0 = require("jit")

assert(slot0_0.version_num == 20100, "LuaJIT core/library version mismatch")

slot1 = require("jit.util")
slot2_0 = require("jit.vmdef")
slot3_0 = slot1.funcinfo
slot4_0 = slot1.funcbc
slot5_0 = slot1.traceinfo
slot6_0 = slot1.traceir
slot7_0 = slot1.tracek
slot8_0 = slot1.tracemc
slot9_0 = slot1.tracesnap
slot10_0 = slot1.traceexitstub
slot11_0 = slot1.ircalladdr
slot12 = require("bit")
slot13_0 = slot12.band
slot14_0 = slot12.rshift
slot15_0 = slot12.tohex
slot16_0 = string.sub
slot17_0 = string.gsub
slot18_0 = string.format
slot19_0 = string.byte
slot20_0 = string.rep
slot21_0 = type
slot22_0 = tostring
slot23_0 = io.stdout
slot24_0 = io.stderr
slot25_0, slot26_0, slot27_0, slot28_0, slot29_0 = nil
slot30_0 = {
	__index = false
}
slot31_0 = {}
slot32_0 = 0

slot33_0 = function(slot0, slot1)
	local slot2, slot3, slot7
	slot2 = {}
	slot30_0.__index = slot2

	if slot0_0.arch:sub(1, 4) == "mips" then
		slot2[slot10_0(slot0, 0)] = "exit"

		return
	end

	for slot6 = 0, slot1 - 1 do
		slot7 = slot10_0(slot0, slot6)

		if slot7 < 0 then
			slot7 = slot7 + 4294967296.0
		end

		slot2[slot7] = slot22_0(slot6)
	end

	slot3 = slot10_0(slot0, slot1)

	if slot3 then
		slot2[slot3] = "stack_check"
	end
end

slot34_0 = function(slot0, slot1)
	local slot2, slot3, slot7, slot8
	slot2 = slot31_0

	if slot32_0 == 0 then
		slot3 = slot2_0.ircall

		for slot7 = 0, #slot3 do
			slot8 = slot11_0(slot7)

			if slot8 ~= 0 then
				if slot8 < 0 then
					slot8 = slot8 + 4294967296.0
				end

				slot2[slot8] = slot3[slot7]
			end
		end
	end

	if slot32_0 == 1000000 then
		slot33_0(slot0, slot1)
	elseif slot32_0 < slot1 then
		for slot6 = slot32_0, slot1 - 1 do
			slot7 = slot10_0(slot6)

			if slot7 == nil then
				slot33_0(slot0, slot1)
				setmetatable(slot31_0, slot30_0)

				slot1 = 1000000

				break
			end

			if slot7 < 0 then
				slot7 = slot7 + 4294967296.0
			end

			slot2[slot7] = slot22_0(slot6)
		end

		slot32_0 = slot1
	end

	return slot2
end

slot35_0 = function(slot0)
	slot28_0:write(slot0)
end

slot36_0 = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot5_0(slot0)

	if not slot1 then
		return
	end

	slot2, slot3, slot4 = slot8_0(slot0)

	if not slot2 then
		return
	end

	if not slot26_0 then
		slot26_0 = require("jit.dis_" .. slot0_0.arch)
	end

	if slot3 < 0 then
		slot3 = slot3 + 4294967296.0
	end

	slot28_0:write("---- TRACE ", slot0, " mcode ", #slot2, "\n")

	slot5 = slot26_0.create(slot2, slot3, slot35_0)
	slot5.hexdump = 0
	slot5.symtab = slot34_0(slot0, slot1.nexit)

	if slot4 ~= 0 then
		slot31_0[slot3 + slot4] = "LOOP"

		slot5:disass(0, slot4)
		slot28_0:write("->LOOP:\n")
		slot5:disass(slot4, #slot2 - slot4)

		slot31_0[slot3 + slot4] = nil
	else
		slot5:disass(0, #slot2)
	end
end

slot37_0 = {
	[0] = "nil",
	"fal",
	"tru",
	"lud",
	"str",
	"p32",
	"thr",
	"pro",
	"fun",
	"p64",
	"cdt",
	"tab",
	"udt",
	"flt",
	"num",
	"i8 ",
	"u8 ",
	"i16",
	"u16",
	"int",
	"u32",
	"i64",
	"u64",
	"sfp"
}
slot38_0 = {
	[0] = "%s",
	"%s",
	"%s",
	"[36m%s[m",
	"[32m%s[m",
	"%s",
	"[1m%s[m",
	"%s",
	"[1m%s[m",
	"%s",
	"[33m%s[m",
	"[31m%s[m",
	"[36m%s[m",
	"[34m%s[m",
	"[34m%s[m",
	"[35m%s[m",
	"[35m%s[m",
	"[35m%s[m",
	"[35m%s[m",
	"[35m%s[m",
	"[35m%s[m",
	"[35m%s[m",
	"[35m%s[m",
	"[35m%s[m"
}

slot39_0 = function(slot0)
	return slot0
end

slot40_0 = function(slot0, slot1)
	return slot18_0(slot38_0[slot1], slot0)
end

slot41_0 = setmetatable({}, {
	__index = function (slot0, slot1)
		local slot2
		slot2 = slot40_0(slot37_0[slot1], slot1)
		slot0[slot1] = slot2

		return slot2
	end
})
slot42_0 = {
	[">"] = "&gt;",
	["<"] = "&lt;",
	["&"] = "&amp;"
}

slot43_0 = function(slot0, slot1)
	return slot18_0("<span class=\"irt_%s\">%s</span>", slot37_0[slot1], slot17_0(slot0, "[<>&]", slot42_0))
end

slot44_0 = setmetatable({}, {
	__index = function (slot0, slot1)
		local slot2
		slot2 = slot43_0(slot37_0[slot1], slot1)
		slot0[slot1] = slot2

		return slot2
	end
})
slot45_0 = [[
<style type="text/css">
background { background: #ffffff; color: #000000; }
pre.ljdump {
font-size: 10pt;
background: #f0f4ff;
color: #000000;
border: 1px solid #bfcfff;
padding: 0.5em;
margin-left: 2em;
margin-right: 2em;
}
span.irt_str { color: #00a000; }
span.irt_thr, span.irt_fun { color: #404040; font-weight: bold; }
span.irt_tab { color: #c00000; }
span.irt_udt, span.irt_lud { color: #00c0c0; }
span.irt_num { color: #4040c0; }
span.irt_int, span.irt_i8, span.irt_u8, span.irt_i16, span.irt_u16 { color: #b040b0; }
</style>
]]
slot46_0, slot47_0 = nil
slot48_0 = {}
slot48_0["SLOAD "] = setmetatable({}, {
	__index = function (slot0, slot1)
		local slot2
		slot2 = ""

		if slot13_0(slot1, 1) ~= 0 then
			slot2 = slot2 .. "P"
		end

		if slot13_0(slot1, 2) ~= 0 then
			slot2 = slot2 .. "F"
		end

		if slot13_0(slot1, 4) ~= 0 then
			slot2 = slot2 .. "T"
		end

		if slot13_0(slot1, 8) ~= 0 then
			slot2 = slot2 .. "C"
		end

		if slot13_0(slot1, 16) ~= 0 then
			slot2 = slot2 .. "R"
		end

		if slot13_0(slot1, 32) ~= 0 then
			slot2 = slot2 .. "I"
		end

		slot0[slot1] = slot2

		return slot2
	end
})
slot48_0["XLOAD "] = {
	[0] = "",
	"R",
	"V",
	"RV",
	"U",
	"RU",
	"VU",
	"RVU"
}
slot48_0["CONV  "] = setmetatable({}, {
	__index = function (slot0, slot1)
		local slot2, slot3
		slot2 = slot47_0[slot13_0(slot14_0(slot1, 5), 31)] .. "." .. slot47_0[slot13_0(slot1, 31)]

		if slot13_0(slot1, 2048) ~= 0 then
			slot2 = slot2 .. " sext"
		end

		slot3 = slot14_0(slot1, 14)

		if slot3 == 2 then
			slot2 = slot2 .. " index"
		elseif slot3 == 3 then
			slot2 = slot2 .. " check"
		end

		slot0[slot1] = slot2

		return slot2
	end
})
slot48_0["FLOAD "] = slot2_0.irfield
slot48_0["FREF  "] = slot2_0.irfield
slot48_0.FPMATH = slot2_0.irfpm
slot48_0.BUFHDR = {
	[0] = "RESET",
	"APPEND"
}
slot48_0["TOSTR "] = {
	[0] = "INT",
	"NUM",
	"CHAR"
}

slot49_0 = function(slot0)
	if slot0 == "\n" then
		return "\\n"
	elseif slot0 == "\r" then
		return "\\r"
	elseif slot0 == "\t" then
		return "\\t"
	else
		return slot18_0("\\%03d", slot19_0(slot0))
	end
end

slot50_0 = function(slot0, slot1)
	local slot2
	slot2 = slot3_0(slot0, slot1)

	if slot2.loc then
		return slot2.loc
	elseif slot2.ffid then
		return slot2_0.ffnames[slot2.ffid]
	elseif slot2.addr then
		return slot18_0("C:%x", slot2.addr)
	else
		return "(?)"
	end
end

slot51_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7
	slot3, slot4, slot5 = slot7_0(slot0, slot1)
	slot6 = slot21_0(slot3)
	slot7 = nil

	if slot6 == "number" then
		if slot13_0(slot2 or 0, 196608) ~= 0 then
			slot7 = slot13_0(slot2, 131072) ~= 0 and "contpc" or "ftsz"
		elseif slot3 == 6755399441055744.0 then
			slot7 = "bias"
		else
			slot7 = slot18_0(slot3 > 0 and slot3 < 1.390671161567e-309 and "%+a" or "%+.14g", slot3)
		end
	elseif slot6 == "string" then
		slot7 = slot18_0(#slot3 > 20 and "\"%.20s\"~" or "\"%s\"", slot17_0(slot3, "%c", slot49_0))
	elseif slot6 == "function" then
		slot7 = slot50_0(slot3)
	elseif slot6 == "table" then
		slot7 = slot18_0("{%p}", slot3)
	elseif slot6 == "userdata" then
		if slot4 == 12 then
			slot7 = slot18_0("userdata:%p", slot3)
		else
			slot7 = slot18_0("[%p]", slot3)

			if slot7 == "[NULL]" then
				slot7 = "NULL"
			end
		end
	elseif slot4 == 21 then
		slot7 = slot16_0(slot22_0(slot3), 1, -3)

		if slot16_0(slot7, 1, 1) ~= "-" then
			slot7 = "+" .. slot7
		end
	elseif slot2 == 17137663 then
		return "----"
	else
		slot7 = slot22_0(slot3)
	end

	slot7 = slot46_0(slot18_0("%-4s", slot7), slot4)

	if slot5 then
		slot7 = slot18_0("%s @%d", slot7, slot5)
	end

	return slot7
end

slot52_0 = function(slot0, slot1)
	local slot2, slot7, slot8, slot9, slot10, slot11, slot12
	slot2 = 2

	for slot6 = 0, slot1[1] - 1 do
		slot7 = slot1[slot2]

		if slot14_0(slot7, 24) == slot6 then
			slot2 = slot2 + 1
			slot8 = slot13_0(slot7, 65535) - 32768

			if slot8 < 0 then
				slot28_0:write(slot51_0(slot0, slot8, slot7))
			elseif slot13_0(slot7, 524288) ~= 0 then
				slot28_0:write(slot46_0(slot18_0("%04d/%04d", slot8, slot8 + 1), 14))
			else
				slot9, slot10, slot11, slot12 = slot6_0(slot0, slot8)

				slot28_0:write(slot46_0(slot18_0("%04d", slot8), slot13_0(slot10, 31)))
			end

			slot28_0:write(slot13_0(slot7, 65536) == 0 and " " or "|")
		else
			slot28_0:write("---- ")
		end
	end

	slot28_0:write("]\n")
end

slot53_0 = function(slot0)
	local slot4, slot5
	slot4 = slot0

	slot28_0:write("---- TRACE ", slot4, " snapshots\n")

	for slot4 = 0, 1000000000 do
		slot5 = slot9_0(slot0, slot4)

		if not slot5 then
			break
		end

		slot28_0:write(slot18_0("#%-3d %04d [ ", slot4, slot5[0]))
		slot52_0(slot0, slot5)
	end
end

slot54_0 = function(slot0, slot1)
	local slot2, slot3
	if not slot26_0 then
		slot26_0 = require("jit.dis_" .. slot0_0.arch)
	end

	slot2 = slot13_0(slot0, 255)
	slot3 = slot14_0(slot0, 8)

	if slot2 == 253 or slot2 == 254 then
		return (slot3 == 0 or slot3 == 255) and " {sink" or slot18_0(" {%04d", slot1 - slot3)
	end

	if slot0 > 255 then
		return slot18_0("[%x]", slot3 * 4)
	end

	if slot2 < 128 then
		return slot26_0.regname(slot2)
	end

	return ""
end

slot55_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = nil

	if slot1 > 0 then
		slot3, slot4, slot5, slot6 = slot6_0(slot0, slot1)

		if slot13_0(slot4, 31) == 0 then
			slot1 = slot5
			slot2 = slot51_0(slot0, slot6)
		end
	end

	if slot1 < 0 then
		slot28_0:write(slot18_0("[0x%x](", tonumber(slot7_0(slot0, slot1))))
	else
		slot28_0:write(slot18_0("%04d (", slot1))
	end

	return slot2
end

slot56_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	if slot1 < 0 then
		slot28_0:write(slot51_0(slot0, slot1))
	else
		slot2, slot3, slot4, slot5 = slot6_0(slot0, slot1)
		slot6 = 6 * slot14_0(slot3, 8)

		if slot16_0(slot2_0.irnames, slot6 + 1, slot6 + 6) == "CARG  " then
			slot56_0(slot0, slot4)

			if slot5 < 0 then
				slot28_0:write(" ", slot51_0(slot0, slot5))
			else
				slot28_0:write(" ", slot18_0("%04d", slot5))
			end
		else
			slot28_0:write(slot18_0("%04d", slot1))
		end
	end
end

slot57_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24
	slot3 = slot5_0(slot0)

	if not slot3 then
		return
	end

	slot4 = slot3.nins

	slot28_0:write("---- TRACE ", slot0, " IR\n")

	slot5 = slot2_0.irnames
	slot6 = 65536
	slot7, slot8 = nil

	if slot1 then
		slot7 = slot9_0(slot0, 0)
		slot6 = slot7[0]
		slot8 = 0
	end

	for slot12 = 1, slot4 do
		if slot6 <= slot12 then
			if slot2 then
				slot28_0:write(slot18_0("....              SNAP   #%-3d [ ", slot8))
			else
				slot28_0:write(slot18_0("....        SNAP   #%-3d [ ", slot8))
			end

			slot52_0(slot0, slot7)

			slot8 = slot8 + 1
			slot7 = slot9_0(slot0, slot8)
			slot6 = slot7 and slot7[0] or 65536
		end

		slot13, slot14, slot15, slot16, slot17 = slot6_0(slot0, slot12)
		slot18 = 6 * slot14_0(slot14, 8)
		slot19 = slot13_0(slot14, 31)
		slot20 = slot16_0(slot5, slot18 + 1, slot18 + 6)

		if slot20 == "LOOP  " then
			if slot2 then
				slot28_0:write(slot18_0("%04d ------------ LOOP ------------\n", slot12))
			else
				slot28_0:write(slot18_0("%04d ------ LOOP ------------\n", slot12))
			end
		elseif slot20 ~= "NOP   " and slot20 ~= "CARG  " and (slot2 or slot20 ~= "RENAME") then
			slot21 = slot13_0(slot17, 255)

			if slot2 then
				slot28_0:write(slot18_0("%04d %-6s", slot12, slot54_0(slot17, slot12)))
			else
				slot28_0:write(slot18_0("%04d ", slot12))
			end

			slot28_0:write(slot18_0("%s%s %s %s ", (slot21 == 254 or slot21 == 253) and "}" or slot13_0(slot14, 128) == 0 and " " or ">", slot13_0(slot14, 64) == 0 and " " or "+", slot47_0[slot19], slot20))

			slot22 = slot13_0(slot13, 3)
			slot23 = slot13_0(slot13, 12)

			if slot16_0(slot20, 1, 4) == "CALL" then
				slot24 = nil

				if slot23 == 4 then
					slot28_0:write(slot18_0("%-10s  (", slot2_0.ircall[slot16]))
				else
					slot24 = slot55_0(slot0, slot16)
				end

				if slot15 ~= -1 then
					slot56_0(slot0, slot15)
				end

				slot28_0:write(")")

				if slot24 then
					slot28_0:write(" ctype ", slot24)
				end
			elseif slot20 == "CNEW  " and slot16 == -1 then
				slot28_0:write(slot51_0(slot0, slot15))
			elseif slot22 ~= 3 then
				if slot15 < 0 then
					slot28_0:write(slot51_0(slot0, slot15))
				else
					slot28_0:write(slot18_0(slot22 == 0 and "%04d" or "#%-3d", slot15))
				end

				if slot23 ~= 12 then
					if slot23 == 4 then
						slot24 = slot48_0[slot20]

						if slot24 and slot24[slot16] then
							slot28_0:write("  ", slot24[slot16])
						elseif slot20 == "UREFO " or slot20 == "UREFC " then
							slot28_0:write(slot18_0("  #%-3d", slot14_0(slot16, 8)))
						else
							slot28_0:write(slot18_0("  #%-3d", slot16))
						end
					elseif slot16 < 0 then
						slot28_0:write("  ", slot51_0(slot0, slot16))
					else
						slot28_0:write(slot18_0("  %04d", slot16))
					end
				end
			end

			slot28_0:write("\n")
		end
	end

	if slot7 then
		if slot2 then
			slot28_0:write(slot18_0("....              SNAP   #%-3d [ ", slot8))
		else
			slot28_0:write(slot18_0("....        SNAP   #%-3d [ ", slot8))
		end

		slot52_0(slot0, slot7)
	end
end

slot58_0 = ""
slot59_0 = 0

slot60_0 = function(slot0, slot1)
	if slot21_0(slot0) == "number" then
		if slot21_0(slot1) == "function" then
			slot1 = slot50_0(slot1)
		end

		slot0 = slot18_0(slot2_0.traceerr[slot0], slot1)
	end

	return slot0
end

slot61_0 = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8
	if slot0 == "stop" or slot0 == "abort" and slot29_0.a then
		if slot29_0.i then
			slot57_0(slot1, slot29_0.s, slot29_0.r and slot0 == "stop")
		elseif slot29_0.s then
			slot53_0(slot1)
		end

		if slot29_0.m then
			slot36_0(slot1)
		end
	end

	if slot0 == "start" then
		if slot29_0.H then
			slot28_0:write("<pre class=\"ljdump\">\n")
		end

		slot28_0:write("---- TRACE ", slot1, " ", slot0)

		if slot4 then
			slot28_0:write(" ", slot4, "/", slot5 == -1 and "stitch" or slot5)
		end

		slot28_0:write(" ", slot50_0(slot2, slot3), "\n")
	elseif slot0 == "stop" or slot0 == "abort" then
		slot28_0:write("---- TRACE ", slot1, " ", slot0)

		if slot0 == "abort" then
			slot28_0:write(" ", slot50_0(slot2, slot3), " -- ", slot60_0(slot4, slot5), "\n")
		else
			slot6 = slot5_0(slot1)
			slot7 = slot6.link
			slot8 = slot6.linktype

			if slot7 == slot1 or slot7 == 0 then
				slot28_0:write(" -> ", slot8, "\n")
			elseif slot8 == "root" then
				slot28_0:write(" -> ", slot7, "\n")
			else
				slot28_0:write(" -> ", slot7, " ", slot8, "\n")
			end
		end

		if slot29_0.H then
			slot28_0:write("</pre>\n\n")
		else
			slot28_0:write("\n")
		end
	else
		if slot0 == "flush" then
			slot32_0 = 0
			slot31_0 = {}
		end

		slot28_0:write("---- TRACE ", slot0, "\n\n")
	end

	slot28_0:flush()
end

slot62_0 = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	if slot3 ~= slot59_0 then
		slot59_0 = slot3
		slot58_0 = slot20_0(" .", slot3)
	end

	slot5 = nil

	if slot2 >= 0 then
		slot5 = slot25_0(slot1, slot2, slot58_0)

		if slot29_0.H then
			slot5 = slot17_0(slot5, "[<>&]", slot42_0)
		end
	else
		slot5 = "0000 " .. slot58_0 .. " FUNCC      \n"
		slot4 = slot1
	end

	if slot2 <= 0 then
		slot28_0:write(slot16_0(slot5, 1, -2), "         ; ", slot50_0(slot1), "\n")
	else
		slot28_0:write(slot5)
	end

	if slot2 >= 0 and slot13_0(slot4_0(slot1, slot2), 255) < 16 then
		slot28_0:write(slot25_0(slot1, slot2 + 1, slot58_0))
	end
end

slot63_0 = function(slot0, slot1, slot2, slot3, ...)
	local slot4
	slot28_0:write("---- TRACE ", slot0, " exit ", slot1, "\n")

	if slot29_0.X then
		slot4 = {
			...
		}

		if slot0_0.arch == "x64" then
			for slot8 = 1, slot2 do
				slot28_0:write(slot18_0(" %016x", slot4[slot8]))

				if slot8 % 4 == 0 then
					slot28_0:write("\n")
				end
			end
		else
			for slot8 = 1, slot2 do
				slot28_0:write(" ", slot15_0(slot4[slot8]))

				if slot8 % 8 == 0 then
					slot28_0:write("\n")
				end
			end
		end

		if slot0_0.arch == "mips" or slot0_0.arch == "mipsel" then
			for slot8 = 1, slot3, 2 do
				slot28_0:write(slot18_0(" %+17.14g", slot4[slot2 + slot8]))

				if slot8 % 8 == 7 then
					slot28_0:write("\n")
				end
			end
		else
			for slot8 = 1, slot3 do
				slot28_0:write(slot18_0(" %+17.14g", slot4[slot2 + slot8]))

				if slot8 % 4 == 0 then
					slot28_0:write("\n")
				end
			end
		end
	end
end

slot64_0 = function()
	if slot27_0 then
		slot27_0 = false

		slot0_0.attach(slot63_0)
		slot0_0.attach(slot62_0)
		slot0_0.attach(slot61_0)

		if slot28_0 and slot28_0 ~= slot23_0 and slot28_0 ~= slot24_0 then
			slot28_0:close()
		end

		slot28_0 = nil
	end
end

slot65 = function(slot0, slot1)
	local slot2, slot4, slot5, slot3_1
	if slot27_0 then
		slot64_0()
	end

	slot2 = os.getenv("TERM")
	slot3_1 = (slot2 and slot2:match("color") or os.getenv("COLORTERM")) and "A" or "T"
	slot0 = slot0 and slot17_0(slot0, "[TAH]", function (slot0)
		slot3_1 = slot0

		return ""
	end)
	slot4 = {
		b = true,
		i = true,
		m = true,
		t = true
	}

	if slot0 and slot0 ~= "" then
		slot5 = slot16_0(slot0, 1, 1)

		if slot5 ~= "+" and slot5 ~= "-" then
			slot4 = {}
		end

		for slot9 = 1, #slot0 do
			slot4[slot16_0(slot0, slot9, slot9)] = slot5 ~= "-"
		end
	end

	slot29_0 = slot4

	if slot4.t or slot4.b or slot4.i or slot4.s or slot4.m then
		slot0_0.attach(slot61_0, "trace")
	end

	if slot4.b then
		slot0_0.attach(slot62_0, "record")

		if not slot25_0 then
			slot25_0 = require("jit.bc").line
		end
	end

	if slot4.x or slot4.X then
		slot0_0.attach(slot63_0, "texit")
	end

	slot1 = slot1 or os.getenv("LUAJIT_DUMPFILE")

	if slot1 then
		slot5 = slot1 == "-" and slot23_0
		slot28_0 = slot5 or assert(io.open(slot1, "w"))
	else
		slot28_0 = slot23_0
	end

	slot4[slot3_1] = true

	if slot3_1 == "A" then
		slot46_0 = slot40_0
		slot47_0 = slot41_0
	elseif slot3_1 == "H" then
		slot46_0 = slot43_0
		slot47_0 = slot44_0

		slot28_0:write(slot45_0)
	else
		slot46_0 = slot39_0
		slot47_0 = slot37_0
	end

	slot27_0 = true
end

return {
	on = slot65,
	off = slot64_0,
	start = slot65
}
