local slot0_0, slot1_0, slot2_0
slot0_0 = type
slot1_0 = error
slot2_0 = string

module("protobuf.type_checkers")

TypeChecker = function(slot0)
	local slot1_1
	slot1_1 = slot0

	return function (slot0)
		local slot1
		slot1 = slot0_0(slot0)

		if slot1_1[slot0_0(slot0)] == nil then
			slot1_0(slot2_0.format("%s has type %s, but expected one of: %s", slot0, slot0_0(slot0), slot1_1))
		end
	end
end

Int32ValueChecker = function()
	local slot0_1, slot1_1
	slot0_1 = -2147483648
	slot1_1 = 2147483647

	return function (slot0)
		if slot0_0(slot0) ~= "number" then
			slot1_0(slot2_0.format("%s has type %s, but expected one of: number", slot0, slot0_0(slot0)))
		end

		if slot0 < slot0_1 or slot1_1 < slot0 then
			slot1_0("Value out of range: " .. slot0)
		end
	end
end

Uint32ValueChecker = function(slot0)
	local slot1_1, slot2_1
	slot1_1 = 0
	slot2_1 = 4294967295.0

	return function (slot0)
		if slot0_0(slot0) ~= "number" then
			slot1_0(slot2_0.format("%s has type %s, but expected one of: number", slot0, slot0_0(slot0)))
		end

		if slot0 < slot1_1 or slot2_1 < slot0 then
			slot1_0("Value out of range: " .. slot0)
		end
	end
end

UnicodeValueChecker = function()
	return function (slot0)
		if slot0_0(slot0) ~= "string" then
			slot1_0(slot2_0.format("%s has type %s, but expected one of: string", slot0, slot0_0(slot0)))
		end
	end
end
