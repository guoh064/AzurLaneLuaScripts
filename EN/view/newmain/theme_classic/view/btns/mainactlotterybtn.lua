slot0 = class("MainActLotteryBtn", import(".MainBaseActivityBtn"))

slot0.GetEventName = function(slot0)
	return "event_LanternFestival"
end

slot0.GetActivityID = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1
	slot1 = slot1.getActivityByType(slot2, ActivityConst.ACTIVITY_TYPE_LOTTERY)

	return slot1 and slot1.id
end

slot0.OnInit = function(slot0)
	local slot1, slot6, slot2_1
	slot1 = getProxy(ActivityProxy)
	slot1 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_LOTTERY)
	slot2_1 = slot1:getAwardInfos()
	slot6 = slot0._tf

	setActive(slot6:Find("Tip"), _.any(slot1:getConfig("config_data"), function (slot0)
		local slot1, slot2
		slot1 = ActivityItemPool.New({
			id = slot0,
			awards = slot2_1[slot0]
		})
		slot2 = slot1:getComsume()

		return slot2.count <= getProxy(PlayerProxy):getRawData()[id2res(slot2.id)] and slot1:getleftItemCount() > 0
	end))
end

slot0.CustomOnClick = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LOTTERY)

	if slot1 then
		slot0:emit(NewMainMediator.SKIP_LOTTERY, slot1.id)
	end
end

return slot0
