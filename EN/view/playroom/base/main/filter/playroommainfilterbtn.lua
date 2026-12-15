local slot0_0
slot0_0 = class("PlayRoomMainFilterBtn", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0)
end

slot0_0.didEnter = function(slot0, slot1_1, slot2)
	setText(slot0.uiText, slot1_1.text)
	setText(slot0.uiText2, slot1_1.text)
	onButton(slot0, slot0.uiBtn, function ()
		slot1_1.clickBtn()
	end)
	setActive(slot0._go, true)

	slot0.data = slot1_1
end

slot0_0.willExit = function(slot0)
	slot0:detach()
	Object.Destroy(slot0._go)

	slot0._tf = nil
	slot0._go = nil
end

slot0_0.RefreshUI = function(slot0)
	setActive(slot0.uiSelectTf, slot0.data.selected())
	setActive(slot0.uiUnSelectTf, not slot0.data.selected())
end

return slot0_0
