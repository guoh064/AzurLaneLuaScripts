local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = type
slot1_0 = {}
slot2_0 = tolua.typeof
slot3_0 = tolua.findtype

typeof = function(slot0)
	local slot1, slot2
	if slot1_0[slot0] then
		return slot1_0[slot0]
	end

	slot1 = nil
	slot2 = slot0_0(slot0)

	if slot2 == "table" then
		slot1 = slot2_0(slot0)
		slot1_0[slot0] = slot1
	elseif slot2 == "string" then
		slot1 = slot3_0(slot0)
		slot1_0[slot0] = slot1
	else
		error(debug.traceback("attemp to call typeof on type " .. slot2))
	end

	return slot1
end
