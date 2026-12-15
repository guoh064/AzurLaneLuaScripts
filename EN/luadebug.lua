local slot2, slot4, slot7, slot25, slot31, slot0_0, slot1_0, slot3_0, slot5_0, slot6_0, slot8_0, slot9_0, slot10_0, slot11_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot21_0, slot20_0, slot22_0, slot23_0, slot24_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot32_0, slot33_0, slot34_0, slot35_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot41_0, slot42_0, slot43_0, slot44_0, slot45_0, slot47_0, slot48_0, slot49_0
slot0_0, slot1_0 = nil
slot2 = require
slot3_0, slot4 = nil
slot4 = (not loadstring or loadstring) and load
slot5_0 = setfenv
slot5_0 = slot5_0 or function (slot0, slot1_1)
	local slot2, slot3
	slot2 = 1

	while true do
		slot3 = debug.getupvalue(slot0, slot2)

		if slot3 == "_ENV" then
			debug.upvaluejoin(slot0, slot2, function ()
				return slot1_1
			end, 1)

			break
		elseif not slot3 then
			break
		end

		slot2 = slot2 + 1
	end

	return slot0
end
slot6_0 = {}
slot7 = nil

if LuaDebugTool then
	slot7 = LuaDebugTool
elseif CS and CS.LuaDebugTool then
	slot7 = CS.LuaDebugTool
end

slot8_0 = slot7
slot9_0 = slot4
slot10_0 = debug.getinfo

slot11_0 = function()
	local slot4, slot5, slot6, slot0_1, slot1_1, slot2_1, slot3_1
	slot0_1 = _G
	slot1_1 = require("string")
	slot2_1 = require("math")
	slot3_1 = require("socket.core")
	slot4 = slot3_1

	slot4.connect4 = function(slot0, slot1, slot2, slot3)
		return slot3_1.connect(slot0, slot1, slot2, slot3, "inet")
	end

	slot4.connect6 = function(slot0, slot1, slot2, slot3)
		return slot3_1.connect(slot0, slot1, slot2, slot3, "inet6")
	end

	if not slot4.connect then
		slot4.connect = function(slot0, slot1, slot2, slot3)
			local slot4, slot5, slot6, slot7
			slot4, slot5 = slot3_1.tcp()

			if not slot4 then
				return nil, slot5
			end

			if slot2 then
				slot6, slot7 = slot4:bind(slot2, slot3, -1)

				if not slot6 then
					return nil, slot7
				end
			end

			slot6, slot7 = slot4:connect(slot0, slot1)

			if not slot6 then
				return nil, slot7
			end

			return slot4
		end
	end

	slot4.bind = function(slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot12
		if slot0 == "*" then
			slot0 = "0.0.0.0"
		end

		slot3, slot4 = slot3_1.dns.getaddrinfo(slot0)

		if not slot3 then
			return nil, slot4
		end

		slot5, slot6 = nil
		slot4 = "no info on address"

		for slot10, slot11 in slot0_1.ipairs(slot3) do
			if slot11.family == "inet" then
				slot5, slot4 = slot3_1.tcp4()
			else
				slot5, slot4 = slot3_1.tcp6()
			end

			if not slot5 then
				return nil, slot4
			end

			slot5:setoption("reuseaddr", true)

			slot12, slot4 = slot5:bind(slot11.addr, slot1)

			if not slot12 then
				slot5:close()
			else
				slot12, slot4 = slot5:listen(slot2)

				if not slot12 then
					slot5:close()
				else
					return slot5
				end
			end
		end

		return nil, slot4
	end

	slot4.try = slot4.newtry()

	slot4.choose = function(slot0_2)
		return function (slot0, slot1, slot2)
			local slot3, slot4
			slot4 = slot0

			if slot0_1.type(slot4) ~= "string" then
				slot4 = slot0
				slot2 = slot1
				slot1 = slot4
				slot0 = "default"
			end

			slot3 = slot0_2[slot0 or "nil"]

			if not slot3 then
				slot0_1.error("unknown key (" .. slot0_1.tostring(slot0) .. ")", 3)
			else
				return slot3(slot1, slot2)
			end
		end
	end

	slot5 = {}
	slot6 = {}
	slot4.sourcet = slot5
	slot4.sinkt = slot6
	slot4.BLOCKSIZE = 2048

	slot6["close-when-done"] = function (slot0_2)
		return slot0_1.setmetatable({
			getfd = function ()
				return slot0_2:getfd()
			end,
			dirty = function ()
				return slot0_2:dirty()
			end
		}, {
			__call = function (slot0, slot1, slot2)
				if not slot1 then
					slot0_2:close()

					return 1
				else
					return slot0_2:send(slot1)
				end
			end
		})
	end

	slot6["keep-open"] = function (slot0_2)
		return slot0_1.setmetatable({
			getfd = function ()
				return slot0_2:getfd()
			end,
			dirty = function ()
				return slot0_2:dirty()
			end
		}, {
			__call = function (slot0, slot1, slot2)
				if slot1 then
					return slot0_2:send(slot1)
				else
					return 1
				end
			end
		})
	end

	slot6.default = slot6["keep-open"]
	slot4.sink = slot4.choose(slot6)

	slot5["by-length"] = function (slot0_2, slot1_2)
		return slot0_1.setmetatable({
			getfd = function ()
				return slot0_2:getfd()
			end,
			dirty = function ()
				return slot0_2:dirty()
			end
		}, {
			__call = function ()
				local slot1, slot2
				if slot1_2 <= 0 then
					return nil
				end

				slot1, slot2 = slot0_2:receive(slot2_1.min(slot3_1.BLOCKSIZE, slot1_2))

				if slot2 then
					return nil, slot2
				end

				slot1_2 = slot1_2 - slot1_1.len(slot1)

				return slot1
			end
		})
	end

	slot5["until-closed"] = function (slot0_2)
		local slot1_2
		slot1_2 = nil

		return slot0_1.setmetatable({
			getfd = function ()
				return slot0_2:getfd()
			end,
			dirty = function ()
				return slot0_2:dirty()
			end
		}, {
			__call = function ()
				local slot0, slot1, slot2
				if slot1_2 then
					return nil
				end

				slot0, slot1, slot2 = slot0_2:receive(slot3_1.BLOCKSIZE)

				if not slot1 then
					return slot0
				elseif slot1 == "closed" then
					slot0_2:close()

					slot1_2 = 1

					return slot2
				else
					return nil, slot1
				end
			end
		})
	end

	slot5.default = slot5["until-closed"]
	slot4.source = slot4.choose(slot5)

	return slot4
end

slot13_0 = print
slot14_0, slot15_0 = nil
slot16_0 = (function ()
	local slot13, slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1, slot14_1, slot15_1, slot16_1, slot17_1
	slot0_1 = require("math")
	slot1_1 = require("string")
	slot2_1 = require("table")
	slot3_1 = nil
	slot4_1 = {}
	slot5_1 = {}
	slot4_1.EMPTY_ARRAY = {}
	slot4_1.EMPTY_OBJECT = {}
	slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13, slot14_1, slot15_1 = nil

	slot4_1.encode = function(slot0)
		local slot1, slot2, slot3, slot4
		if slot0 == nil then
			return "null"
		end

		slot1 = type(slot0)

		if slot1 == "string" then
			return "\"" .. slot5_1.encodeString(slot0) .. "\""
		end

		if slot1 == "number" or slot1 == "boolean" then
			return tostring(slot0)
		end

		if slot1 == "table" then
			slot2 = {}
			slot3, slot4 = slot14_1(slot0)

			if slot3 then
				for slot8 = 1, slot4 do
					slot2_1.insert(slot2, slot4_1.encode(slot0[slot8]))
				end
			else
				for slot8, slot9 in pairs(slot0) do
					if slot15_1(slot8) and slot15_1(slot9) then
						slot2_1.insert(slot2, "\"" .. slot5_1.encodeString(slot8) .. "\":" .. slot4_1.encode(slot9))
					end
				end
			end

			if slot3 then
				return "[" .. slot2_1.concat(slot2, ",") .. "]"
			else
				return "{" .. slot2_1.concat(slot2, ",") .. "}"
			end
		end

		if slot1 == "function" and slot0 == slot4_1.null then
			return "null"
		end

		assert(false, "encode attempt to encode unsupported type " .. slot1 .. ":" .. tostring(slot0))
	end

	slot4_1.decode = function(slot0, slot1)
		local slot2
		slot1 = slot12_1(slot0, slot1 and slot1 or 1)

		assert(slot1 <= slot1_1.len(slot0), "Unterminated JSON encoded object found at position in [" .. slot0 .. "]")

		slot2 = slot1_1.sub(slot0, slot1, slot1)

		if slot2 == "{" then
			return slot10_1(slot0, slot1)
		end

		if slot2 == "[" then
			return slot6_1(slot0, slot1)
		end

		if slot1_1.find("+-0123456789.e", slot2, 1, true) then
			return slot9_1(slot0, slot1)
		end

		if slot2 == "\"" or slot2 == "'" then
			return slot11_1(slot0, slot1)
		end

		if slot1_1.sub(slot0, slot1, slot1 + 1) == "/*" then
			return slot4_1.decode(slot0, slot7_1(slot0, slot1))
		end

		return slot8_1(slot0, slot1)
	end

	slot4_1.null = function()
		return slot4_1.null
	end

	slot6_1 = function(slot0, slot1)
		local slot2, slot3, slot4
		slot2 = {}
		slot3 = slot1_1.len(slot0)

		assert(slot1_1.sub(slot0, slot1, slot1) == "[", "decode_scanArray called but array does not start at position " .. slot1 .. " in string:\n" .. slot0)

		slot1 = slot1 + 1

		repeat
			slot1 = slot12_1(slot0, slot1)

			assert(slot1 <= slot3, "JSON String ended unexpectedly scanning array.")

			slot4 = slot1_1.sub(slot0, slot1, slot1)

			if slot4 == "]" then
				return slot2, slot1 + 1
			end

			if slot4 == "," then
				slot1 = slot12_1(slot0, slot1 + 1)
			end

			assert(slot1 <= slot3, "JSON String ended unexpectedly scanning array.")

			slot3_1, slot1 = slot4_1.decode(slot0, slot1)

			slot2_1.insert(slot2, slot3_1)
		until false
	end

	slot7_1 = function(slot0, slot1)
		local slot2
		assert(slot1_1.sub(slot0, slot1, slot1 + 1) == "/*", "decode_scanComment called but comment does not start at position " .. slot1)

		slot2 = slot1_1.find(slot0, "*/", slot1 + 2)

		assert(slot2 ~= nil, "Unterminated comment in string at " .. slot1)

		return slot2 + 2
	end

	slot8_1 = function(slot0, slot1)
		local slot2
		slot2 = {
			["false"] = false,
			["true"] = true
		}

		for slot7, slot8 in pairs({
			"true",
			"false",
			"null"
		}) do
			if slot1_1.sub(slot0, slot1, slot1 + slot1_1.len(slot8) - 1) == slot8 then
				return slot2[slot8], slot1 + slot1_1.len(slot8)
			end
		end

		assert(nil, "Failed to scan constant from string " .. slot0 .. " at starting position " .. slot1)
	end

	slot9_1 = function(slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6
		slot2 = slot1 + 1
		slot3 = slot1_1.len(slot0)
		slot4 = "+-0123456789.e"

		while slot1_1.find(slot4, slot1_1.sub(slot0, slot2, slot2), 1, true) and slot2 <= slot3 do
			slot2 = slot2 + 1
		end

		slot5 = "return " .. slot1_1.sub(slot0, slot1, slot2 - 1)
		slot6 = slot9_0(slot5)

		assert(slot6, "Failed to scan number [ " .. slot5 .. "] in JSON string at position " .. slot1 .. " : " .. slot2)

		return slot6(), slot2
	end

	slot10_1 = function(slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6
		slot2 = {}
		slot3 = slot1_1.len(slot0)
		slot4, slot5 = nil

		assert(slot1_1.sub(slot0, slot1, slot1) == "{", "decode_scanObject called but object does not start at position " .. slot1 .. " in string:\n" .. slot0)

		slot1 = slot1 + 1

		repeat
			slot1 = slot12_1(slot0, slot1)

			assert(slot1 <= slot3, "JSON string ended unexpectedly while scanning object.")

			slot6 = slot1_1.sub(slot0, slot1, slot1)

			if slot6 == "}" then
				return slot2, slot1 + 1
			end

			if slot6 == "," then
				slot1 = slot12_1(slot0, slot1 + 1)
			end

			assert(slot1 <= slot3, "JSON string ended unexpectedly scanning object.")

			slot4, slot1 = slot4_1.decode(slot0, slot1)

			assert(slot1 <= slot3, "JSON string ended unexpectedly searching for value of key " .. slot4)

			slot1 = slot12_1(slot0, slot1)

			assert(slot1 <= slot3, "JSON string ended unexpectedly searching for value of key " .. slot4)
			assert(slot1_1.sub(slot0, slot1, slot1) == ":", "JSON object key-value assignment mal-formed at " .. slot1)

			slot1 = slot12_1(slot0, slot1 + 1)

			assert(slot1 <= slot3, "JSON string ended unexpectedly searching for value of key " .. slot4)

			slot2[slot4], slot1 = slot4_1.decode(slot0, slot1)
		until false
	end

	slot16_1 = {
		["\\n"] = "\n",
		["\\t"] = "\t",
		["\\f"] = "",
		["\\r"] = "\r",
		["\\b"] = ""
	}

	setmetatable(slot16_1, {
		__index = function (slot0, slot1)
			return slot1_1.sub(slot1, 2)
		end
	})

	slot11_1 = function(slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
		assert(slot1, "decode_scanString(..) called without start position")

		slot2 = slot1_1.sub(slot0, slot1, slot1)

		assert(slot2 == "\"" or slot2 == "'", "decode_scanString called for a non-string")

		slot3 = {}
		slot4 = slot1
		slot5 = slot1

		while slot1_1.find(slot0, slot2, slot5 + 1) ~= slot5 + 1 do
			slot6 = slot5
			slot4, slot5 = slot1_1.find(slot0, "\\.", slot5 + 1)
			slot7, slot8 = slot1_1.find(slot0, slot2, slot6 + 1)

			if not slot4 or slot7 < slot4 then
				slot5 = slot8 - 1
				slot4 = slot7
			end

			slot2_1.insert(slot3, slot1_1.sub(slot0, slot6 + 1, slot4 - 1))

			if slot1_1.sub(slot0, slot4, slot5) == "\\u" then
				slot9 = slot1_1.sub(slot0, slot5 + 1, slot5 + 4)
				slot5 = slot5 + 4
				slot10 = tonumber(slot9, 16)

				assert(slot10, "String decoding failed: bad Unicode escape " .. slot9 .. " at position " .. slot4 .. " : " .. slot5)

				slot11 = nil

				slot2_1.insert(slot3, (slot10 >= 128 or slot1_1.char(slot10 % 128)) and (slot10 >= 2048 or slot1_1.char(192 + slot0_1.floor(slot10 / 64) % 32, 128 + slot10 % 64)) and slot1_1.char(224 + slot0_1.floor(slot10 / 4096) % 16, 128 + slot0_1.floor(slot10 / 64) % 64, 128 + slot10 % 64))
			else
				slot2_1.insert(slot3, slot16_1[slot1_1.sub(slot0, slot4, slot5)])
			end
		end

		slot2_1.insert(slot3, slot1_1.sub(slot5, slot5 + 1))
		assert(slot1_1.find(slot0, slot2, slot5 + 1), "String decoding failed: missing closing " .. slot2 .. " at position " .. slot5 .. "(for string at position " .. slot1 .. ")")

		return slot2_1.concat(slot3, ""), slot5 + 2
	end

	slot12_1 = function(slot0, slot1)
		local slot2, slot3
		slot2 = " \n\r\t"
		slot3 = slot1_1.len(slot0)

		while slot1_1.find(slot2, slot1_1.sub(slot0, slot1, slot1), 1, true) and slot1 <= slot3 do
			slot1 = slot1 + 1
		end

		return slot1
	end

	slot17_1 = {
		[""] = "\\f",
		[""] = "\\b",
		["\n"] = "\\n",
		["\r"] = "\\r",
		["\t"] = "\\t",
		["\\"] = "\\\\",
		["/"] = "\\/",
		["\""] = "\\\""
	}

	slot5_1.encodeString = function(slot0)
		local slot1
		slot1 = tostring(slot0)

		return slot1:gsub(".", function (slot0)
			return slot17_1[slot0]
		end)
	end

	slot14_1 = function(slot0)
		local slot1
		if slot0 == slot4_1.EMPTY_ARRAY then
			return true, 0
		end

		if slot0 == slot4_1.EMPTY_OBJECT then
			return false
		end

		slot1 = 0

		for slot5, slot6 in pairs(slot0) do
			if type(slot5) == "number" and slot0_1.floor(slot5) == slot5 and slot5 >= 1 then
				if not slot15_1(slot6) then
					return false
				end

				slot1 = slot0_1.max(slot1, slot5)
			elseif slot5 == "n" then
				if slot6 ~= (slot0.n or #slot0) then
					return false
				end
			elseif slot15_1(slot6) then
				return false
			end
		end

		return true, slot1
	end

	slot15_1 = function(slot0)
		local slot1
		slot1 = type(slot0)

		return slot1 == "string" or slot1 == "boolean" or slot1 == "number" or slot1 == "nil" or slot1 == "table" or slot1 == "function" and slot0 == slot4_1.null
	end

	return slot4_1
end)()
slot17_0 = {
	StepIn = false,
	StepInLevel = 0,
	isFoxGloryProject = false,
	StepNext = false,
	version = "1.0.7",
	isHook = true,
	isDebugPrint = true,
	StepNextLevel = 0,
	isProntToConsole = 1,
	currentFileName = "",
	Run = true,
	DebugLuaFie = "",
	StepOut = false,
	hookType = "lrc",
	fileMaps = {},
	breakInfos = {},
	pathCachePaths = {},
	splitFilePaths = {}
}
slot18_0 = nil
slot19_0 = coroutine.resume

slot21_0 = function(slot0, ...)
	if slot17_0.isHook and coroutine.status(slot0) ~= "dead" then
		debug.sethook(slot0, slot18_0, "lrc")
	end

	return slot19_0(slot0, ...)
end

coroutine.resume = slot21_0
slot17_0.event = {
	C2S_StepOutResponse = 13,
	S2C_StepOutRequest = 12,
	C2S_StepInResponse = 11,
	C2S_NextResponseOver = 9,
	S2C_ReqVar = 5,
	C2S_DebugXpCall = 20,
	C2S_LuaPrint = 14,
	S2C_SetBreakPoints = 1,
	C2S_NextResponse = 8,
	S2C_DebugClose = 21,
	C2S_ReqVar = 6,
	S2C_NextRequest = 7,
	C2S_LoadLuaScript = 18,
	C2S_SetBreakPoints = 2,
	S2C_LoadLuaScript = 16,
	S2C_StepInRequest = 10,
	C2S_HITBreakPoint = 4,
	S2C_RUN = 3,
	C2S_SetSocketName = 17
}

print = function(...)
	local slot0, slot1
	if slot17_0.isProntToConsole == 1 or slot17_0.isProntToConsole == 3 then
		slot13_0(...)
	end

	if (slot17_0.isProntToConsole == 1 or slot17_0.isProntToConsole == 2) and slot14_0 then
		slot0 = {
			...
		}
		slot1 = ""

		if #slot0 == 0 then
			slot0 = {
				"nil"
			}
		end

		for slot5, slot6 in pairs(slot0) do
			slot1 = slot1 .. tostring(slot6) .. "\t"
		end

		slot14_0:send(slot16_0.encode({
			event = slot17_0.event.C2S_LuaPrint,
			data = {
				type = 1,
				msg = slot6_0.encode(slot1)
			}
		}) .. "__debugger_k0204__")
	end
end

luaIdePrintWarn = function(...)
	local slot0, slot1
	if slot17_0.isProntToConsole == 1 or slot17_0.isProntToConsole == 3 then
		slot13_0(...)
	end

	if (slot17_0.isProntToConsole == 1 or slot17_0.isProntToConsole == 2) and slot14_0 then
		slot0 = {
			...
		}
		slot1 = ""

		if #slot0 == 0 then
			slot0 = {
				"nil"
			}
		end

		for slot5, slot6 in pairs(slot0) do
			slot1 = slot1 .. tostring(slot6) .. "\t"
		end

		slot14_0:send(slot16_0.encode({
			event = slot17_0.event.C2S_LuaPrint,
			data = {
				type = 2,
				msg = slot6_0.encode(slot1)
			}
		}) .. "__debugger_k0204__")
	end
end

luaIdePrintErr = function(...)
	local slot0, slot1
	if slot17_0.isProntToConsole == 1 or slot17_0.isProntToConsole == 3 then
		slot13_0(...)
	end

	if (slot17_0.isProntToConsole == 1 or slot17_0.isProntToConsole == 2) and slot14_0 then
		slot0 = {
			...
		}
		slot1 = ""

		if #slot0 == 0 then
			slot0 = {
				"nil"
			}
		end

		for slot5, slot6 in pairs(slot0) do
			slot1 = slot1 .. tostring(slot6) .. "\t"
		end

		slot14_0:send(slot16_0.encode({
			event = slot17_0.event.C2S_LuaPrint,
			data = {
				type = 3,
				msg = slot6_0.encode(slot1)
			}
		}) .. "__debugger_k0204__")
	end
end

slot20_0 = function(slot0, slot1)
	local slot2, slot3
	slot2 = string.find(slot0, slot1, 1)

	while slot2 do
		slot3 = string.find(slot0, slot1, slot2 + 1)

		if not slot3 then
			break
		else
			slot2 = slot3
		end
	end

	return slot2
end

slot21_0 = function(slot0)
	local slot1, slot2, slot3
	slot1, slot2 = string.find(slot0, "/%.%./")

	if slot1 then
		slot3 = string.sub(slot0, 1, slot1 - 1)

		return slot21_0(string.sub(slot3, 1, slot20_0(slot3, "/") - 1) .. string.sub(slot0, slot2))
	else
		return slot0
	end
end

slot22_0 = function(slot0)
	local slot1, slot2, slot4, slot5, slot6, slot7, slot8
	slot1, slot2 = nil
	slot0 = slot0:gsub("\\", "/"):gsub("//", "/"):gsub("/./", "/")

	if slot0:find("@") == 1 then
		slot0 = slot0:sub(2)
	end

	if slot0:find("%./") == 1 then
		slot0 = slot0:sub(3)
	end

	slot0 = slot21_0(slot0)
	slot4 = string.len(slot0)
	slot5 = {
		".lua",
		".txt.lua",
		".txt",
		".bytes"
	}

	table.sort(slot5, function (slot0, slot1)
		return string.len(slot1) < string.len(slot0)
	end)

	slot6 = {}

	for slot10, slot11 in ipairs(slot5) do
		table.insert(slot6, string.len(slot11))
	end

	slot7 = string.len(slot0)

	for slot11, slot12 in ipairs(slot5) do
		if string.sub(slot0, slot7 - slot6[slot11] + 1) == slot12 then
			slot0 = string.sub(slot0, 1, slot7 - slot6[slot11])

			break
		end
	end

	slot8 = slot20_0(slot0, "/")

	if slot8 then
		slot1 = string.sub(slot0, slot8 + 1)
		slot2 = string.sub(slot0, 1, slot8)
		slot0 = slot2 .. slot1
	else
		slot8 = slot20_0(slot0, "%.")

		if not slot8 then
			slot1 = slot0
			slot2 = ""
		else
			slot2 = string.sub(slot0, 1, slot8):gsub("%.", "/")
			slot1 = string.sub(slot0, slot8 + 1)
			slot0 = slot2 .. slot1
		end
	end

	return slot0, slot2, slot1
end

slot23_0 = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot0_1 = tostring(slot0_1)
	slot1_1 = tostring(slot1_1)

	if slot1_1 == "" then
		return false
	end

	slot2_1 = 0
	slot3 = {}

	for slot7, slot8 in function ()
		return string.find(slot0_1, slot1_1, slot2_1, true)
	end, nil, nil do
		table.insert(slot3, string.sub(slot0_1, slot2_1, slot7 - 1))

		slot2_1 = slot8 + 1
	end

	table.insert(slot3, string.sub(slot0_1, slot2_1))

	return slot3
end

slot24_0 = function(slot0)
	return string.gsub(string.gsub(slot0, "^[ \t\n\r]+", ""), "[ \t\n\r]+$", "")
end

slot25 = function(slot0, slot1, slot2_1)
	local slot11, slot12, slot3_1, slot4_1, slot5_1, slot7_1
	if type(slot2_1) ~= "number" then
		slot2_1 = 3
	end

	slot3_1 = {}
	slot4_1 = {}

	slot5_1 = function(slot0)
		if type(slot0) == "string" then
			slot0 = "\"" .. slot0 .. "\""
		end

		return tostring(slot0)
	end

	slot7_1 = print

	slot7_1("dump from: " .. slot24_0(slot23_0(debug.traceback("", 2), "\n")[3]))

	slot7_1 = function(slot0, slot1, slot2, slot3, slot4)
		local slot5, slot6, slot7, slot8, slot9, slot16
		slot1 = slot1 or "<var>"
		slot5 = ""

		if type(slot4) == "number" then
			slot5 = string.rep(" ", slot4 - string.len(slot5_1(slot1)))
		end

		if type(slot0) ~= "table" then
			slot4_1[#slot4_1 + 1] = string.format("%s%s%s = %s", slot2, slot5_1(slot1), slot5, slot5_1(slot0))
		elseif slot3_1[slot0] then
			slot4_1[#slot4_1 + 1] = string.format("%s%s%s = *REF*", slot2, slot1, slot5)
		else
			slot3_1[slot0] = true

			if slot2_1 < slot3 then
				slot4_1[#slot4_1 + 1] = string.format("%s%s = *MAX NESTING*", slot2, slot1)
			else
				slot4_1[#slot4_1 + 1] = string.format("%s%s = {", slot2, slot5_1(slot1))
				slot6 = slot2 .. "    "
				slot7 = {}
				slot8 = 0
				slot9 = {}

				for slot13, slot14 in pairs(slot0) do
					slot7[#slot7 + 1] = slot13
					slot16 = string.len(slot5_1(slot13))

					if slot8 < slot16 then
						slot8 = slot16
					end

					slot9[slot13] = slot14
				end

				table.sort(slot7, function (slot0, slot1)
					if type(slot0) == "number" and type(slot1) == "number" then
						return slot0 < slot1
					else
						return tostring(slot0) < tostring(slot1)
					end
				end)

				for slot13, slot14 in ipairs(slot7) do
					slot7_1(slot9[slot14], slot14, slot6, slot3 + 1, slot8)
				end

				slot4_1[#slot4_1 + 1] = string.format("%s}", slot2)
			end
		end
	end

	slot11 = "- "
	slot12 = 1

	slot7_1(slot0, slot1, slot11, slot12)

	for slot11, slot12 in ipairs(slot4_1) do
		print(slot12)
	end
end

slot26_0 = function(slot0, slot1_1)
	local slot2, slot4, slot5, slot3_1
	slot2 = type(slot1_1)
	slot3_1 = ""

	if slot2 ~= "table" then
		slot3_1 = slot6_0.encode(tostring(slot1_1))
	elseif slot17_0.isFoxGloryProject then
		slot3_1 = slot6_0.encode("table")
	else
		slot4, slot5 = xpcall(function ()
			slot3_1 = tostring(slot1_1)
			slot3_1 = slot6_0.encode(slot3_1)
		end, function (slot0)
			slot3_1 = slot6_0.encode("table")
		end)
	end

	return {
		name = slot0,
		valueType = slot2,
		valueStr = slot3_1
	}
end

slot27_0 = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1 = 1
	slot2 = {}

	while true do
		slot3, slot4 = debug.getlocal(slot0, slot1)

		if not slot3 then
			break
		end

		if slot3 ~= "(*temporary)" then
			slot2[slot3] = slot4
		end

		slot1 = slot1 + 1
	end

	slot3 = slot10_0(slot0, "f").func
	slot1 = 1
	slot4 = {}

	while slot3 do
		slot5, slot6 = debug.getupvalue(slot3, slot1)

		if not slot5 then
			break
		end

		if slot5 == "_ENV" then
			slot4._ENV_ = slot6
		else
			slot4[slot5] = slot6
		end

		slot1 = slot1 + 1
	end

	return {
		locals = slot2,
		ups = slot4
	}
end

slot0_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot11, slot12, slot13, slot14, slot15, slot17
	slot2 = {}
	slot3 = {}
	slot4 = {}
	slot5 = {}
	slot6 = 0

	for slot10 = slot0, 100 do
		slot11 = slot10_0(slot10)
		slot12 = true

		if slot10 == slot0 then
			slot13 = slot11.source

			if slot13:find(slot17_0.DebugLuaFie) then
				return
			end

			if slot13 == "=[C]" then
				slot12 = false
			end
		end

		if not slot11 then
			break
		end

		if slot12 then
			slot13, slot14, slot15 = slot22_0(slot11.source)
			slot6 = slot10
			slot17 = slot27_0(slot10 + 1)

			table.insert(slot3, {
				src = slot13,
				scoreName = slot11.name,
				currentline = slot11.currentline,
				linedefined = slot11.linedefined,
				what = slot11.what,
				nameWhat = slot11.namewhat
			})
			table.insert(slot4, slot17)
			table.insert(slot5, slot11.func)
		end

		if slot11.what == "main" then
			break
		end
	end

	slot7 = {
		stack = slot3,
		vars = slot4,
		funcs = slot5
	}
	slot8 = {
		stack = slot7.stack,
		vars = slot7.vars,
		funcs = slot7.funcs,
		event = slot1,
		funcsLength = #slot7.funcs
	}
	slot17_0.currentTempFunc = slot8.funcs[1]

	return slot8
end

slot28_0 = nil

slot29_0 = function()
	local slot0, slot1, slot2
	if jit and slot17_0.debugLuaType ~= "jit" then
		print("当前luajit版本为: " .. jit.version .. " 请使用LuaDebugjit 进行调试!")
	end

	if slot15_0 then
		slot0, slot1 = slot15_0:receive()

		if slot0 then
			slot2 = slot16_0.decode(slot0)

			if slot2.event == slot17_0.event.S2C_SetBreakPoints then
				slot28_0(slot2.data)
			elseif slot2.event == slot17_0.event.S2C_LoadLuaScript then
				slot3_0(slot2.data, false)
			end
		end
	end
end

slot30_0 = function(slot0_1)
	local slot2, slot1_1
	if slot17_0.splitFilePaths[slot0_1] then
		return slot17_0.splitFilePaths[slot0_1]
	end

	slot1_1 = 0
	slot2 = {}

	for slot6, slot7 in function ()
		return string.find(slot0_1, "/", slot1_1, true)
	end, nil, nil do
		table.insert(slot2, string.sub(slot0_1, slot1_1, slot6 - 1))

		slot1_1 = slot7 + 1
	end

	table.insert(slot2, string.sub(slot0_1, slot1_1))

	slot17_0.splitFilePaths[slot0_1] = slot2

	return slot2
end

slot28_0 = function(slot0)
	local slot1, slot2, slot7, slot8, slot9
	slot1 = slot17_0.breakInfos

	for slot5, slot6 in ipairs(slot0) do
		slot6.fileName = string.lower(slot6.fileName)
		slot6.serverPath = string.lower(slot6.serverPath)
		slot7 = slot1[slot6.fileName]

		if not slot7 then
			slot1[slot6.fileName] = {}
			slot7 = slot1[slot6.fileName]
		end

		if not slot6.breakDatas or #slot6.breakDatas == 0 then
			slot7[slot6.serverPath] = nil
		else
			slot8 = slot7[slot6.serverPath]

			if not slot8 then
				slot8 = {
					pathNames = slot30_0(slot6.serverPath),
					hitCounts = {}
				}
				slot7[slot6.serverPath] = slot8
			end

			slot9 = {}

			for slot13, slot14 in ipairs(slot6.breakDatas) do
				slot9[slot14.line] = slot14

				if slot14.hitCondition and slot14.hitCondition ~= "" then
					slot14.hitCondition = tonumber(slot14.hitCondition)
				else
					slot14.hitCondition = 0
				end

				if not slot8.hitCounts[slot14.line] then
					slot8.hitCounts[slot14.line] = 0
				end
			end

			slot8.lines = slot9

			for slot13, slot14 in pairs(slot8.hitCounts) do
				if not slot9[slot13] then
					slot8.hitCounts[slot13] = nil
				end
			end
		end

		slot8 = 0

		for slot12, slot13 in pairs(slot7) do
			slot8 = slot8 + 1
		end

		if slot8 == 0 then
			slot1[slot6.fileName] = nil
		end
	end

	slot2 = false

	for slot6, slot7 in pairs(slot1) do
		slot2 = true

		break
	end

	if slot2 then
		if not slot17_0.isHook then
			debug.sethook(slot18_0, "lrc")
		end

		slot17_0.isHook = true
	else
		if slot17_0.isHook then
			debug.sethook()
		end

		slot17_0.isHook = false
	end
end

slot31 = function(slot0)
	return slot17_0.breakInfos[slot0]
end

slot32_0 = "192.168.1.102"
slot33_0 = 7003

slot34_0 = function(slot0, slot1, slot2)
	slot0:send(slot16_0.encode({
		event = slot1,
		data = slot2
	}) .. "__debugger_k0204__")
end

debugger_conditionStr = function(slot0_1, slot1_1, slot2)
	local slot4, slot5
	slot4, slot5 = xpcall(function ()
		local slot0, slot1, slot2, slot3
		slot0 = {}
		slot1 = slot1_1[1].locals
		slot2 = slot1_1[1].ups

		if slot2 then
			for slot6, slot7 in pairs(slot2) do
				slot0[slot6] = slot7
			end
		end

		if slot1 then
			for slot6, slot7 in pairs(slot1) do
				slot0[slot6] = slot7
			end
		end

		setmetatable(slot0, {
			__index = _G
		})

		slot3 = slot9_0("return " .. slot0_1)

		slot5_0(slot3, slot0)

		return slot3()
	end, function (slot0)
		print(slot0)
	end)

	if slot4 and slot5 then
		slot2()
	end
end

slot3_0 = function(slot0_1, slot1_1)
	local slot3, slot4
	slot3, slot4 = xpcall(function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot7
		slot0 = slot0_1.luastr

		if slot1_1 then
			slot1 = {
				_G = _G
			}
			slot2 = slot0_1.frameId + 1
			slot3 = slot17_0.currentDebuggerData.funcs[slot2]
			slot4 = slot17_0.currentDebuggerData.vars[slot2]
			slot5 = slot4.locals

			for slot10, slot11 in pairs(slot4.ups) do
				slot1[slot10] = slot11
			end

			for slot10, slot11 in pairs(slot5) do
				slot1[slot10] = slot11
			end

			setmetatable(slot1, {
				__index = _G
			})

			slot7 = slot9_0(slot0)

			slot5_0(slot7, slot1)
			slot7()
		else
			slot9_0(slot0)()
		end
	end, function (slot0)
		print(slot0)
	end)

	if slot3 then
		slot34_0(slot14_0, slot17_0.event.C2S_LoadLuaScript, {
			msg = "执行代码成功"
		})

		if slot1_1 then
			slot34_0(slot14_0, slot17_0.event.C2S_HITBreakPoint, slot17_0.currentDebuggerData.stack)
		end
	else
		slot34_0(slot14_0, slot17_0.event.C2S_LoadLuaScript, {
			msg = "加载代码失败"
		})
	end
end

slot35_0 = function(slot0)
	local slot2, slot3
	slot0 = string.lower(slot0)

	if slot17_0.pathCachePaths[slot0] then
		slot17_0.currentLineFile = slot17_0.pathCachePaths[slot0]

		return slot17_0.pathCachePaths[slot0]
	end

	slot17_0.currentLineFile, slot2, slot3 = slot22_0(slot0)
	slot17_0.pathCachePaths[slot0] = slot3

	return slot3
end

slot36_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot8
	slot2 = slot8_0.getUserDataInfo(slot1)
	slot3 = {}

	if tolua and tolua.getpeer then
		slot4 = tolua.getpeer(slot1)

		if slot4 then
			for slot8, slot9 in pairs(slot4) do
				table.insert(slot3, slot26_0(slot8, slot9))
			end
		end
	end

	for slot7 = 1, slot2.Count do
		slot8 = slot2[slot7 - 1]

		table.insert(slot3, {
			csharp = true,
			name = slot8.name,
			valueType = slot8.valueType,
			valueStr = slot6_0.encode(slot8.valueStr),
			isValue = slot8.isValue
		})
	end

	return slot3
end

slot37_0 = function(slot0_1, slot1_1)
	local slot3, slot4, slot2_1
	slot2_1 = nil
	slot3, slot4 = xpcall(function ()
		local slot0
		slot0 = slot9_0("return " .. slot1_1)

		slot5_0(slot0, slot0_1)

		slot2_1 = slot0()
	end, function (slot0)
		print(slot0, "====>")

		slot2_1 = nil
	end)

	return slot2_1
end

slot38_0 = function(slot0, slot1, slot2)
	local slot3, slot7, slot8
	slot3 = ""

	for slot7 = slot2, #slot1 do
		slot8 = slot1[slot7]

		if slot8 == "[metatable]" then
			-- Nothing
		elseif slot7 == slot2 then
			if string.find(slot8, "%.") then
				if slot3 == "" then
					slot7 = slot2 + 1
					slot0 = slot0[slot8]
				end

				if slot7 >= #slot1 then
					return slot2, slot0
				end

				return slot38_0(slot0, slot1, slot7)
			else
				slot3 = slot8
			end
		else
			slot3 = string.find(slot8, "%[") and slot3 .. slot8 or type(slot8) == "string" and slot3 .. "[\"" .. slot8 .. "\"]" or slot3 .. "[" .. slot8 .. "]"
		end
	end

	return #slot1, slot37_0(slot0, slot3)
end

slot39_0 = function(slot0, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8, slot9
	slot4 = slot8_0.getCSharpValue(slot0, slot2[slot1])

	if slot4 then
		if slot1 == #slot2 then
			return #slot2, slot4
		else
			slot5, slot6 = slot39_0(slot4, slot1 + 1, slot2)

			if not slot6 then
				slot7 = {}

				for slot11 = slot5, #slot2 do
					table.insert(slot7, slot2[slot11])
				end

				slot8, slot9 = debugger_searchVarByKeys(slot0, searckKeys, 1)

				return slot8, slot9
			else
				return slot5, slot6
			end
		end
	else
		return slot1, slot4
	end
end

slot40_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot8, slot9
	slot3, slot4 = slot38_0(slot0, slot2, 1)

	if not slot8_0 then
		return slot3, slot4
	end

	if slot4 then
		if slot3 == #slot1 then
			return slot3, slot4
		else
			slot5 = ""
			slot6 = #slot1
			slot8, slot9 = slot39_0(slot4, slot3 + 1, slot1)

			return slot8, slot9
		end
	else
		slot5 = {}

		for slot9 = 1, #slot2 - 1 do
			table.insert(slot5, slot1[slot9])
		end

		if #slot5 == 0 then
			return #slot1, nil
		end

		return slot40_0(slot0, slot1, slot5)
	end
end

slot41_0 = function(slot0_1, slot1, slot2, slot3, slot4, slot5, slot6)
	local slot7
	for slot10_1, slot11_1 in ipairs(slot6) do
		if slot1 == slot11_1 then
			return slot2
		end
	end

	table.insert(slot6, slot1)

	for slot10_1, slot11_1 in pairs(slot1) do
		local slot12_1
		slot12_1 = nil

		if type(slot10_1) == "string" then
			xpcall(function ()
				slot12_1 = slot0_1[slot10_1]
			end, function (slot0)
				slot12_1 = nil
			end)

			if slot12_1 == nil then
				xpcall(function ()
					if string.find(slot10_1, "__") then
						slot12_1 = slot11_1
					end
				end, function (slot0)
					slot12_1 = nil
				end)
			end
		end

		if slot12_1 then
			table.insert(slot2, slot26_0(slot10_1, slot12_1))

			if #slot2 > 10 then
				slot34_0(slot3, slot17_0.event.C2S_ReqVar, {
					isComplete = 0,
					variablesReference = slot4,
					debugSpeedIndex = slot5,
					vars = slot2
				})

				slot2 = {}
			end
		end
	end

	slot7 = getmetatable(slot1)

	if slot7 then
		return slot41_0(slot0_1, slot7, slot2, slot3, slot4, slot5, slot6)
	else
		return slot2
	end
end

slot42_0 = function(slot0, slot1, slot2, slot3, slot4, slot5)
	if slot5 == "userdata" then
		if tolua and tolua.getpeer then
			slot0 = tolua.getpeer(slot0)
		else
			return slot1
		end
	end

	if slot0 == nil then
		return slot1
	end

	for slot9, slot10 in pairs(slot0) do
		table.insert(slot1, slot26_0(slot9, slot10))

		if #slot1 > 10 then
			slot34_0(slot2, slot17_0.event.C2S_ReqVar, {
				isComplete = 0,
				variablesReference = slot3,
				debugSpeedIndex = slot4,
				vars = slot1
			})

			slot1 = {}
		end
	end

	return slot1
end

slot43_0 = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot13
	slot4 = {}
	slot5 = {}
	slot6 = type(slot0)
	slot7 = {}
	slot8 = nil

	if slot6 == "userdata" then
		if tolua and tolua.getpeer then
			slot8 = getmetatable(slot0)
			slot4 = slot42_0(slot0, slot4, slot1, slot2, slot3, slot6)
		end

		if slot8_0 then
			slot13 = slot3

			for slot13, slot14 in ipairs(slot36_0(slot1, slot0, slot2, slot13)) do
				if slot14.valueType == "System.Byte[]" and slot0[slot14.name] and type(slot0[slot14.name]) == "string" then
					table.insert(slot4, {
						valueType = "string",
						name = slot14.name,
						valueStr = slot6_0.encode(slot0[slot14.name])
					})
				else
					table.insert(slot4, slot14)
				end

				if #slot4 > 10 then
					slot34_0(slot1, slot17_0.event.C2S_ReqVar, {
						isComplete = 0,
						variablesReference = slot2,
						debugSpeedIndex = slot3,
						vars = slot4
					})

					slot4 = {}
				end
			end

			slot8 = getmetatable(slot0)
		end
	else
		slot8 = getmetatable(slot0)
		slot4 = slot42_0(slot0, slot4, slot1, slot2, slot3, slot6)
	end

	if slot8 then
		slot4 = slot41_0(slot0, slot8, slot4, slot1, slot2, slot3, {})
	end

	slot34_0(slot1, slot17_0.event.C2S_ReqVar, {
		isComplete = 1,
		variablesReference = slot2,
		debugSpeedIndex = slot3,
		vars = slot4
	})
end

slot44_0 = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot0_1.variablesReference
	slot3_1 = slot0_1.debugSpeedIndex
	slot4 = {}

	xpcall(function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot6
		slot0 = slot0_1.frameId
		slot1 = slot0_1.type
		slot2 = slot0_1.keys
		slot3 = nil

		if slot1 == 1 then
			slot3 = slot17_0.currentDebuggerData.vars[slot0 + 1].locals
		elseif slot1 == 2 then
			slot3 = slot17_0.currentDebuggerData.vars[slot0 + 1].ups
		elseif slot1 == 3 then
			slot3 = _G
		end

		if #slot2 == 0 then
			slot43_0(slot3, slot1_1, slot2_1, slot3_1)

			return
		end

		slot4, slot5 = slot40_0(slot3, slot2, slot2)

		if slot5 then
			slot6 = type(slot5)

			if slot6 == "table" or slot6 == "userdata" then
				slot43_0(slot5, slot1_1, slot2_1, slot3_1)
			else
				if slot6 == "function" then
					slot5 = tostring(slot5)
				end

				slot34_0(slot1_1, slot17_0.event.C2S_ReqVar, {
					isComplete = 1,
					variablesReference = slot2_1,
					debugSpeedIndex = slot3_1,
					vars = slot6_0.encode(slot5),
					varType = slot6
				})
			end
		else
			slot34_0(slot1_1, slot17_0.event.C2S_ReqVar, {
				isComplete = 1,
				varType = "nil",
				variablesReference = slot2_1,
				debugSpeedIndex = slot3_1,
				vars = {}
			})
		end
	end, function (slot0)
		slot34_0(slot1_1, slot17_0.event.C2S_ReqVar, {
			isComplete = 1,
			variablesReference = slot2_1,
			debugSpeedIndex = slot3_1,
			vars = {
				{
					isValue = false,
					name = "error",
					valueType = "string",
					valueStr = slot6_0.encode("无法获取属性值:" .. slot0 .. "->" .. debug.traceback("", 2))
				}
			}
		})
	end)
end

slot45_0 = function()
	slot17_0.Run = false
	slot17_0.StepIn = false
	slot17_0.StepNext = false
	slot17_0.StepOut = false
	slot17_0.StepNextLevel = 0
end

slot1_0 = coroutine.create(function (slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot9
	slot0 = slot14_0
	slot1 = nil
	slot2 = {}
	slot3 = nil

	while true do
		slot4, slot5 = slot0:receive()

		if slot5 == "closed" then
			debug.sethook()
			coroutine.yield()
		end

		if slot4 then
			local slot8_1
			slot6 = slot16_0.decode(slot4)
			slot7 = slot6.event
			slot8_1 = slot6.data

			if slot7 == slot17_0.event.S2C_DebugClose then
				debug.sethook()
				coroutine.yield()
			elseif slot7 == slot17_0.event.S2C_SetBreakPoints then
				xpcall(function ()
					slot28_0(slot8_1)
				end, function (slot0)
					print(slot0)
				end)
			elseif slot7 == slot17_0.event.S2C_RUN then
				slot17_0.runTimeType = slot8_1.runTimeType
				slot17_0.isProntToConsole = slot8_1.isProntToConsole
				slot17_0.isFoxGloryProject = slot8_1.isFoxGloryProject

				slot45_0()

				slot17_0.Run = true
				slot9 = coroutine.yield()
				slot17_0.currentDebuggerData = slot9

				slot34_0(slot0, slot9.event, {
					stack = slot9.stack
				})
			elseif slot7 == slot17_0.event.S2C_ReqVar then
				slot44_0(slot8_1, slot0)
			elseif slot7 == slot17_0.event.S2C_NextRequest then
				slot45_0()

				slot17_0.StepNext = true
				slot17_0.StepNextLevel = 0
				slot9 = coroutine.yield()
				slot17_0.currentDebuggerData = slot9

				slot34_0(slot0, slot9.event, {
					stack = slot9.stack
				})
			elseif slot7 == slot17_0.event.S2C_StepInRequest then
				slot45_0()

				slot17_0.StepIn = true
				slot9 = coroutine.yield()
				slot17_0.currentDebuggerData = slot9

				slot34_0(slot0, slot9.event, {
					stack = slot9.stack,
					eventType = slot9.eventType
				})
			elseif slot7 == slot17_0.event.S2C_StepOutRequest then
				slot45_0()

				slot17_0.StepOut = true
				slot9 = coroutine.yield()
				slot17_0.currentDebuggerData = slot9

				slot34_0(slot0, slot9.event, {
					stack = slot9.stack,
					eventType = slot9.eventType
				})
			elseif slot7 == slot17_0.event.S2C_LoadLuaScript then
				slot3_0(slot8_1, true)
			end
		end
	end
end)

slot18_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot16, slot17, slot18, slot19, slot20
	if not slot17_0.isHook then
		return
	end

	if slot17_0.Run then
		if slot0 == "line" then
			slot2 = false

			for slot6, slot7_1 in pairs(slot17_0.breakInfos) do
				for slot11, slot12 in pairs(slot7_1) do
					if slot12.lines and slot12.lines[slot1] then
						slot2 = true

						break
					end
				end

				if slot2 then
					break
				end
			end

			if not slot2 then
				return
			end
		else
			slot17_0.currentFileName = nil
			slot17_0.currentTempFunc = nil

			return
		end
	end

	if slot17_0.StepOut then
		if slot0 == "line" or slot0 == "call" then
			return
		end

		slot2 = slot10_0(2, "f").func

		if slot17_0.currentDebuggerData.funcsLength == 1 then
			slot45_0()

			slot17_0.Run = true
		elseif slot17_0.currentDebuggerData.funcs[2] == slot2 then
			slot19_0(slot1_0, slot0_0(3, slot17_0.event.C2S_StepInResponse))
		end

		return
	end

	slot2 = nil

	if slot0 == "call" then
		if not slot17_0.Run then
			slot17_0.StepNextLevel = slot17_0.StepNextLevel + 1
		end

		slot4 = slot10_0(2, "S").source

		if slot4:find(slot17_0.DebugLuaFie) or slot4 == "=[C]" then
			return
		end

		slot17_0.currentFileName = slot35_0(slot4)
	elseif slot0 == "return" or slot0 == "tail return" then
		if not slot17_0.Run then
			slot17_0.StepNextLevel = slot17_0.StepNextLevel - 1
		end

		slot17_0.currentFileName = nil
	elseif slot0 == "line" then
		local slot7_1
		slot3 = false
		slot4 = nil

		if not slot17_0.currentFileName then
			slot4 = slot10_0(2, "S")
			slot5 = slot4.source

			if slot5 == "=[C]" or slot5:find(slot17_0.DebugLuaFie) then
				return
			end

			slot17_0.currentFileName = slot35_0(slot5)
		end

		slot5 = slot17_0.breakInfos[slot17_0.currentFileName]
		slot6 = nil

		if slot5 then
			slot7_1 = false

			for slot11, slot12 in pairs(slot5) do
				slot13 = slot12.lines

				if slot13 and slot13[slot1] then
					slot7_1 = true

					break
				end
			end

			if slot7_1 then
				slot8 = slot4 or slot10_0(2)
				slot9 = slot30_0(slot17_0.currentLineFile)
				slot10 = {}
				slot11 = nil

				for slot15, slot16 in pairs(slot5) do
					slot17 = slot16.lines
					slot18 = slot16.pathNames
					slot11 = slot16.hitCounts

					if slot17 and slot17[slot1] then
						slot6 = slot17[slot1]
						slot10[slot15] = 0
						slot19 = #slot9
						slot20 = #slot18

						while true do
							if slot18[slot20] ~= slot9[slot19] then
								break
							else
								slot10[slot15] = slot10[slot15] + 1
							end

							slot19 = slot19 - 1

							if slot20 - 1 <= 0 or slot19 <= 0 then
								break
							end
						end
					else
						slot6 = nil
					end
				end

				if slot6 then
					slot12 = ""
					slot13 = 0

					for slot17, slot18 in pairs(slot10) do
						if slot13 < slot18 then
							slot13 = slot18
							slot12 = slot17
						end
					end

					slot14 = #slot9

					if (slot14 == 1 or slot14 > 1 and slot13 > 1) and slot12 ~= "" then
						slot16 = slot11[slot6.line] + 1
						slot11[slot6.line] = slot16

						if slot6.hitCondition <= slot16 then
							slot3 = true
						end
					end
				end
			end
		end

		if slot17_0.StepIn then
			slot7_1 = slot0_0(3, slot17_0.event.C2S_NextResponse)

			if slot7_1 then
				slot17_0.currentTempFunc = slot7_1.funcs[1]

				slot19_0(slot1_0, slot7_1)

				return
			end
		end

		if slot17_0.StepNext and slot17_0.StepNextLevel <= 0 then
			slot7_1 = slot0_0(3, slot17_0.event.C2S_NextResponse)

			if slot7_1 then
				slot17_0.currentTempFunc = slot7_1.funcs[1]

				slot19_0(slot1_0, slot7_1)

				return
			end
		end

		if slot3 then
			slot7_1 = slot0_0(3, slot17_0.event.C2S_HITBreakPoint)

			if slot6 and slot6.condition then
				debugger_conditionStr(slot6.condition, slot7_1.vars, function ()
					slot19_0(slot1_0, slot7_1)
				end)
			else
				slot19_0(slot1_0, slot7_1)
			end
		end
	end
end

slot47_0 = function()
	slot19_0(slot1_0, slot0_0(4, slot17_0.event.C2S_HITBreakPoint))
end

slot48_0 = function()
	local slot0, slot1, slot3, slot4, slot5
	slot0, slot1, slot17_0.DebugLuaFie = slot22_0(slot10_0(1).source)
	slot3 = slot11_0()

	print(slot32_0)
	print(slot33_0)

	slot4 = slot3.connect(slot32_0, slot33_0)
	slot14_0 = slot4

	if slot4 then
		slot15_0 = slot11_0().connect(slot32_0, slot33_0)

		if slot15_0 then
			slot5 = slot15_0

			slot5:settimeout(0)
			slot34_0(slot15_0, slot17_0.event.C2S_SetSocketName, {
				name = "breakPointSocket"
			})
			slot34_0(slot4, slot17_0.event.C2S_SetSocketName, {
				name = "mainSocket",
				version = slot17_0.version
			})
			xpcall(function ()
				debug.sethook(slot18_0, "lrc")
			end, function (slot0)
				print("error:", slot0)
			end)

			if jit and slot17_0.debugLuaType ~= "jit" then
				print("error======================================================")
				print("当前luajit版本为: " .. jit.version .. " 请使用LuaDebugjit 进行调试!")
			end

			slot19_0(slot1_0, slot4)
		end
	end
end

StartDebug = function(slot0, slot1)
	if not slot0 then
		print("error host nil")
	end

	if not slot1 then
		print("error prot nil")
	end

	if type(slot0) ~= "string" then
		print("error host not string")
	end

	if type(slot1) ~= "number" then
		print("error host not number")
	end

	slot32_0 = slot0
	slot33_0 = slot1

	xpcall(slot48_0, function (slot0)
		print(slot0)
	end)

	return slot29_0, slot47_0
end

slot49_0 = string
slot6_0.__code = {
	"A",
	"B",
	"C",
	"D",
	"E",
	"F",
	"G",
	"H",
	"I",
	"J",
	"K",
	"L",
	"M",
	"N",
	"O",
	"P",
	"Q",
	"R",
	"S",
	"T",
	"U",
	"V",
	"W",
	"X",
	"Y",
	"Z",
	"a",
	"b",
	"c",
	"d",
	"e",
	"f",
	"g",
	"h",
	"i",
	"j",
	"k",
	"l",
	"m",
	"n",
	"o",
	"p",
	"q",
	"r",
	"s",
	"t",
	"u",
	"v",
	"w",
	"x",
	"y",
	"z",
	"0",
	"1",
	"2",
	"3",
	"4",
	"5",
	"6",
	"7",
	"8",
	"9",
	"+",
	"/"
}
slot6_0.__decode = {}

for slot53, slot54 in pairs(slot6_0.__code) do
	slot6_0.__decode[slot49_0.byte(slot54, 1)] = slot53 - 1
end

slot6_0.encode = function(slot0)
	local slot1, slot2, slot3, slot4, slot12
	slot1 = slot49_0.len(slot0)
	slot2 = slot1 % 3
	slot1 = slot1 - slot2
	slot3 = {}
	slot4 = 1

	for slot8 = 1, slot1, 3 do
		slot12 = slot49_0.byte(slot0, slot8) * 65536 + slot49_0.byte(slot0, slot8 + 1) * 256 + slot49_0.byte(slot0, slot8 + 2)

		for slot16 = 1, 4 do
			slot3[slot4] = slot6_0.__code[math.floor(slot12 / 2^((4 - slot16) * 6)) % 64 + 1]
			slot4 = slot4 + 1
		end
	end

	if slot2 == 1 then
		slot6_0.__left1(slot3, slot4, slot0, slot1)
	elseif slot2 == 2 then
		slot6_0.__left2(slot3, slot4, slot0, slot1)
	end

	return table.concat(slot3)
end

slot6_0.__left2 = function(slot0, slot1, slot2, slot3)
	local slot6
	slot6 = slot49_0.byte(slot2, slot3 + 1) * 1024 + slot49_0.byte(slot2, slot3 + 2) * 4
	slot0[slot1] = slot6_0.__code[math.floor(slot6 / 4096) % 64 + 1]
	slot0[slot1 + 1] = slot6_0.__code[math.floor(slot6 / 64) % 64 + 1]
	slot0[slot1 + 2] = slot6_0.__code[slot6 % 64 + 1]
	slot0[slot1 + 3] = "="
end

slot6_0.__left1 = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot49_0.byte(slot2, slot3 + 1) * 16
	slot0[slot1] = slot6_0.__code[math.floor(slot4 / 64) % 64 + 1]
	slot0[slot1 + 1] = slot6_0.__code[slot4 % 64 + 1]
	slot0[slot1 + 2] = "="
	slot0[slot1 + 3] = "="
end

slot6_0.decode = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot14, slot15, slot16
	slot1 = slot49_0.len(slot0)
	slot2 = 0

	if slot49_0.sub(slot0, slot1 - 1) == "==" then
		slot2 = 2
		slot1 = slot1 - 4
	elseif slot49_0.sub(slot0, slot1) == "=" then
		slot2 = 1
		slot1 = slot1 - 4
	end

	slot3 = {}
	slot4 = 1
	slot5 = slot6_0.__decode

	for slot9 = 1, slot1, 4 do
		slot14 = slot5[slot49_0.byte(slot0, slot9)] * 262144 + slot5[slot49_0.byte(slot0, slot9 + 1)] * 4096 + slot5[slot49_0.byte(slot0, slot9 + 2)] * 64 + slot5[slot49_0.byte(slot0, slot9 + 3)]
		slot15 = slot49_0.char(slot14 % 256)
		slot14 = math.floor(slot14 / 256)
		slot16 = slot49_0.char(slot14 % 256)
		slot3[slot4] = slot49_0.char(math.floor(slot14 / 256) % 256)
		slot3[slot4 + 1] = slot16
		slot3[slot4 + 2] = slot15
		slot4 = slot4 + 3
	end

	if slot2 == 1 then
		slot6_0.__decodeLeft1(slot3, slot4, slot0, slot1)
	elseif slot2 == 2 then
		slot6_0.__decodeLeft2(slot3, slot4, slot0, slot1)
	end

	return table.concat(slot3)
end

slot6_0.__decodeLeft1 = function(slot0, slot1, slot2, slot3)
	local slot4, slot8
	slot4 = slot6_0.__decode
	slot8 = slot4[slot49_0.byte(slot2, slot3 + 1)] * 4096 + slot4[slot49_0.byte(slot2, slot3 + 2)] * 64 + slot4[slot49_0.byte(slot2, slot3 + 3)]
	slot0[slot1] = slot49_0.char(math.floor(slot8 / 1024) % 256)
	slot0[slot1 + 1] = slot49_0.char(math.floor(slot8 / 4) % 256)
end

slot6_0.__decodeLeft2 = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot6_0.__decode
	slot0[slot1] = slot49_0.char(math.floor((slot4[slot49_0.byte(slot2, slot3 + 1)] * 64 + slot4[slot49_0.byte(slot2, slot3 + 2)]) / 16))
end

return StartDebug
