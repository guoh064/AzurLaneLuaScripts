local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = type
slot1_0 = {}
slot2_0 = tolua.typeof
slot3_0 = tolua.findtype

typeof = function(slot0)
	local slot1, slot2
	slot1 = slot0_0(slot0)
	slot2 = nil

	if slot1 == "table" then
		slot2 = slot1_0[slot0]

		if slot2 == nil then
			slot2 = slot2_0(slot0)
			slot1_0[slot0] = slot2
		end
	elseif slot1 == "string" then
		slot2 = slot1_0[slot0]

		if slot2 == nil then
			slot2 = slot3_0(slot0)
			slot1_0[slot0] = slot2
		end
	else
		error(debug.traceback("attemp to call typeof on type " .. slot1))
	end

	if slot2 == nil then
		warning(slot2)
	end

	return slot2
end
