local slot0_0
slot0_0 = class("BuildShipActivityPool", import(".BuildShipPool"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.activityId = slot1.activityId
end

slot0_0.IsActivity = function(slot0)
	return true
end

slot0_0.GetActivity = function(slot0)
	return getProxy(ActivityProxy):getActivityById(slot0.activityId)
end

slot0_0.IsEnd = function(slot0)
	local slot1
	slot1 = slot0:GetActivity()

	return not slot1 or slot1:isEnd()
end

slot0_0.GetStageId = function(slot0)
	return (slot0:GetActivity():getConfig("config_client") or {}).stageid
end

slot0_0.GetActivityId = function(slot0)
	return slot0.activityId
end

slot0_0.IsNewServerBuild = function(slot0)
	if slot0:IsEnd() then
		return false
	end

	return slot0:GetActivity():getConfig("type") == ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD
end

slot0_0.GetActivityTimeStr = function(slot0)
	local slot1
	slot1 = slot0:GetActivity()

	return slot1 and slot1:GetActivityTimeStr() or ""
end

return slot0_0
