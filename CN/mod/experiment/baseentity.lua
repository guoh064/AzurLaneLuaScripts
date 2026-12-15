local slot0_0, slot1_0
slot0_0 = class("BaseEntity", import(".BaseDispatcher"))
slot0_0.Fields = {}
slot0_0.Listeners = {}
slot1_0 = {
	__index = function (slot0, slot1)
		local slot4
		slot2 = rawget(slot0, "class")
		slot4 = rawget(slot0, "fields")[slot1]

		if slot4 ~= nil then
			return slot4
		end

		slot4 = rawget(slot0, slot1)

		if slot4 ~= nil then
			return slot4
		end

		return slot2[slot1]
	end
}

slot1_0.__newindex = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = rawget(slot0, "fields")
	slot4 = rawget(slot0, "class")

	while slot4 ~= nil and slot4 ~= slot0_0 do
		if slot4.Fields[slot1] ~= nil then
			assert(type(slot2) == "nil" or type(slot2) == slot4.Fields[slot1], "Field type mismatch: " .. slot4.__cname .. "." .. slot1)

			slot3[slot1] = slot2

			return
		end

		slot4 = slot4.super
	end

	assert(false, "Field miss: " .. rawget(slot0, "class").__cname .. "." .. slot1)
end

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("world", AutoLoader)
end

slot0_0.Ctor = function(slot0_1, ...)
	local slot1, slot2
	slot0_0.super.Ctor(slot0_1)

	slot1 = {}

	rawset(slot0_1, "fields", slot1)

	slot2 = slot0_1.class

	while slot2 ~= nil and slot2 ~= slot0_0 do
		for slot6, slot7 in pairs(slot2.Listeners) do
			local slot8_1
			assert(slot2.Fields[slot6] == nil, "Repeated field: " .. slot2.__cname .. "." .. slot6)

			slot8_1 = slot2[slot7]
			slot1[slot6] = slot1[slot6] or function (...)
				slot8_1(slot0_1, ...)
			end
		end

		slot2 = slot2.super
	end

	setmetatable(slot0_1, slot1_0)
	slot0_1:Build(...)
end

slot0_0.Build = function(slot0)
end

slot0_0.Dispose = function(slot0)
	slot0:Clear()
end

slot0_0.Clear = function(slot0)
	local slot1, slot2
	slot0_0.super.ClearListeners(slot0)

	slot1 = rawget(slot0, "class")
	slot2 = rawget(slot0, "fields")

	while slot1 ~= nil and slot1 ~= slot0_0 do
		for slot6, slot7 in pairs(slot1.Fields) do
			slot2[slot6] = nil
		end

		slot1 = slot1.super
	end
end

slot0_0.Clone = function(slot0)
	return slot0_0.Clone_Copy(slot0, {})
end

slot0_0.Clone_Copy = function(slot0, slot1)
	local slot2, slot3, slot4
	if type(slot0) ~= "table" then
		return slot0
	elseif slot1[slot0] then
		return slot1[slot0]
	end

	if type(slot0) == "table" and instanceof(slot0, slot0_0) then
		slot2 = rawget(slot0, "class")
		slot3 = slot2.New()
		slot1[slot0] = slot3
		slot4 = rawget(slot0, "fields")

		while slot2 ~= nil and slot2 ~= slot0_0 do
			for slot8, slot9 in pairs(slot2.Fields) do
				slot3[slot8] = slot0_0.Clone_Copy(slot4[slot8], slot1)
			end

			slot2 = slot2.super
		end

		return slot3
	else
		slot2 = {}
		slot1[slot0] = slot2
		slot3 = type(slot0) == "table" and slot0.__ctype == 2

		for slot7, slot8 in pairs(slot0) do
			if slot3 and slot7 == "class" then
				slot2[slot7] = slot8
			else
				slot2[slot0_0.Clone_Copy(slot7, slot1)] = slot0_0.Clone_Copy(slot8, slot1)
			end
		end

		return setmetatable(slot2, getmetatable(slot0))
	end
end

slot0_0.Trans = function(slot0, slot1)
	local slot2, slot3
	assert(superof(slot1, slot0_0), "class error: without super of BaseEntity")

	slot2 = slot1.New()
	slot3 = rawget(slot0, "fields")

	while slot1 ~= nil and slot1 ~= slot0_0 do
		for slot7, slot8 in pairs(slot1.Fields) do
			slot2[slot7] = slot3[slot7]
		end

		slot1 = slot1.super
	end

	return slot2
end

return slot0_0
