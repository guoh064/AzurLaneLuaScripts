local slot0_0
slot0_0 = class("ResourceFieldProductAttr", import(".ResourceFieldAttr"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)

	slot0.multiple = slot4
end

slot0_0.ReCalcValue = function(slot0)
	slot0.value = slot0.config[slot0.level][slot0.attrName] * slot0.multiple
	slot0.nextValue = slot0.config[slot0.nextLevel][slot0.attrName] * slot0.multiple
	slot0.maxValue = slot0.config[#slot0.config.all][slot0.attrName] * slot0.multiple
	slot0.addition = slot0.nextValue - slot0.value
end

slot0_0.GetAdditionDesc = function(slot0)
	return slot0.addition .. "/h"
end

slot0_0.GetProgressDesc = function(slot0)
	return slot0.value .. "/h" .. "/" .. slot0.maxValue .. "/h"
end

return slot0_0
