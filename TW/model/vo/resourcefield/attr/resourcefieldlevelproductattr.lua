local slot0_0
slot0_0 = class("ResourceFieldLevelProductAttr", import(".ResourceFieldProductAttr"))

slot0_0.ReCalcValue = function(slot0)
	slot0.multiple = slot0.config[slot0.level].hour_time

	slot0_0.super.ReCalcValue(slot0)
end

return slot0_0
