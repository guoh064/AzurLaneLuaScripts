local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = rawget
slot1_0 = setmetatable
RaycastBits = {
	ALL = 31,
	Collider = 1,
	Point = 4,
	Transform = 16,
	Rigidbody = 8,
	Normal = 2
}
slot2_0 = RaycastBits
slot3_0 = {}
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

slot3_0.New = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6
	slot6 = {
		collider = slot0,
		distance = slot1,
		normal = slot2,
		point = slot3,
		rigidbody = slot4,
		transform = slot5
	}

	slot1_0(slot6, slot3_0)

	return slot6
end

slot3_0.Init = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	slot0.collider = slot1
	slot0.distance = slot2
	slot0.normal = slot3
	slot0.point = slot4
	slot0.rigidbody = slot5
	slot0.transform = slot6
end

slot3_0.Get = function(slot0)
	return slot0.collider, slot0.distance, slot0.normal, slot0.point, slot0.rigidbody, slot0.transform
end

slot3_0.Destroy = function(slot0)
	slot0.collider = nil
	slot0.rigidbody = nil
	slot0.transform = nil
end

slot3_0.GetMask = function(...)
	local slot0, slot1, slot6
	slot0 = {
		...
	}
	slot1 = 0

	for slot5 = 1, #slot0 do
		slot6 = slot2_0[slot0[slot5]]
		slot6 = slot6 or 0

		if slot6 ~= 0 then
			slot1 = slot1 + slot6
		end
	end

	if slot1 == 0 then
		slot1 = slot2_0.all
	end

	return slot1
end

UnityEngine.RaycastHit = slot3_0

slot1_0(slot3_0, slot3_0)

return slot3_0
