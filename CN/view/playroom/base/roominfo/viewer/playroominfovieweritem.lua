local slot0_0
slot0_0 = class("PlayRoomInfoViewerItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0)
end

slot0_0.didEnter = function(slot0_1, slot1_1, slot2)
	local slot3
	setText(slot0_1.uiNameText, slot1_1.name)
	setText(slot0_1.uiPtCntText, slot1_1.ptCnt)
	setText(slot0_1.uiServeText, "区服")
	setActive(slot0_1.uiKickBtn, slot2)
	onButton(slot0_1, slot0_1.uiKickBtn, function ()
		slot0_1:emit(PlayRoomInfoViewerMediator.ON_CLICK_KICK, {
			id = slot1_1.id
		})
	end, SFX_PANEL)

	slot3 = Ship.New({
		configId = slot1_1.displayicon
	})

	LoadSpriteAsync("qicon/" .. slot3:getPrefab(), "", function (slot0)
		slot0_1.uiIcon.sprite = slot0
	end)
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
