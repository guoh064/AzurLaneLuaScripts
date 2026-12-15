local slot0_0
slot0_0 = class("GuideDoNothingStep", import(".GuideStep"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.eventFlag = slot1.doNothing
end

slot0_0.GetType = function(slot0)
	return GuideStep.TYPE_DONOTHING
end

slot0_0.ExistTrigger = function(slot0)
	return slot0.eventFlag
end

return slot0_0
