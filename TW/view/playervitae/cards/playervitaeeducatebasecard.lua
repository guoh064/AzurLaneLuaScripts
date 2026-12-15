local slot0_0
slot0_0 = class("PlayerVitaeEducateBaseCard", import("view.base.BaseEventLogic"))

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot2)
	pg.DelegateInfo.New(slot0)

	slot0._tf = slot1
	slot0._go = slot1.gameObject
end

slot0_0.ShowOrHide = function(slot0, slot1)
	setActive(slot0._tf, slot1)

	if not slot1 then
		slot0:Clear()
	end
end

slot0_0.Flush = function(slot0)
end

slot0_0.Clear = function(slot0)
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:Clear()
end

return slot0_0
