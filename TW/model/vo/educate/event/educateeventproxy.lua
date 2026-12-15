slot0 = class("EducateEventProxy")

slot0.Ctor = function(slot0_1)
	local slot9
	slot0_1.planSpecEvents = {}
	slot0_1.siteSpecEvents = {}
	slot0_1.mindBubbleSpecEvents = {}
	slot0_1.discountBubbleSpecEvents = {}

	for slot5, slot6 in ipairs(pg.child_event_special.all) do
		local slot7_1
		slot7_1 = EducateSpecialEvent.New(slot6)
		slot9 = slot7_1:GetType()

		switch(slot9, {
			[EducateSpecialEvent.TYPE_PLAN] = function ()
				table.insert(slot0_1.planSpecEvents, slot7_1)
			end,
			[EducateSpecialEvent.TYPE_SITE] = function ()
				table.insert(slot0_1.siteSpecEvents, slot7_1)
			end,
			[EducateSpecialEvent.TYPE_BUBBLE_MIND] = function ()
				table.insert(slot0_1.mindBubbleSpecEvents, slot7_1)
			end,
			[EducateSpecialEvent.TYPE_BUBBLE_DISCOUNT] = function ()
				table.insert(slot0_1.discountBubbleSpecEvents, slot7_1)
			end
		})
	end
end

slot0.SetUp = function(slot0, slot1)
	slot0.finishSpecEventIds = slot1.finishSpecEventIds or {}
	slot0.needRequestHomeEvents = slot1.needRequestHomeEvents
	slot0.waitTriggerEventIds = slot1.home_events or {}
	slot0.curTime = getProxy(EducateProxy):GetCurTime()
end

slot0.GetFinishSpecEventIds = function(slot0)
	return slot0.finishSpecEventIds
end

slot0.AddFinishSpecEvent = function(slot0, slot1)
	table.insert(slot0.finishSpecEventIds, slot1)
end

slot0.IsFinishSpecEvent = function(slot0, slot1)
	return table.contains(slot0.finishSpecEventIds, slot1)
end

slot0.GetHomeSpecEvents = function(slot0_1)
	local slot1, slot2_1
	slot1 = {}
	slot2_1 = getProxy(EducateProxy):GetCharData():GetPersonalityId()

	return underscore.select(EducateHelper.IsSystemUnlock(EducateConst.SYSTEM_FAVOR_AND_MIND) and table.mergeArray(slot0_1.mindBubbleSpecEvents, slot0_1.discountBubbleSpecEvents) or slot0_1.discountBubbleSpecEvents, function (slot0)
		return not slot0_1:IsFinishSpecEvent(slot0.id) and slot0:InTime(slot0_1.curTime) and slot0:IsMatch(slot2_1)
	end)
end

slot0.GetSiteSpecEvents = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = {}
	slot3_1 = getProxy(EducateProxy)
	slot3_1 = slot3_1:GetCharData()
	slot3_1 = slot3_1:GetPersonalityId()

	return underscore.select(slot0_1.siteSpecEvents, function (slot0)
		return not slot0_1:IsFinishSpecEvent(slot0.id) and slot0:IsMatchSite(slot1_1) and slot0:InTime(slot0_1.curTime) and slot0:IsMatch(slot3_1)
	end)
end

slot0.GetPlanSpecEvents = function(slot0_1)
	local slot1, slot2_1
	slot1 = {}
	slot2_1 = getProxy(EducateProxy)
	slot2_1 = slot2_1:GetCharData()
	slot2_1 = slot2_1:GetPersonalityId()

	return underscore.select(slot0_1.planSpecEvents, function (slot0)
		return not slot0_1:IsFinishSpecEvent(slot0.id) and slot0:InNextWeekTime(slot0_1.curTime) and slot0:IsMatch(slot2_1)
	end)
end

slot0.NeedGetHomeEventData = function(slot0)
	return slot0.needRequestHomeEvents
end

slot0.SetHomeEventData = function(slot0, slot1)
	slot0.needRequestHomeEvents = false
	slot0.waitTriggerEventIds = slot1
end

slot0.GetHomeEventIds = function(slot0)
	return slot0.waitTriggerEventIds
end

slot0.RemoveEvent = function(slot0, slot1)
	table.removebyvalue(slot0.waitTriggerEventIds, slot1)
end

slot0.OnNewWeek = function(slot0, slot1)
	slot0.curTime = slot1
	slot0.needRequestHomeEvents = true
	slot0.waitTriggerEventIds = {}
end

return slot0
