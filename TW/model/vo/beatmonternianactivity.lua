slot0 = class("BeatMonterNianActivity", import(".Activity"))

slot0.GetDataConfig = function(slot0, slot1)
	local slot3, slot4
	slot4 = tonumber(slot0:getConfig("config_id"))
	slot3 = pg.activity_event_nianshou[slot4]

	return slot3 and slot3[slot1]
end

slot0.GetCountForHitMonster = function(slot0)
	return (pg.TimeMgr.GetInstance():parseTimeFrom(pg.TimeMgr.GetInstance():GetServerTime() - slot0:getStartTime()) + 1) * slot0:GetDataConfig("daily_count") + slot0:GetDataConfig("first_extra_count") - slot0.data2
end

return slot0
