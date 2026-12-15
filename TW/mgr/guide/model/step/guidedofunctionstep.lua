local slot0_0
slot0_0 = class("GuideDoFunctionStep", import(".GuideStep"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.func = slot1.doFunc
end

slot0_0.GetType = function(slot0)
	return GuideStep.TYPE_DOFUNC
end

slot0_0.GetFunction = function(slot0)
	return slot0.func
end

slot0_0.ExistTrigger = function(slot0)
	return true
end

return slot0_0
