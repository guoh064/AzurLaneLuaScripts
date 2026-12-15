local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = debug.getinfo
slot1_0 = error
slot2_0 = rawset
slot3_0 = rawget
slot4_0 = getmetatable(_G)

if slot4_0 == nil then
	slot4_0 = {}

	setmetatable(_G, slot4_0)
end

slot4_0.__declared = {}

slot4_0.__newindex = function(slot0, slot1, slot2)
	local slot3
	if not slot4_0.__declared[slot1] then
		slot3 = slot0_0(2, "S")

		if slot3 and slot3.linedefined > 0 then
			slot1_0("assign to undeclared variable '" .. slot1 .. "'", 2)
		end

		slot4_0.__declared[slot1] = true
	end

	slot2_0(slot0, slot1, slot2)
end

slot4_0.__index = function(slot0, slot1)
	local slot2
	if not slot4_0.__declared[slot1] then
		slot2 = slot0_0(2, "S")

		if slot2 and slot2.linedefined > 0 then
			slot1_0("variable '" .. slot1 .. "' is not declared", 2)
		end
	end

	return slot3_0(slot0, slot1)
end
