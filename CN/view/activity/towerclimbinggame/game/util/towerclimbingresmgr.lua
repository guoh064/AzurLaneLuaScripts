local slot0, slot1_0, slot2_0
slot0 = class("TowerClimbingResMgr")
slot1_0 = {
	salatuojia = "TowerClimbingPlayer1"
}

slot2_0 = function(slot0)
	return slot1_0[slot0]
end

slot0.GetBlock = function(slot0, slot1)
	LoadAnyAsync("ui/" .. slot0, "", typeof(GameObject), slot1)
end

slot0.GetPlayer = function(slot0, slot1)
	local slot2
	slot2 = slot2_0(slot0)

	assert(slot2, slot0)
	LoadAnyAsync("ui/" .. slot2, "", typeof(GameObject), slot1)
end

slot0.GetGround = function(slot0, slot1)
	LoadAnyAsync("ui/" .. slot0, "", typeof(GameObject), slot1)
end

slot0.ReturnBlock = function(slot0, slot1)
	Destroy(slot1)
end

slot0.ReturnPlayer = function(slot0, slot1)
	assert(slot2_0(slot0), slot0)
	Destroy(slot1)
end

slot0.ReturnGround = function(slot0, slot1)
	Destroy(slot1)
end

return slot0
