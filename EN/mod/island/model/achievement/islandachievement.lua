slot0 = class("IslandAchievement", import("model.vo.BaseVO"))
slot0.STATUS = {
	GET = "get",
	NORMAL = "noraml",
	GOT = "got"
}

slot0.Ctor = function(slot0, slot1)
	slot0.id = slot1
	slot0.configId = slot0.id
end

slot0.bindConfigTable = function(slot0)
	return pg.island_achievement
end

slot0.SetStatus = function(slot0, slot1)
	slot0.status = slot1
end

slot0.GetStatus = function(slot0)
	return slot0.status
end

slot0.GetStage = function(slot0)
	return slot0:getConfig("stage")
end

slot0.IsHideType = function(slot0)
	return slot0:getConfig("show_type") == 2
end

slot0.GetType = function(slot0)
	return slot0:getConfig("target_type")
end

slot0.GetParam = function(slot0)
	return slot0:getConfig("target_value1")
end

slot0.GetNum = function(slot0)
	return slot0:getConfig("target_num")
end

slot0.GetAwards = function(slot0)
	local slot1
	slot1 = slot0:getConfig("award_display")

	if slot1 == "" then
		return {}
	end

	return underscore.map(slot1, function (slot0)
		return Drop.Create(slot0)
	end)
end

slot0.GetIcon = function(slot0)
	local slot1_1, slot2_1
	slot1_1 = pg.island_achievement[slot0].group
	slot2_1 = pg.island_achievement_group

	return slot2_1[underscore.detect(slot2_1.all, function (slot0)
		return table.contains(slot2_1[slot0].achievement_list, slot1_1)
	end)].icon
end

return slot0
