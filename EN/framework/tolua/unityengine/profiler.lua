local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0_0 = LuaProfiler
slot1_0 = jit
slot1_0 = slot1_0 and require("jit.vmdef")
slot2_0 = {
	event = {
		[142.0] = "event.__call",
		[20.0] = "_xpcall.__call"
	},
	slot = {
		[11.0] = "slot.__call"
	},
	MainScene = {
		[250.0] = "MainScene.Update"
	}
}
slot3_0 = {
	["_xpcall.__call"] = 1,
	ipairs_aux = 1,
	unknow = 1
}
slot4_0 = {
	mark = 1,
	cache = 1
}
slot5_0 = {}

slot4_0.scan = function(slot0, slot1, slot2)
	local slot8
	if slot0.mark[slot1] then
		return
	end

	slot0.mark[slot1] = true

	for slot6, slot7 in pairs(slot1) do
		if type(slot6) == "string" then
			if type(slot7) == "function" then
				slot8 = slot6

				if slot2 then
					slot8 = slot2 .. "." .. slot8
				end

				if not slot3_0[slot8] and slot6 ~= "__index" and slot6 ~= "__newindex" then
					slot0.cache[slot7] = {
						id = -1,
						name = slot8
					}
				end
			elseif type(slot7) == "table" and not slot0.mark[slot7] then
				slot0:scan(slot7, slot6)
			end
		elseif slot2 and slot6 == tolua.gettag or slot6 == tolua.settag then
			slot0:scan(slot7, slot2)
		end
	end
end

slot4_0.scanlibs = function(slot0)
	local slot7
	slot1 = package.loaded
	slot0.mark[slot1] = true

	for slot5, slot6 in pairs(slot1) do
		if type(slot5) == "string" and type(slot6) == "table" then
			slot0:scan(slot6, slot5)

			slot7 = getmetatable(slot6)

			if slot7 then
				slot0:scan(slot7, slot5)
			end
		end
	end
end

slot6_0 = function(slot0)
	local slot1
	slot1 = #slot5_0 + 1

	for slot5, slot6 in ipairs(slot5_0) do
		if slot6 == slot0 then
			slot1 = slot5
		end
	end

	return slot1
end

slot7_0 = function(slot0)
	local slot1, slot2, slot4
	slot1 = #slot5_0

	if slot1 > 0 then
		slot2 = debug.getinfo(5, "f")

		if slot2 then
			slot4 = slot6_0(slot2.func)

			if slot1 < slot4 then
				slot2 = debug.getinfo(6, "f")

				if slot2 then
					slot4 = slot6_0(slot2.func) or slot4
				end
			end

			for slot8 = slot4 + 1, slot1 do
				table.remove(slot5_0)
				slot0_0.EndSample()
			end
		end
	end
end

slot8_0 = function(slot0, slot1, slot2)
	slot7_0()
	table.insert(slot5_0, slot1)

	if slot2.id == -1 then
		slot2.name = slot0
		slot2.id = slot0_0.GetID(slot0)
	end

	slot0_0.BeginSample(slot2.id)
end

slot9_0 = function(slot0, slot1, slot2)
	local slot3
	slot7_0()
	table.insert(slot5_0, slot1)

	slot3 = -1

	if slot2.nick == nil then
		slot2.nick = {}
	end

	if not slot2.nick[slot0] then
		slot3 = slot0_0.GetID(slot0)
		slot2.nick[slot0] = slot3
	end

	slot0_0.BeginSample(slot3)
end

profiler_hook = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	if slot0 == "call" then
		slot2 = nil
		slot3 = debug.getinfo(2, "f").func
		slot4 = slot4_0.cache[slot3]

		if slot4 then
			slot2 = slot4.name
		end

		if slot3_0[slot2] then
			return
		end

		if slot2 == "event.__call" then
			slot9_0(debug.getinfo(2, "n").name or slot2, slot3, slot4)
		elseif slot2 then
			slot8_0(slot2, slot3, slot4)
		else
			slot5 = debug.getinfo(2, "Sn")
			slot6 = slot5.name
			slot7 = slot5.linedefined

			if not slot4 then
				slot4 = {
					id = -1,
					name = "unknow"
				}
				slot4_0.cache[slot3] = slot4
			end

			if slot5.short_src == "[C]" then
				if slot6 == "__index" or slot6 == "__newindex" then
					return
				end

				slot9 = tostring(slot3):match("function: builtin#(%d+)")

				if not slot9 then
					if slot6 then
						slot8 = slot6

						slot8_0(slot6, slot3, slot4)
					elseif slot7 ~= -1 then
						slot8_0(slot5.short_src .. slot7, slot3, slot4)
					end
				else
					slot8 = slot1_0.ffnames[tonumber(slot9)]

					if not slot3_0[slot8] then
						slot8_0(slot8, slot3, slot4)
					end
				end
			elseif slot7 ~= -1 or slot6 then
				slot8 = slot5.short_src
				slot6 = slot6 or slot7
				slot9 = nil
				slot9 = slot8:match("([^/\\]+)%.%w+$")
				slot9 = slot9 or slot8:match("([^/\\]+)$")
				slot10 = slot2_0[slot9]
				slot9 = (not slot10 or slot10[slot7]) and slot9 .. "." .. slot6

				slot8_0(slot9 or slot8 .. "." .. slot6, slot3, slot4)
			else
				slot8_0(slot2, slot3, slot4)
			end
		end
	elseif slot0 == "return" then
		slot2 = #slot5_0

		if slot2 == 0 then
			return
		end

		slot3 = debug.getinfo(2, "f")

		if slot3.func == slot5_0[slot2] then
			table.remove(slot5_0)
			slot0_0.EndSample()
		else
			slot4 = slot6_0(slot3.func)

			if slot2 < slot4 then
				return
			end

			for slot8 = slot4, slot2 do
				table.remove(slot5_0)
				slot0_0.EndSample()
			end
		end
	end
end

slot4_0.start = function(slot0)
	slot0.mark = {}
	slot0.cache = {
		__mode = "k"
	}

	slot0:scan(_G, nil)
	slot0:scanlibs()

	slot0.mark = nil

	debug.sethook(profiler_hook, "cr", 0)
end

slot4_0.print = function(slot0)
	for slot4, slot5 in pairs(slot0.cache) do
		print(slot5.name)
	end
end

slot4_0.stop = function(slot0)
	debug.sethook(nil)

	slot0.cache = nil
end

return slot4_0
