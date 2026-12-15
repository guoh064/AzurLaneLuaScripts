local slot0, slot1_0, slot2_0
slot0 = class("TowerClimbingResMgr")
slot1_0 = {
	salatuojia = "TowerClimbingPlayer1"
}

slot2_0 = function(slot0)
	return slot1_0[slot0]
end

slot0.GetBlock = function(slot0, slot1_1)
	local slot2
	slot2 = PoolMgr.GetInstance()

	slot2:GetUI(slot0, true, function (slot0)
		slot1_1(slot0)
	end)
end

slot0.GetPlayer = function(slot0, slot1)
	local slot2
	slot2 = slot2_0(slot0)

	assert(slot2, slot0)
	PoolMgr.GetInstance():GetUI(slot2, true, slot1)
end

slot0.GetGround = function(slot0, slot1)
	PoolMgr.GetInstance():GetUI(slot0, true, slot1)
end

slot0.ReturnBlock = function(slot0, slot1)
	PoolMgr.GetInstance():ReturnUI(slot0, slot1)
end

slot0.ReturnPlayer = function(slot0, slot1)
	local slot2
	slot2 = slot2_0(slot0)

	assert(slot2, slot0)
	PoolMgr.GetInstance():ReturnUI(slot2, slot1)
end

slot0.ReturnGround = function(slot0, slot1)
	PoolMgr.GetInstance():ReturnUI(slot0, slot1)
end

return slot0
