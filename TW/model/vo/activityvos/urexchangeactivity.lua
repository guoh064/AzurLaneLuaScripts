slot0 = class("URExchangeActivity", import("model.vo.Activity"))

slot0.GetConfigClientURPTDrop = function(slot0)
	local slot1
	if slot0:isEnd() then
		return nil
	end

	if slot0:GetConfigClientSetting("PT_ACT_UR") then
		slot1 = getProxy(ActivityProxy):getActivityById(slot0:GetConfigClientSetting("PT_ACT_UR"))

		return slot1 and slot1:GetPTDrop() or nil
	elseif slot0:GetConfigClientSetting("uPtId") then
		return Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot0:GetConfigClientSetting("uPtId")
		})
	end

	return nil
end

slot0.GetConfigClientURPTActivity = function(slot0)
	local slot1
	if slot0:isEnd() then
		return nil
	end

	if slot0:GetConfigClientSetting("PT_ACT_UR") then
		return getProxy(ActivityProxy):getActivityById(slot0:GetConfigClientSetting("PT_ACT_UR"))
	else
		slot1 = slot0:GetConfigClientURPTDrop()

		return slot1 and getProxy(ActivityProxy):GetPTActivityByRes(slot1) or nil
	end
end

return slot0
