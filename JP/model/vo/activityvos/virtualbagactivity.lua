slot0 = class("VirtualBagActivity", import("model.vo.Activity"))

slot0.getVitemNumber = function(slot0, slot1)
	return slot0.data1KeyValueList[1][slot1] or 0
end

slot0.setVitemNumber = function(slot0, slot1, slot2)
	if slot0.data1KeyValueList[1][slot1] then
		slot0.data1KeyValueList[1][slot1] = slot2
	end
end

slot0.addVitemNumber = function(slot0, slot1, slot2)
	slot0.data1KeyValueList[1][slot1] = slot0:getVitemNumber(slot1) + slot2
end

slot0.subVitemNumber = function(slot0, slot1, slot2)
	slot0.data1KeyValueList[1][slot1] = math.max(0, slot0:getVitemNumber(slot1) - slot2)
end

slot0.GetAllVitems = function(slot0)
	return slot0.data1KeyValueList[1]
end

slot0.GetDropCfgByType = function(slot0)
	local slot1, slot2, slot3
	if slot0 then
		slot2 = pg.activity_drop_type[slot0]
		slot1 = AcessWithinNull(slot2, "activity_id")
	end

	slot2 = slot1 and AcessWithinNull(pg.activity_template[slot1], "type")
	slot3 = {
		[ActivityConst.ACTIVITY_TYPE_ATELIER_LINK] = AtelierMaterial,
		[ActivityConst.ACTIVITY_TYPE_WORKBENCH] = WorkBenchItem
	}
	slot4 = slot2 and slot3[slot2]
end

return slot0
