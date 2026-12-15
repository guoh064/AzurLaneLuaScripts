local slot0_0
slot0_0 = class("IslandShipOrderSlot")
slot0_0.STATE_LOCK = 0
slot0_0.STATE_WAITING = 1
slot0_0.STATE_SUBMITED = 2

slot0_0.Ctor = function(slot0, slot1)
	slot0:Init(slot1)
end

slot0_0.Init = function(slot0, slot1, slot2)
	slot0.forceUnlock = slot2
	slot0.id = slot1.id
	slot0.state = slot1.state or slot0_0.STATE_LOCK
	slot0.maxFinishCnt = pg.island_set.island_shiporder_limit.key_value_int
	slot0.finishCnt = slot1.finish_num or 0
	slot0.nextRefreshFinishCntTime = slot1.auto_time or 0
	slot0.totalTime = slot1.load_time or 0
	slot0.endTime = 0

	if slot0:IsSubmited() then
		slot0.endTime = slot1.get_time or 0
	end

	slot0.openTime = 0

	if slot0:IsWaiting() then
		slot0.openTime = slot1.get_time or 0
	end

	slot0.reduceTime = 0
	slot0.reloadingReduceTime = 0
	slot0.order = IslandShipOrder.New(slot1)
	slot0.config = pg.island_order_list[slot0.id]
end

slot0_0.Reset = function(slot0)
	slot0.openTime = 0
end

slot0_0.FillDelegate = function(slot0, slot1)
	local slot3
	slot0.openTime = 0
	slot3 = slot1:GetAwardList()

	slot0.order:FillConsumeList(Clone(slot1:GetRequestList()))
	slot0.order:FillAwardList(Clone(slot3))
end

slot0_0.CanTransport = function(slot0)
	local slot1
	slot1 = pg.TimeMgr.GetInstance():GetServerTime()

	return slot0.finishCnt < slot0.maxFinishCnt or slot0.nextRefreshFinishCntTime <= slot1
end

slot0_0.GetFinishCnt = function(slot0)
	return slot0.finishCnt
end

slot0_0.GetRealFinishCnt = function(slot0)
	if slot0.nextRefreshFinishCntTime <= pg.TimeMgr.GetInstance():GetServerTime() then
		return math.max(0, slot0.finishCnt - 1)
	end

	return slot0.finishCnt
end

slot0_0.GetMaxFinishCnt = function(slot0)
	return slot0.maxFinishCnt
end

slot0_0.GetWorldObjId = function(slot0)
	return pg.island_order_list[slot0.id].objId or 0
end

slot0_0.Submit = function(slot0, slot1)
	slot0.endTime = slot1
	slot0.state = slot0_0.STATE_SUBMITED

	slot0:IncreaseFinishCnt()
end

slot0_0.IncreaseFinishCnt = function(slot0)
	slot0.finishCnt = math.min(slot0.finishCnt + 1, slot0.maxFinishCnt)
	slot0.nextRefreshFinishCntTime = slot0:GetNextRefreshFinishCntTime()
end

slot0_0.GetNextRefreshFinishCntTime = function(slot0)
	local slot2, slot6, slot1_1, slot4_1
	slot1_1 = GetZeroTime() - 86400
	slot2 = pg.island_set.island_shiporder_refresh.key_value_varchar
	slot4_1 = pg.TimeMgr.GetInstance():GetServerTime()
	slot6 = _.map(slot2, function (slot0)
		return slot0 + slot1_1
	end)

	return _.detect(slot6, function (slot0)
		return slot4_1 < slot0
	end) or GetZeroTime() + slot2[1]
end

slot0_0.GetOrder = function(slot0)
	return slot0.order
end

slot0_0.GetEndTime = function(slot0)
	return slot0.endTime - slot0.reduceTime
end

slot0_0.GetNeedTime = function(slot0)
	return slot0.totalTime
end

slot0_0.GetShowTime = function(slot0)
	return slot0.openTime
end

slot0_0.IsEmpty = function(slot0)
	if slot0:IsWaiting() then
		return pg.TimeMgr.GetInstance():GetServerTime() < slot0:GetShowTime()
	else
		return false
	end
end

slot0_0.IsLock = function(slot0)
	return slot0.state == slot0_0.STATE_LOCK
end

slot0_0.IsWaiting = function(slot0)
	return slot0.state == slot0_0.STATE_WAITING
end

slot0_0.IsSubmited = function(slot0)
	return slot0.state == slot0_0.STATE_SUBMITED
end

slot0_0.IsFinished = function(slot0_1)
	return slot0_1:IsSubmited() and (function ()
		return slot0_1:GetEndTime() <= pg.TimeMgr.GetInstance():GetServerTime()
	end)()
end

slot0_0.CanSubmit = function(slot0)
	return slot0:IsWaiting()
end

slot0_0.GetUnlockLevel = function(slot0)
	return slot0.config.unlock_level
end

slot0_0.GetUnlockGold = function(slot0)
	local slot1, slot2
	slot1 = slot0.config.unlock_cost[1]
	slot1 = slot1 or {}
	slot2 = {
		type = DROP_TYPE_ISLAND_ITEM,
		id = slot1[1] or 1,
		count = slot1[2] or 0
	}

	return slot2
end

slot0_0.CanUnlock = function(slot0)
	if not slot0:IsLock() then
		return false
	end

	if slot0.forceUnlock then
		return true
	end

	if not getProxy(IslandProxy):GetIsland():GetAblityAgency():IsUnlockShipOrder(slot0.id) then
		return false
	end

	return true
end

slot0_0.SetReduceTime = function(slot0, slot1)
	slot0.reduceTime = slot1
end

slot0_0.AddReduceTime = function(slot0, slot1)
	slot0.reduceTime = slot0.reduceTime + slot1
end

slot0_0.SetReloadingReduceTime = function(slot0, slot1)
	slot0.reloadingReduceTime = slot1
end

slot0_0.AddReduceReloadingTime = function(slot0, slot1)
	slot0.reloadingReduceTime = math.max(slot0.reloadingReduceTime + slot1, 0)
end

return slot0_0
