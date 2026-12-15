slot0 = class("NotTraceableTaskActivity", import("model.vo.ActivityVOs.ITaskActivity"))

slot0.GetTaskIdsByDay = function(slot0)
	return slot0:getConfig("config_data")
end

slot0.GetCurrentDay = function(slot0, slot1)
	local slot6, slot7
	slot6 = math.ceil((pg.TimeMgr.GetInstance():GetServerTime() - pg.TimeMgr.GetInstance():parseTimeFromConfig(slot0:getConfig("time")[2])) / 86400)
	slot7 = slot0:getConfig("config_data")

	if slot6 > #slot7 then
		slot6 = #slot7
	end

	return slot6
end

return slot0
