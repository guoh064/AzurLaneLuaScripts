local slot0_0, slot1_0, slot2_0, slot4_0, slot5_0, slot6_0
slot0_0 = Vector2.zero
slot1_0 = rawget
slot2_0 = setmetatable
TouchPhase = {
	Stationary = 2,
	Canceled = 4,
	Moved = 1,
	Ended = 3,
	Began = 0
}
TouchBits = {
	DeltaPosition = 1,
	Position = 2,
	RawPosition = 4,
	ALL = 7
}
slot4_0 = TouchBits
slot5_0 = {}
slot6_0 = tolua.initget(slot5_0)

slot5_0.__index = function(slot0, slot1)
	local slot2
	slot2 = slot1_0(slot5_0, slot1)

	if slot2 == nil then
		slot2 = slot1_0(slot6_0, slot1)

		if slot2 ~= nil then
			return slot2(slot0)
		end
	end

	return slot2
end

slot5_0.New = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	local slot8, slot9
	slot8 = {}
	slot9 = slot0 or 0
	slot8.fingerId = slot9
	slot9 = slot1 or slot0_0
	slot8.position = slot9
	slot9 = slot2 or slot0_0
	slot8.rawPosition = slot9
	slot9 = slot3 or slot0_0
	slot8.deltaPosition = slot9
	slot9 = slot4 or 0
	slot8.deltaTime = slot9
	slot9 = slot5 or 0
	slot8.tapCount = slot9
	slot8.phase = slot6 or 0

	return slot2_0(slot8, slot5_0)
end

slot5_0.Init = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	slot0.fingerId = slot1
	slot0.position = slot2
	slot0.rawPosition = slot3
	slot0.deltaPosition = slot4
	slot0.deltaTime = slot5
	slot0.tapCount = slot6
	slot0.phase = slot7
end

slot5_0.Destroy = function(slot0)
	slot0.position = nil
	slot0.rawPosition = nil
	slot0.deltaPosition = nil
end

slot5_0.GetMask = function(...)
	local slot0, slot1, slot6
	slot0 = {
		...
	}
	slot1 = 0

	for slot5 = 1, #slot0 do
		slot6 = slot4_0[slot0[slot5]]
		slot6 = slot6 or 0

		if slot6 ~= 0 then
			slot1 = slot1 + slot6
		end
	end

	if slot1 == 0 then
		slot1 = slot4_0.all
	end

	return slot1
end

UnityEngine.TouchPhase = TouchPhase
UnityEngine.Touch = slot5_0

slot2_0(slot5_0, slot5_0)

return slot5_0
