local slot0_0, slot1_0
slot0_0 = class("LevelDropUpActUtil")
slot1_0 = "#-LevelDropUpActUtil-#"

slot0_0.EixstLevelDropUpAct = function()
	local slot7
	slot0 = getProxy(ActivityProxy)

	for slot5, slot6 in pairs(pg.expedition_data_template_act.get_id_list_by_act_id) do
		slot7 = slot0:RawGetActivityById(slot5)

		if slot7 and not slot7:isEnd() then
			return true
		end
	end

	return false
end

slot0_0.IsDropUpChapter = function(slot0)
	local slot2, slot1_1
	slot1_1 = getProxy(ActivityProxy)
	slot2 = pg.expedition_data_template_act.get_id_list_by_chapter_id[slot0] or {}

	return slot2 and #slot2 > 0 and (function (slot0)
		local slot1
		slot1 = slot1_1:RawGetActivityById(slot0)

		if slot1 and not slot1:isEnd() then
			return true
		end

		return false
	end)(pg.expedition_data_template_act[slot2[1]].act_id)
end

slot0_0.IsLevelDropUpAct = function(slot0)
	for slot5, slot6 in pairs(pg.expedition_data_template_act.get_id_list_by_act_id) do
		if slot5 == slot0 then
			return true
		end
	end

	return false
end

slot0_0.ShouldTipLevelDropUpAct = function(slot0)
	return PlayerPrefs.GetInt(getProxy(PlayerProxy):getRawData().id .. slot1_0 .. slot0, 0) == 0
end

slot0_0.MarkTipLevelDropUpAct = function(slot0)
	if slot0_0.ShouldTipLevelDropUpAct(slot0) then
		PlayerPrefs.SetInt(getProxy(PlayerProxy):getRawData().id .. slot1_0 .. slot0, 1)
		PlayerPrefs.Save()
		getProxy(ActivityProxy):updateActivity(getProxy(ActivityProxy):RawGetActivityById(slot0))
	end
end

return slot0_0
