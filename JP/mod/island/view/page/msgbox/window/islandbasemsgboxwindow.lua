local slot0_0
slot0_0 = class("IslandBaseMsgboxWindow", import("view.base.BaseSubView"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.view = slot1

	slot0_0.super.Ctor(slot0, slot2, slot0.view.event, slot0.view.contextData)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.settings = slot1

	slot0:OnShow()
	slot0._tf:SetAsLastSibling()
end

slot0_0.Hide = function(slot0)
	slot0.view:HideWindow(slot0)
	slot0:OnHide()

	slot0.settings = nil
end

slot0_0.OnShow = function(slot0)
end

slot0_0.OnHide = function(slot0)
end

return slot0_0
