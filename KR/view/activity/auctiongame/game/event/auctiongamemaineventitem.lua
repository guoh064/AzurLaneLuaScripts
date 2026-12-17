local slot0_0
slot0_0 = class("AuctionGameMainEventItem", import("view.base.BasePanel"))
slot0_0.AUCTION_GAME_SELECTED_EVENT = "AuctionGameMainEventItem::AUCTION_GAME_SELECTED_EVENT"

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiBtn, function ()
		if getProxy(AuctionGameProxy):GetPersonalEventSelectedID() ~= 0 then
			return
		end

		slot0_1:emit(slot0_0.AUCTION_GAME_SELECTED_EVENT, slot0_1.id)
	end, SFX_CONFIRM)
end

slot0_0.didEnter = function(slot0_1, slot1)
	local slot2
	slot0_1.id = slot1
	slot2 = pg.auction_event[slot1]

	setText(slot0_1.uiNameText, shortenString(slot2.name, 9))
	setText(slot0_1.uiDescText, slot2.describe)
	LoadSpriteAsync(slot2.icon, "", function (slot0)
		if IsNil(slot0_1.uiIconImage) then
			return
		end

		slot0_1.uiIconImage.sprite = slot0
	end)
end

slot0_0.SetSelected = function(slot0, slot1)
	setActive(slot0.uiSelectedGo, slot0.id == slot1)
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
