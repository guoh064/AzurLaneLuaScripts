local slot0_0
slot0_0 = class("AuctionGameCollectionRarityItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiBtn, function ()
		slot0_1:emit(AuctionGameCollectionListLayer.ON_SWITCH_RARITY, slot0_1.rarity)
	end, SFX_PANE)
end

slot0_0.didEnter = function(slot0, slot1)
	setText(slot0.uiText, i18n("auction_game_rarity_" .. slot1))

	slot0.rarity = slot1

	setActive(slot0._go, true)
	slot0:SetSelectedRarity(0)
end

slot0_0.SetSelectedRarity = function(slot0, slot1)
	slot2 = slot0.rarity == slot1

	setActive(slot0.uiSelectedGo, slot2)
	setTextColor(slot0.uiText, slot2 and Color.NewHex("#FFFFFF") or Color.NewHex("#393a3c"))
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
