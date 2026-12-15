local slot0_0
slot0_0 = class("MainBaseBtn", import("view.base.BaseEventLogic"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot2)

	slot0._tf = slot1
end

slot0_0.GetTarget = function(slot0)
	return slot0._tf
end

slot0_0.IsFixed = function(slot0)
	return false
end

slot0_0.OnClick = function(slot0)
end

slot0_0.Flush = function(slot0, slot1)
end

slot0_0.Dispose = function(slot0)
	slot0:disposeEvent()
end

slot0_0.ShowOrHideBtnEffect = function(slot0, slot1)
end

return slot0_0
