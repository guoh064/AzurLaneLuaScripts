slot0 = class("ChapterChampionNormal", import(".LevelCellData"))

slot0.Ctor = function(slot0, slot1)
	slot0.row = slot1.pos.row
	slot0.column = slot1.pos.column
	slot0.id = slot1.id
	slot0.configId = slot0.id
	slot0.attachmentId = slot0.id
	slot0.attachment = slot1.attachment
	slot0.flag = slot1.flag
	slot0.data = slot1.data
end

slot0.bindConfigTable = function(slot0)
	return pg.expedition_data_template
end

slot0.getPrefab = function(slot0)
	return slot0:getConfig("icon")
end

slot0.getFleetType = function(slot0)
	return FleetType.Normal
end

slot0.getPoolType = function(slot0)
	return slot0:getConfig("icon_type") == 1 and ChapterConst.TemplateEnemy or ChapterConst.TemplateChampion
end

slot0.getScale = function(slot0)
	return slot0:getConfig("scale")
end

slot0.inAlertRange = function(slot0_1, slot1_1, slot2_1)
	return _.any(slot0_1:getConfig("alert_range"), function (slot0)
		return slot0[1] + slot0_1.row == slot1_1 and slot0[2] + slot0_1.column == slot2_1
	end)
end

return slot0
