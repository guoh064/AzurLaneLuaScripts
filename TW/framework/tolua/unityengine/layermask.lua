local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = Layer
slot1_0 = rawget
slot2_0 = setmetatable
slot3_0 = {}

slot3_0.__index = function(slot0, slot1)
	return slot1_0(slot3_0, slot1)
end

slot3_0.__call = function(slot0, slot1)
	return slot2_0({
		value = slot1 or 0
	}, slot3_0)
end

slot3_0.New = function(slot0)
	return slot2_0({
		value = slot0 or 0
	}, slot3_0)
end

slot3_0.Get = function(slot0)
	return slot0.value
end

slot3_0.NameToLayer = function(slot0)
	return slot0_0[slot0]
end

slot3_0.GetMask = function(...)
	local slot0, slot1, slot6
	slot0 = {
		...
	}
	slot1 = 0

	for slot5 = 1, #slot0 do
		slot6 = slot3_0.NameToLayer(slot0[slot5])

		if slot6 ~= nil then
			slot1 = slot1 + 2^slot6
		end
	end

	return slot1
end

UnityEngine.LayerMask = slot3_0

slot2_0(slot3_0, slot3_0)

return slot3_0
