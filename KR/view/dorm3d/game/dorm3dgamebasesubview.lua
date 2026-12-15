local slot0_0
slot0_0 = class("Dorm3dGameBaseSubView", import("view.base.BaseEventLogic"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	pg.DelegateInfo.New(slot0)
	slot0_0.super.Ctor(slot0, slot2)

	slot0._tf = slot1
	slot0.go = slot1.gameObject
	slot0.contextData = slot3

	slot0:Init()
end

slot0_0.Init = function(slot0)
end

slot0_0.Flush = function(slot0)
end

slot0_0.Show = function(slot0)
	setActive(slot0._tf, true)
end

slot0_0.Hide = function(slot0)
	setActive(slot0._tf, false)
end

slot0_0.Dispose = function(slot0)
	slot0:cleanManagedTween()
	slot0:disposeEvent()
	pg.DelegateInfo.Dispose(slot0)
end

return slot0_0
