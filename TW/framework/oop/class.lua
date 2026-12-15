Clone_Copy = function(slot0, slot1)
	local slot2
	if type(slot0) ~= "table" then
		return slot0
	elseif slot1[slot0] then
		return slot1[slot0]
	end

	slot2 = {}
	slot1[slot0] = slot2
	slot3 = type(slot0) == "table" and slot0.__ctype == 2

	for slot7, slot8 in pairs(slot0) do
		if slot3 and slot7 == "class" then
			slot2[slot7] = slot8
		else
			slot2[Clone_Copy(slot7, slot1)] = Clone_Copy(slot8, slot1)
		end
	end

	return setmetatable(slot2, getmetatable(slot0))
end

Clone = function(slot0)
	return Clone_Copy(slot0, {})
end

class = function(slot0, slot1)
	local slot2, slot3_1
	slot2 = type(slot1)
	slot3_1 = nil

	if slot2 ~= "function" and slot2 ~= "table" then
		slot2 = nil
		slot1 = nil
	end

	if slot2 == "function" or slot1 and slot1.__ctype == 1 then
		slot3_1 = {}

		if slot2 == "table" then
			for slot7, slot8 in pairs(slot1) do
				slot3_1[slot7] = slot8
			end

			slot3_1.__create = slot1.__create
			slot3_1.super = slot1
		else
			slot3_1.__create = slot1
		end

		slot3_1.Ctor = function()
		end

		slot3_1.__cname = slot0
		slot3_1.__ctype = 1

		slot3_1.New = function(...)
			local slot0
			slot0 = slot3_1.__create(...)

			for slot4, slot5 in pairs(slot3_1) do
				slot0[slot4] = slot5
			end

			slot0.class = slot3_1

			slot0.Ctor(slot0, ...)

			return slot0
		end
	else
		if slot1 then
			slot3_1 = setmetatable({}, slot1)
			slot3_1.super = slot1
		else
			slot3_1 = {
				Ctor = function ()
				end
			}
		end

		slot3_1.__cname = slot0
		slot3_1.__ctype = 2
		slot3_1.__index = slot3_1

		slot3_1.New = function(...)
			local slot0
			slot0 = setmetatable({}, slot3_1)
			slot0.class = slot3_1

			slot0:Ctor(...)

			return slot0
		end
	end

	return slot3_1
end

isa = function(slot0, slot1)
	local slot2
	slot2 = getmetatable(slot0)

	while slot2 ~= nil do
		if slot2 == slot1 then
			return true
		else
			assert(slot2 ~= getmetatable(slot2), "Loop metatable")

			slot2 = getmetatable(slot2)
		end
	end

	return false
end

instanceof = function(slot0, slot1)
	return superof(slot0.class, slot1)
end

superof = function(slot0, slot1)
	while slot0 ~= nil do
		if slot0 == slot1 then
			return true
		else
			slot0 = slot0.super
		end
	end

	return false
end

singletonClass = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = class(slot0_1, slot1)
	slot2_1._new = slot2_1.New

	rawset(slot2_1, "_singletonInstance", nil)

	slot2_1.New = function()
		if not slot2_1._singletonInstance then
			return slot2_1.GetInstance()
		end

		error("singleton class can not new. Please use " .. slot0_1 .. ".GetInstance() to get it", 2)
	end

	slot2_1.GetInstance = function()
		if rawget(slot2_1, "_singletonInstance") == nil then
			rawset(slot2_1, "_singletonInstance", slot2_1._new())
		end

		return slot2_1._singletonInstance
	end

	return slot2_1
end

removeSingletonInstance = function(slot0)
	if slot0 and rawget(slot0, "_singletonInstance") then
		rawset(slot0, "_singletonInstance", nil)

		return true
	end

	return false
end

tracebackex = function()
	local slot0, slot1, slot2, slot3
	slot1 = 2
	slot0 = "" .. "stack traceback:\n"

	while true do
		slot2 = debug.getinfo(slot1, "Sln")

		if not slot2 then
			break
		end

		slot0 = slot2.what == "C" and slot0 .. tostring(slot1) .. "\tC function\n" or slot0 .. string.format("\t[%s]:%d in function `%s`\n", slot2.short_src, slot2.currentline, slot2.name or "")
		slot3 = 1

		while true do
			slot4, slot5 = debug.getlocal(slot1, slot3)

			if not slot4 then
				break
			end

			slot0 = slot0 .. "\t\t" .. slot4 .. " =\t" .. tostringex(slot5, 3) .. "\n"
			slot3 = slot3 + 1
		end

		slot1 = slot1 + 1
	end

	return slot0
end

tostringex = function(slot0, slot1)
	local slot2, slot3, slot4
	if slot1 == nil then
		slot1 = 0
	end

	slot2 = string.rep("\t", slot1)
	slot3 = ""

	if type(slot0) == "table" then
		if slot1 > 5 then
			return "\t{ ... }"
		end

		slot4 = ""

		for slot8, slot9 in pairs(slot0) do
			slot4 = slot4 .. "\n\t" .. slot2 .. tostring(slot8) .. ":" .. tostringex(slot9, slot1 + 1)
		end

		if slot4 == "" then
			slot3 = slot3 .. slot2 .. "{ }\t(" .. tostring(slot0) .. ")"
		else
			if slot1 > 0 then
				slot3 = slot3 .. "\t(" .. tostring(slot0) .. ")\n"
			end

			slot3 = slot3 .. slot2 .. "{" .. slot4 .. "\n" .. slot2 .. "}"
		end
	else
		slot3 = slot3 .. slot2 .. tostring(slot0) .. "\t(" .. type(slot0) .. ")"
	end

	return slot3
end

DecorateClass = function(slot0_1, slot1_1)
	local slot2_1
	assert(slot0_1, "Need a Base Class")

	slot2_1 = setmetatable({}, {
		__index = function (slot0, slot1)
			return slot0_1[slot1] or slot1_1[slot1]
		end
	})
	slot2_1.super = slot0_1
	slot2_1.__cname = slot0_1.__cname .. " feat." .. slot1_1.__cname
	slot2_1.__ctype = 2
	slot2_1.__index = slot2_1

	slot2_1.New = function(...)
		local slot0
		slot0 = setmetatable({}, slot2_1)
		slot0.class = slot2_1

		slot0:Ctor(...)

		return slot0
	end

	return slot2_1
end
