local slot0_0
slot0_0 = class("MainActDreamlandBtn", import(".MainBaseActivityBtn"))

slot0_0.InShowTime = function(slot0)
	local slot2, slot3
	slot2 = getProxy(ActivityProxy)
	slot3 = slot2
	slot2 = slot2.getActivityByType(slot3, ActivityConst.ACTIVITY_TYPE_HOTSPRING_2)

	return slot0_0.super.InShowTime(slot0) and slot2 and not slot2:isEnd()
end

slot0_0.GetEventName = function(slot0)
	return "event_dreamland"
end

slot0_0.OnInit = function(slot0)
	setActive(slot0.tipTr.gameObject, DreamlandData.New(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_DREAMLAND), getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING_2)):ExistAnyMapOrExploreAward())
end

return slot0_0
