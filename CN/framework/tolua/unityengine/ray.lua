local slot2, slot0_0, slot1_0, slot3_0, slot4_0
slot0_0 = rawget
slot1_0 = setmetatable
slot2 = Vector3
slot3_0 = {
	direction = slot2.zero,
	origin = slot2.zero
}
slot4_0 = tolua.initget(slot3_0)

slot3_0.__index = function(slot0, slot1)
	local slot2
	slot2 = slot0_0(slot3_0, slot1)

	if slot2 == nil then
		slot2 = slot0_0(slot4_0, slot1)

		if slot2 ~= nil then
			return slot2(slot0)
		end
	end

	return slot2
end

slot3_0.__call = function(slot0, slot1, slot2)
	return slot3_0.New(slot1, slot2)
end

slot3_0.New = function(slot0, slot1)
	local slot2
	slot2 = {
		direction = slot0:Normalize(),
		origin = slot1
	}

	slot1_0(slot2, slot3_0)

	return slot2
end

slot3_0.GetPoint = function(slot0, slot1)
	slot2 = slot0.direction * slot1

	slot2:Add(slot0.origin)

	return slot2
end

slot3_0.Get = function(slot0)
	slot1 = slot0.origin
	slot2 = slot0.direction

	return slot1.x, slot1.y, slot1.z, slot2.x, slot2.y, slot2.z
end

slot3_0.__tostring = function(slot0)
	return string.format("Origin:(%f,%f,%f),Dir:(%f,%f, %f)", slot0.origin.x, slot0.origin.y, slot0.origin.z, slot0.direction.x, slot0.direction.y, slot0.direction.z)
end

UnityEngine.Ray = slot3_0

slot1_0(slot3_0, slot3_0)

return slot3_0
