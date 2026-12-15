local slot0_0, slot1_0, slot2_0
slot0_0 = {}

slot0_0.FailNotify = function(...)
	if slot0_0.NotifyFunc then
		slot0_0.NotifyFunc(...)
	end
end

slot0_0.DebugNofity = function(...)
	if slot0_0.DebugNofityFunc then
		slot0_0.DebugNofityFunc(...)
	end
end

slot1_0 = function()
	return FileTool.GetCurrentDirectiory() .. "\\"
end

slot2_0 = function(slot0)
	local slot1, slot2
	slot0 = slot0:gsub("/", "\\")

	if slot0:find(":") == nil then
		slot0 = slot1_0() .. slot0
	end

	slot1 = #slot0

	if slot0:sub(slot1, slot1) == "\\" then
		slot0 = slot0:sub(1, slot1 - 1)
	end

	slot2 = {}

	for slot6 in slot0:gmatch("[^\\]+") do
		if slot6 == ".." and #slot2 ~= 0 then
			table.remove(slot2)
		elseif slot6 ~= "." then
			table.insert(slot2, slot6)
		end
	end

	return table.concat(slot2, "\\")
end

slot0_0.InitFileMap = function(slot0)
	local slot5, slot6, slot11, slot12, slot13
	for slot4, slot5 in pairs(slot0) do
		slot5 = slot2_0(slot5)

		slot0_0.NotifyFunc("root path: " .. slot5)

		slot6 = FileTool.GetAllFiles(slot5)

		print("count " .. slot6.Count)

		for slot10 = 0, slot6.Count - 1 do
			slot11 = slot6:get_Item(slot10)
			slot12 = string.match(slot11, ".*\\(.[_a-zA-Z][_a-zA-Z0-9]*)%.lua")

			if slot12 ~= nil then
				if slot0_0.FileMap[slot12] == nil then
					slot0_0.FileMap[slot12] = {}
				end

				slot13 = string.gsub(string.sub(slot11, #slot5 + 2, #slot11 - 4), "\\", ".")
				slot0_0.LuaPathToSysPath[slot13] = SysPath

				table.insert(slot0_0.FileMap[slot12], {
					SysPath = slot11,
					LuaPath = slot13
				})
			end
		end

		slot0_0.NotifyFunc("load module count: " .. table.getn(slot0_0.FileMap))
	end
end

slot0_0.InitFakeTable = function()
	local slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1
	slot0_1 = {}
	slot0_0.Meta = slot0_1

	slot1_1 = function()
		return setmetatable({}, slot0_1)
	end

	slot2_1 = function()
	end

	slot3_1 = function()
		return slot2_1
	end

	slot4_1 = function(slot0, slot1)
		slot0_0.MetaMap[slot0] = slot1

		return slot0
	end

	slot5_1 = function(slot0)
		if not slot0_0.RequireMap[slot0] then
			slot0_0.RequireMap[slot0] = slot1_1()
		end

		return slot0_0.RequireMap[slot0]
	end

	slot0_1.__index = function(slot0, slot1)
		local slot2
		if slot1 == "setmetatable" then
			return slot4_1
		elseif slot1 == "pairs" or slot1 == "ipairs" then
			return slot3_1
		elseif slot1 == "next" then
			return slot2_1
		elseif slot1 == "require" then
			return slot5_1
		else
			slot2 = slot1_1()

			rawset(slot0, slot1, slot2)

			return slot2
		end
	end

	slot0_1.__newindex = function(slot0, slot1, slot2)
		rawset(slot0, slot1, slot2)
	end

	slot0_1.__call = function()
		return slot1_1(), slot1_1(), slot1_1()
	end

	slot0_1.__add = function()
		return slot0_1.__call()
	end

	slot0_1.__sub = function()
		return slot0_1.__call()
	end

	slot0_1.__mul = function()
		return slot0_1.__call()
	end

	slot0_1.__div = function()
		return slot0_1.__call()
	end

	slot0_1.__mod = function()
		return slot0_1.__call()
	end

	slot0_1.__pow = function()
		return slot0_1.__call()
	end

	slot0_1.__unm = function()
		return slot0_1.__call()
	end

	slot0_1.__concat = function()
		return slot0_1.__call()
	end

	slot0_1.__eq = function()
		return slot0_1.__call()
	end

	slot0_1.__lt = function()
		return slot0_1.__call()
	end

	slot0_1.__le = function()
		return slot0_1.__call()
	end

	slot0_1.__len = function()
		return slot0_1.__call()
	end

	return slot1_1
end

slot0_0.InitProtection = function()
	slot0_0.Protection = {
		[setmetatable] = true,
		[pairs] = true,
		[ipairs] = true,
		[next] = true,
		[require] = true,
		[slot0_0] = true,
		[slot0_0.Meta] = true,
		[math] = true,
		[string] = true,
		[table] = true
	}
end

slot0_0.AddFileFromHUList = function()
	local slot0
	package.loaded[slot0_0.UpdateListFile] = nil
	slot0 = require(slot0_0.UpdateListFile)
	slot0_0.ALL = false
	slot0_0.HUMap = {}

	for slot4, slot5 in pairs(slot0) do
		if slot5 == "_ALL_" then
			slot0_0.ALL = true

			for slot9, slot10 in pairs(slot0_0.FileMap) do
				for slot14, slot15 in pairs(slot10) do
					slot0_0.HUMap[slot15.LuaPath] = slot15.SysPath
				end
			end

			return
		end

		if slot0_0.FileMap[slot5] then
			for slot9, slot10 in pairs(slot0_0.FileMap[slot5]) do
				slot0_0.HUMap[slot10.LuaPath] = slot10.SysPath
			end
		else
			slot0_0.FailNotify("HotUpdate can't not find " .. slot5)
		end
	end
end

slot0_0.ErrorHandle = function(slot0)
	slot0_0.FailNotify("HotUpdate Error\n" .. tostring(slot0))

	slot0_0.ErrorHappen = true
end

slot0_0.BuildNewCode = function(slot0, slot1)
	local slot2, slot4_1
	io.input(slot0)

	slot2 = io.read("*all")

	if slot0_0.ALL and slot0_0.OldCode[slot0] == nil then
		slot0_0.OldCode[slot0] = slot2

		io.input():close()

		return
	end

	if slot0_0.OldCode[slot0] == slot2 then
		io.input():close()

		return false
	end

	io.input():close()
	io.input(slot0)
	io.input():close()

	slot4_1 = loadstring("--[[" .. slot1 .. "]] " .. slot2)

	if not slot4_1 then
		slot0_0.FailNotify(slot0 .. " has syntax error.")
		collectgarbage("collect")

		return false
	else
		local slot5_1
		slot0_0.FakeENV = slot0_0.FakeT()
		slot0_0.MetaMap = {}
		slot0_0.RequireMap = {}

		setfenv(slot4_1, slot0_0.FakeENV)

		slot5_1 = nil
		slot0_0.ErrorHappen = false

		xpcall(function ()
			slot5_1 = slot4_1()
		end, slot0_0.ErrorHandle)

		if not slot0_0.ErrorHappen then
			slot0_0.OldCode[slot0] = slot2

			return true, slot5_1
		else
			collectgarbage("collect")

			return false
		end
	end
end

slot0_0.Travel_G = function()
	local slot2, slot0_1, slot1_1
	slot0_1 = {}
	slot1_1 = slot0_0
	slot0_1[slot1_1] = true

	slot1_1 = function(slot0)
		local slot1, slot5, slot6, slot7
		if type(slot0) ~= "function" and type(slot0) ~= "table" or slot0_1[slot0] or slot0_0.Protection[slot0] then
			return
		end

		slot0_1[slot0] = true

		if type(slot0) == "function" then
			for slot4 = 1, math.huge do
				slot5, slot6 = debug.getupvalue(slot0, slot4)

				if not slot5 then
					break
				end

				if type(slot6) == "function" then
					for slot10, slot11 in ipairs(slot0_0.ChangedFuncList) do
						if slot6 == slot11[1] then
							debug.setupvalue(slot0, slot4, slot11[2])
						end
					end
				end

				slot1_1(slot6)
			end
		elseif type(slot0) == "table" then
			slot1_1(debug.getmetatable(slot0))

			slot1 = {}

			for slot5, slot6 in pairs(slot0) do
				slot1_1(slot5)
				slot1_1(slot6)

				if type(slot6) == "function" then
					for slot10, slot11 in ipairs(slot0_0.ChangedFuncList) do
						if slot6 == slot11[1] then
							slot0[slot5] = slot11[2]
						end
					end
				end

				if type(slot5) == "function" then
					for slot10, slot11 in ipairs(slot0_0.ChangedFuncList) do
						if slot5 == slot11[1] then
							slot1[#slot1 + 1] = slot10
						end
					end
				end
			end

			for slot5, slot6 in ipairs(slot1) do
				slot7 = slot0_0.ChangedFuncList[slot6]
				slot0[slot7[2]] = slot0[slot7[1]]
				slot0[slot7[1]] = nil
			end
		end
	end

	slot1_1(_G)

	slot2 = debug.getregistry()

	for slot6, slot7 in ipairs(slot0_0.ChangedFuncList) do
		for slot11, slot12 in pairs(slot2) do
			if slot12 == slot7[1] then
				slot2[slot11] = slot7[2]
			end
		end
	end

	for slot6, slot7 in ipairs(slot0_0.ChangedFuncList) do
		if slot7[3] == "HUDebug" then
			slot7[4]:HUDebug()
		end
	end
end

slot0_0.ReplaceOld = function(slot0, slot1, slot2, slot3, slot4)
	if type(slot0) == type(slot1) then
		if type(slot1) == "table" then
			slot0_0.UpdateAllFunction(slot0, slot1, slot2, slot3, "")
		elseif type(slot1) == "function" then
			slot0_0.UpdateOneFunction(slot0, slot1, slot2, nil, slot3, "")
		end
	end
end

slot0_0.HotUpdateCode = function(slot0, slot1)
	local slot2, slot3, slot4, slot8, slot9
	slot2 = package.loaded[slot0]

	if slot2 ~= nil then
		slot0_0.VisitedSig = {}
		slot0_0.ChangedFuncList = {}
		slot3, slot4 = slot0_0.BuildNewCode(slot1, slot0)

		if slot3 then
			slot0_0.NotifyFunc("update module " .. slot0)

			slot8 = slot0
			slot9 = "Main"

			slot0_0.ReplaceOld(slot2, slot4, slot8, slot9, "")

			for slot8, slot9 in pairs(slot0_0.RequireMap) do
				slot0_0.ReplaceOld(package.loaded[slot8], slot9, slot8, "Main_require", "")
			end

			setmetatable(slot0_0.FakeENV, nil)
			slot0_0.UpdateAllFunction(slot0_0.ENV, slot0_0.FakeENV, " ENV ", "Main", "")

			if #slot0_0.ChangedFuncList > 0 then
				slot0_0.Travel_G()
			end

			collectgarbage("collect")
		end
	elseif slot0_0.OldCode[slot1] == nil then
		io.input(slot1)

		slot0_0.OldCode[slot1] = io.read("*all")

		io.input():close()
	end
end

slot0_0.ResetENV = function(slot0, slot1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	slot4_1 = {}

	slot5_1 = function(slot0_2, slot1)
		local slot5, slot6
		if not slot0_2 or slot4_1[slot0_2] then
			return
		end

		slot4_1[slot0_2] = true

		if type(slot0_2) == "function" then
			slot0_0.DebugNofity(slot3_1 .. "HU.ResetENV", slot1, "  from:" .. slot2_1)
			xpcall(function ()
				setfenv(slot0_2, slot0_0.ENV)
			end, slot0_0.FailNotify)
		elseif type(slot0_2) == "table" then
			slot6 = slot2_1
			slot5 = "  from:" .. slot6

			slot0_0.DebugNofity(slot3_1 .. "HU.ResetENV", slot1, slot5)

			for slot5, slot6 in pairs(slot0_2) do
				slot5_1(slot5, tostring(slot5) .. "__key", " HU.ResetENV ", slot3_1 .. "    ")
				slot5_1(slot6, tostring(slot5), " HU.ResetENV ", slot3_1 .. "    ")
			end
		end
	end

	slot5_1(slot0, slot1)
end

slot0_0.UpdateUpvalue = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot11, slot12, slot13
	slot0_0.DebugNofity(slot4 .. "HU.UpdateUpvalue", slot2, "  from:" .. slot3)

	slot5 = {}
	slot6 = {}

	for slot10 = 1, math.huge do
		slot11, slot12 = debug.getupvalue(slot0, slot10)

		if not slot11 then
			break
		end

		slot5[slot11] = slot12
		slot6[slot11] = true
	end

	for slot10 = 1, math.huge do
		slot11, slot12 = debug.getupvalue(slot1, slot10)

		if not slot11 then
			break
		end

		if slot6[slot11] then
			slot13 = slot5[slot11]

			if type(slot13) ~= type(slot12) then
				debug.setupvalue(slot1, slot10, slot13)
			elseif type(slot13) == "function" then
				slot0_0.UpdateOneFunction(slot13, slot12, slot11, nil, "HU.UpdateUpvalue", slot4 .. "    ")
			elseif type(slot13) == "table" then
				slot0_0.UpdateAllFunction(slot13, slot12, slot11, "HU.UpdateUpvalue", slot4 .. "    ")
				debug.setupvalue(slot1, slot10, slot13)
			else
				debug.setupvalue(slot1, slot10, slot13)
			end
		else
			slot0_0.ResetENV(slot12, slot11, "HU.UpdateUpvalue", slot4 .. "    ")
		end
	end
end

slot0_0.UpdateOneFunction = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6
	if slot0_0.Protection[slot0] or slot0_0.Protection[slot1] then
		return
	end

	if slot0 == slot1 then
		return
	end

	slot6 = tostring(slot0) .. tostring(slot1)

	if slot0_0.VisitedSig[slot6] then
		return
	end

	slot0_0.VisitedSig[slot6] = true

	slot0_0.DebugNofity(slot5 .. "HU.UpdateOneFunction " .. slot2 .. "  from:" .. slot4)

	if pcall(debug.setfenv, slot1, getfenv(slot0)) then
		slot0_0.UpdateUpvalue(slot0, slot1, slot2, "HU.UpdateOneFunction", slot5 .. "    ")

		slot0_0.ChangedFuncList[#slot0_0.ChangedFuncList + 1] = {
			slot0,
			slot1,
			slot2,
			slot3
		}
	end
end

slot0_0.UpdateAllFunction = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot9, slot10, slot11
	if slot0_0.Protection[slot0] or slot0_0.Protection[slot1] then
		return
	end

	if slot0 == slot1 then
		return
	end

	slot5 = tostring(slot0) .. tostring(slot1)

	if slot0_0.VisitedSig[slot5] then
		return
	end

	slot0_0.VisitedSig[slot5] = true
	slot9 = slot2
	slot10 = "  from:"

	slot0_0.DebugNofity(slot4 .. "HU.UpdateAllFunction " .. slot9 .. slot10 .. slot3)

	for slot9, slot10 in pairs(slot1) do
		slot11 = slot0[slot9]

		if type(slot10) == type(slot11) then
			if type(slot10) == "function" then
				slot0_0.UpdateOneFunction(slot11, slot10, slot9, slot0, "HU.UpdateAllFunction", slot4 .. "    ")
			elseif type(slot10) == "table" then
				slot0_0.UpdateAllFunction(slot11, slot10, slot9, "HU.UpdateAllFunction", slot4 .. "    ")
			end
		elseif slot11 == nil and type(slot10) == "function" and pcall(setfenv, slot10, slot0_0.ENV) then
			slot0[slot9] = slot10
		end
	end

	slot6 = debug.getmetatable(slot0)
	slot7 = slot0_0.MetaMap[slot1]

	if type(slot6) == "table" and type(slot7) == "table" then
		slot0_0.UpdateAllFunction(slot6, slot7, slot2 .. "'s Meta", "HU.UpdateAllFunction", slot4 .. "    ")
	end
end

slot0_0.Init = function(slot0, slot1, slot2, slot3)
	slot0_0.UpdateListFile = slot0
	slot0_0.HUMap = {}
	slot0_0.FileMap = {}
	slot0_0.NotifyFunc = slot2
	slot0_0.OldCode = {}
	slot0_0.ChangedFuncList = {}
	slot0_0.VisitedSig = {}
	slot0_0.FakeENV = nil
	slot0_0.ENV = slot3 or _G
	slot0_0.LuaPathToSysPath = {}

	slot0_0.InitFileMap(slot1)

	slot0_0.FakeT = slot0_0.InitFakeTable()

	slot0_0.InitProtection()

	slot0_0.ALL = false
end

slot0_0.Update = function()
	slot0_0.AddFileFromHUList()

	for slot3, slot4 in pairs(slot0_0.HUMap) do
		slot0_0.HotUpdateCode(slot3, slot4)
	end
end

return slot0_0
