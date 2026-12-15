local slot0_0
slot0_0 = class("ChapterChampionSubmarine", import(".ChapterChampionNormal"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot1)
end

slot0_0.bindConfigTable = function(slot0)
	return pg.expedition_data_template
end

slot0_0.getPrefab = function(slot0)
	return slot0:getConfig("icon")
end

slot0_0.getFleetType = function(slot0)
	return FleetType.Submarine
end

slot0_0.getPoolType = function(slot0)
	return "tpl_enemy"
end

slot0_0.getScale = function(slot0)
	return slot0:getConfig("scale")
end

slot0_0.inAlertRange = function(slot0_1, slot1_1, slot2_1)
	return _.any(slot0_1:getConfig("alert_range"), function (slot0)
		return slot0[1] + slot0_1.row == slot1_1 and slot0[2] + slot0_1.column == slot2_1
	end)
end

return slot0_0
