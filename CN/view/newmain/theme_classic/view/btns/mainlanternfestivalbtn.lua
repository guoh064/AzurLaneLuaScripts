slot0 = class("MainLanternFestivalBtn", import(".MainBaseActivityBtn"))

slot0.GetEventName = function(slot0)
	return "event_LanternFestival"
end

slot0.GetActivityID = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1
	slot1 = slot1.getActivityById(slot2, ActivityConst.LANTERNFESTIVAL)

	return slot1 and slot1.id
end

slot0.OnInit = function(slot0)
	local slot1, slot4
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.LANTERNFESTIVAL)
	slot2 = false

	if slot1 and not slot1:isEnd() then
		slot4 = getProxy(MiniGameProxy):GetHubByHubId(slot1:getConfig("config_id"))
		slot2 = slot4.count > 0 and slot4.usedtime < 7
	end

	setActive(slot0._tf:Find("Tip"), slot2)
end

slot0.CustomOnClick = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.LANTERNFESTIVAL)

	if slot1 then
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot1:getConfig("config_client").miniGame)
	end
end

return slot0
