local slot0_0
slot0_0 = {}

slot0_0.GetActivity = function()
	local slot0
	slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA)

	if slot0 == nil or slot0:isEnd() then
		return nil
	end

	if slot0:getConfig("config_id") == PuzzleActivity.CONFIG_ID_TYPE.EASTER_EGG then
		return slot0
	end
end

slot0_0.IsEnabled = function(slot0, slot1)
	if slot0 == nil then
		return false
	end

	return not table.contains(slot0.data2_list, slot0_0.GetTemplateCfgID(slot0, slot1))
end

slot0_0.GetTemplateCfgID = function(slot0, slot1)
	return pg.activity_event_picturepuzzle[slot0.id].pickup_picturepuzzle[slot1]
end

slot0_0.GetHideBtnTime = function(slot0)
	return 5
end

return slot0_0
