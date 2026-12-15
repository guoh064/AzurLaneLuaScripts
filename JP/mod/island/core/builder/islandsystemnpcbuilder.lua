local slot0_0
slot0_0 = class("IslandSystemNpcBuilder", import(".IslandCharUnitBuilder"))

slot0_0.GetModule = function(slot0, slot1, slot2)
	return IslandSystemNpcUnit.New(slot1, slot2)
end

slot0_0.AddComponents = function(slot0, slot1, slot2)
	local slot3
	slot0_0.super.AddComponents(slot0, slot1, slot2)

	slot3 = GetOrAddComponent(slot1, typeof(CharacterController))
	slot3.slopeLimit = 50
	slot3.stepOffset = 0.3
	slot3.stepOffset = 0.08
	slot3.minMoveDistance = 0
	slot3.height = 1.76
	slot3.stepOffset = 0.4
	slot3.center = Vector3(0, 0.96, 0)

	GetOrAddComponent(slot1, typeof(CharacterHandleController))
end

return slot0_0
