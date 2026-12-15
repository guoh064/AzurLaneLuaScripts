local slot0_0
slot0_0 = class("AuctionGameCellItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0)
end

slot0_0.didEnter = function(slot0)
end

slot0_0.Show = function(slot0, slot1)
	setActive(slot0._go, slot1)
end

slot0_0.GetPosition = function(slot0)
	return slot0.uiItemTf.anchoredPosition
end

slot0_0.willExit = function(slot0)
	slot0:detach()
	Object.Destroy(slot0._go)
end

return slot0_0
