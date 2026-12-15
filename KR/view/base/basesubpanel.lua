local slot0_0, slot1_0, slot2_0
slot0_0 = class("BaseSubPanel", import("view.base.BaseSubView"))
slot1_0 = import("view.util.FuncBuffer")
slot2_0 = import("view.util.AutoLoader")

slot0_0.Ctor = function(slot0, slot1)
	assert(slot1, "NIL Parent View")
	slot0_0.super.Ctor(slot0, slot1 and slot1._tf, slot1 and isa(slot1, BaseEventLogic) and slot1.event or nil, {})

	slot0.buffer = slot1_0.New()
	slot0.loader = slot2_0.New()
	slot0.viewParent = slot1
end

slot0_0.Init = function(slot0)
	if slot0._state ~= slot0_0.STATES.LOADED then
		return
	end

	slot0._state = slot0_0.STATES.INITED

	bindComponent(slot0, slot0._go)
	slot0:OnInit()
	slot0:Show()
	slot0:HandleFuncQueue()
	slot0.buffer:SetNotifier(slot0)
	slot0.buffer:ExcuteAll()
end

slot0_0.Destroy = function(slot0)
	local slot1, slot2
	if slot0._state == slot0_0.STATES.DESTROY then
		return
	end

	if not slot0:GetLoaded() then
		slot0._state = slot0_0.STATES.DESTROY

		return
	end

	slot0._state = slot0_0.STATES.DESTROY

	pg.DelegateInfo.Dispose(slot0)
	slot0:Hide()
	slot0:OnDestroy()
	slot0.loader:Clear()
	slot0.buffer:Clear()
	bindComponent(slot0, slot0._go, true)
	slot0:disposeEvent()
	slot0:cleanManagedTween()

	slot0._tf = nil
	slot1 = PoolMgr.GetInstance()
	slot2 = slot0:getUIName()

	if slot0._go ~= nil and slot2 then
		slot1:ReturnUI(slot2, slot0._go)

		slot0._go = nil
	end
end

slot0_0.Hide = function(slot0)
	slot0:OnHide()
	slot0_0.super.Hide(slot0)
end

slot0_0.RawHide = function(slot0)
	slot0_0.super.Hide(slot0)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:OnShow()
end

slot0_0.RawShow = function(slot0)
	slot0_0.super.Show(slot0)
end

slot0_0.IsShowing = function(slot0)
	return slot0:GetLoaded() and isActive(slot0._go)
end

slot0_0.IsHiding = function(slot0)
	return slot0:GetLoaded() and not isActive(slot0._go)
end

slot0_0.SetParent = function(slot0, slot1, ...)
	setParent(slot0._tf, slot1, ...)
end

slot0_0.OnShow = function(slot0)
end

slot0_0.OnHide = function(slot0)
end

return slot0_0
