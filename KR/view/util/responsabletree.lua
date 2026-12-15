local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = {
	__cname = "ResponsableTree",
	__ctype = 2
}
slot1_0 = {
	__mode = "kv"
}
slot0_0.InstanceMap = setmetatable({}, slot1_0)
slot0_0.DATA_ADD = 1
slot0_0.DATA_UPDATE = 0
slot0_0.DATA_DELETE = -1

slot0_0.__index = function(slot0, slot1)
	return slot0_0[slot1] or slot0._properties[slot1]
end

slot2_0 = 1000
slot3_0 = 0

slot0_0.__newindex = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = rawget(slot0._properties, slot1)

	if slot3 ~= slot2 and not slot0._quiet then
		slot4 = slot3
		slot5 = slot0_0.CreateShell(slot2, slot0)
		slot0._properties[slot1] = slot5
		slot6 = slot0_0.DATA_UDPATE

		if slot4 == nil then
			slot6 = slot0_0.DATA_ADD or slot6
		end

		if slot5 == nil then
			slot6 = slot0_0.DATA_DELETE or slot6
		end

		if type(slot4) == "table" and slot4.class == slot0_0 then
			slot4._parents[slot0] = nil
		end

		if type(slot5) == "table" and slot5.class == slot0_0 then
			slot5._parents[slot0] = true
		end

		slot3_0 = 0

		slot0:Response(slot0, {
			slot1
		}, {
			slot3,
			slot6
		})
	end
end

slot0_0.Response = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot11, slot18
	if slot2_0 <= slot3_0 then
		errorMsg("Exceed the Iterate Limitation, Might have inherit loop")

		return
	end

	slot3_0 = slot3_0 + 1
	slot4 = not next(slot0._listeners)

	if not slot4 then
		slot5 = table.concat(slot2, ".")

		for slot9, slot10 in ipairs(slot0._listeners) do
			slot11 = slot10.settings

			for slot15, slot16 in ipairs(slot10.keys) do
				if not string.match(slot5, "^" .. slot16 .. "$") and (not slot11 or not slot11.strict) then
					slot18 = string.match(slot5, "^" .. slot16 .. "%.")
				end

				if slot18 then
					slot4 = slot4 or slot11 and not slot11.NoAffectOnTransparent

					slot0:DoAction(slot10, slot2, slot3)

					break
				end
			end
		end
	end

	if not slot4 or not next(slot0._parents) then
		return
	end

	slot5 = table.getCount(slot0._parents)

	for slot9, slot10 in pairs(slot0._parents) do
		slot11 = slot5 - 1 > 0 and Clone(slot2)
		slot11 = slot11 or slot2

		table.insert(slot11, 1, table.keyof(slot9:GetRawData(), slot0))
		slot9:Response(slot1, slot11, slot3)
	end
end

slot0_0.DoAction = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot11, slot12, slot13
	slot4 = {}
	slot5 = #slot1.keys

	for slot9, slot10 in ipairs(slot1.keys) do
		slot11 = string.split(slot10, ".")
		slot11 = slot11 or {}
		slot12 = slot0
		slot13 = 0

		while slot12 and slot13 < #slot11 do
			slot12 = slot12[slot11[slot13 + 1]]
		end

		slot4[slot9] = slot12
	end

	if slot1.settings and slot1.settings.useOldRef then
		slot6 = table.shallowCopy(slot4)

		for slot10, slot11 in ipairs(slot1.keys) do
			if table.equal(string.split(slot11, ".") or {}, slot2) then
				slot6[slot10] = slot3[1]

				break
			end
		end

		slot1.listener(slot5, slot4, slot6, slot3[2])
	else
		slot1.listener(unpack(slot4, 1, slot5))
	end
end

slot0_0.PropertyChange = function(slot0, slot1)
	slot3_0 = 0

	slot0:Response(slot0, {
		slot1
	}, {
		slot0[slot1],
		slot0_0.DATA_UPDATE
	})
end

slot0_0.CreateShell = function(slot0, slot1)
	local slot2, slot3
	if type(slot0) ~= "table" or slot0.class == slot0_0 then
		return slot0
	end

	if slot0_0.InstanceMap[slot0] then
		if slot1 then
			slot0_0.InstanceMap[slot0]._parents[slot1] = true
		end

		return slot0_0.InstanceMap[slot0]
	end

	slot2 = {
		_quiet = false,
		class = slot0_0,
		_properties = {},
		_listeners = {},
		_parents = {}
	}

	if slot1 then
		slot2._parents[slot1] = true
	end

	setmetatable(slot2, slot0_0)
	setmetatable(slot2._parents, slot1_0)

	slot0_0.InstanceMap[slot0] = slot2
	slot3 = getmetatable(slot0)

	if slot3 then
		setmetatable(slot2._properties, slot3)
	end

	for slot7, slot8 in pairs(slot0) do
		if type(slot8) == "table" and slot8.class ~= slot0_0 then
			rawset(slot2._properties, slot7, slot0_0.CreateShell(slot8, slot2))
		else
			rawset(slot2._properties, slot7, slot8)
		end
	end

	return slot2
end

slot0_0.AddRawListener = function(slot0_1, slot1, slot2, slot3)
	local slot4_1
	slot4_1 = {
		keys = slot1,
		listener = slot2,
		settings = slot3
	}

	table.insert(slot0_1._listeners, slot4_1)

	return function ()
		return table.removebyvalue(slot0_1._listeners, slot4_1)
	end
end

slot0_0.GetRawData = function(slot0, slot1)
	return slot1 and slot0._properties[slot1] or slot0._properties
end

slot0_0.SetRawData = function(slot0, slot1, slot2)
	slot0._properties[slot1] = slot2
end

slot0_0.EnterQuietMode = function(slot0)
	slot0._quiet = true
end

slot0_0.ExitQuietMode = function(slot0)
	slot0._quiet = false
end

slot0_0.insert = function(slot0, ...)
	local slot1, slot2
	if select("#", ...) > 1 then
		slot1 = select(1, ...)
		slot2 = select(2, ...)

		assert(slot1 ~= nil, "invalid param 1 for insert, expect number but got " .. type(slot1))

		if slot2 == nil then
			return
		end

		slot4 = slot0._properties[slot1]
		slot5 = nil
		slot0[slot1] = slot2

		for slot9 = slot1 + 1, #slot0._properties + 1 do
			slot0[slot9] = slot4
			slot4 = slot0._properties[slot9]
		end
	else
		slot1 = select(1, ...)

		if slot1 == nil then
			return
		end

		slot0[#slot0._properties + 1] = slot1
	end
end

slot0_0.remove = function(slot0, slot1)
	local slot2
	if slot1 == 0 then
		return
	end

	slot2 = #slot0._properties

	if slot2 == 0 or slot2 < slot1 or slot1 + slot2 <= 0 then
		return
	end

	slot1 = slot1 or slot2
	slot1 = slot1 > 0 and slot1 or slot2 + slot1
	slot3 = slot0[slot1]
	slot0[slot1] = nil

	for slot7 = slot1, slot2 - 1 do
		slot0[slot7] = slot0._properties[slot7 + 1]
	end

	slot0[slot2] = nil

	return slot3
end

return slot0_0
