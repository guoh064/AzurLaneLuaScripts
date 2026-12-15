local slot0_0
slot0_0 = class("EducateGrid")
slot0_0.TYPE_LOCK = -1
slot0_0.TYPE_EMPTY = 0
slot0_0.TYPE_PLAN = 1
slot0_0.TYPE_PLAN_OCCUPY = 2
slot0_0.TYPE_EVENT = 3
slot0_0.TYPE_EVENT_OCCUPY = 4

slot0_0.Ctor = function(slot0, slot1)
	slot0.type = slot1.type
	slot0.id = slot1.id or 0

	slot0:initData(slot1)
end

slot0_0.initData = function(slot0_1)
	switch(slot0_1.type, {
		[slot0_0.TYPE_LOCK] = function ()
			slot0_1.data = nil
		end,
		[slot0_0.TYPE_EMPTY] = function ()
			slot0_1.data = nil
		end,
		[slot0_0.TYPE_PLAN] = function ()
			slot0_1.data = EducatePlan.New(slot0_1.id)
		end,
		[slot0_0.TYPE_PLAN_OCCUPY] = function ()
			slot0_1.data = EducatePlan.New(slot0_1.id)
		end,
		[slot0_0.TYPE_EVENT] = function ()
			slot0_1.data = EducateSpecialEvent.New(slot0_1.id)
		end,
		[slot0_0.TYPE_EVENT_OCCUPY] = function ()
			slot0_1.data = EducateSpecialEvent.New(slot0_1.id)
		end
	})
end

slot0_0.IsLock = function(slot0)
	return slot0.type == slot0_0.TYPE_LOCK
end

slot0_0.IsEmpty = function(slot0)
	return slot0.type == slot0_0.TYPE_EMPTY
end

slot0_0.IsPlan = function(slot0)
	return slot0.type == slot0_0.TYPE_PLAN
end

slot0_0.IsPlanOccupy = function(slot0)
	return slot0.type == slot0_0.TYPE_PLAN_OCCUPY
end

slot0_0.IsEvent = function(slot0)
	return slot0.type == slot0_0.TYPE_EVENT
end

slot0_0.IsEventOccupy = function(slot0)
	return slot0.type == slot0_0.TYPE_EVENT_OCCUPY
end

slot0_0.GetOccupyGridCnt = function(slot0)
	return (slot0:IsPlan() or slot0:IsPlanOccupy()) and slot0.data:getConfig("cost_resource3") or 1
end

slot0_0.GetName = function(slot0)
	if slot0.type == slot0_0.TYPE_PLAN then
		return slot0.data:getConfig("name")
	elseif slot0.type == slot0_0.TYPE_EVENT then
		return slot0.data:getConfig("id")
	end

	return ""
end

slot0_0.GetPerformance = function(slot0)
	return slot0.data and slot0.data:GetPerformance() or ""
end

slot0_0.GetResult = function(slot0)
	return slot0.data and slot0.data:GetResult() or {}
end

return slot0_0
