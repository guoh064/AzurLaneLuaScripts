local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot0_0.Battle.BattleWallData = class("BattleWallData")
slot0_0.Battle.BattleWallData.__name = "BattleWallData"
slot2_0 = slot0_0.Battle.BattleWallData
slot2_0.CLD_OBJ_TYPE_BULLET = 1
slot2_0.CLD_OBJ_TYPE_SHIP = 2

slot2_0.Ctor = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0._id = slot1
	slot0._host = slot2
	slot0._cldFun = slot3
	slot0._cldBox = slot4
	slot0._cldOffset = slot5

	slot0:InitCldComponent()
end

slot2_0.InitCldComponent = function(slot0)
	local slot1, slot2
	slot1 = slot0._cldBox
	slot2 = slot0._cldOffset

	if slot1.range then
		slot0._cldComponent = slot0_0.Battle.BattleColumnCldComponent.New(slot1.range, 5, slot2[1], slot2[3])
	else
		slot0._cldComponent = slot0_0.Battle.BattleCubeCldComponent.New(slot1[1], slot1[2], slot1[3], slot2[1], slot2[3])
	end

	slot0._cldComponent:SetCldData({
		type = slot1_0.CldType.WALL,
		UID = slot0:GetUniqueID(),
		func = slot0:GetCldFunc()
	})
	slot0._cldComponent:SetActive(true)
	slot0:SetCldObjType()
end

slot2_0.IsActive = function(slot0)
	return slot0._host:IsWallActive()
end

slot2_0.DeactiveCldBox = function(slot0)
	slot0._cldComponent:SetActive(false)
end

slot2_0.GetCldBox = function(slot0)
	return slot0._cldComponent:GetCldBox(slot0:GetPosition())
end

slot2_0.GetCldData = function(slot0)
	return slot0._cldComponent:GetCldData()
end

slot2_0.GetBoxSize = function(slot0)
	return slot0._cldComponent:GetCldBoxSize()
end

slot2_0.GetHost = function(slot0)
	return slot0._host
end

slot2_0.GetIFF = function(slot0)
	return slot0:GetHost():GetIFF()
end

slot2_0.GetPosition = function(slot0)
	return slot0:GetHost():GetPosition()
end

slot2_0.GetUniqueID = function(slot0)
	return slot0._id
end

slot2_0.GetCldFunc = function(slot0)
	return slot0._cldFun
end

slot2_0.SetCldObjType = function(slot0, slot1)
	slot0._cldObjType = slot1 or slot2_0.CLD_OBJ_TYPE_BULLET
end

slot2_0.GetCldObjType = function(slot0)
	return slot0._cldObjType
end
