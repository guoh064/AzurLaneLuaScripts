local slot0_0
slot0_0 = class("AuctionGameCollectionItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0)
end

slot0_0.didEnter = function(slot0_1, slot1)
	local slot2, slot3, slot4
	if slot0_1.id == slot1 then
		return
	end

	slot0_1.id = slot1
	slot2 = pg.auction_collection[slot1]

	setScrollText(slot0_1.uiNameText, slot2.name)
	setText(slot0_1.uiPriceText, StringHelper.ForamtNumber(slot2.value))

	slot0_1.uiIconImage.sprite = nil

	setActive(slot0_1.uiIconImage, false)
	LoadSpriteAsync(slot2.icon, function (slot0)
		if not IsNil(slot0_1.uiIconImage) then
			slot0_1.uiIconImage.sprite = slot0

			setActive(slot0_1.uiIconImage, true)
		end
	end)
	LoadSpriteAtlasAsync("ui/auctiongameui_atlas", string.format("rarity%s", slot2.rarity), function (slot0)
		if not IsNil(slot0_1.uiRarityImage) then
			slot0_1.uiRarityImage.sprite = slot0
		end
	end)

	slot3 = slot2.contour[1]
	slot4 = slot2.contour[2]

	for slot8 = 1, 9 do
		setActive(slot0_1[string.format("uiContourItem%s", slot8)], math.ceil(slot8 / 3) <= slot4 and slot3 >= (slot8 - 1) % 3 + 1)
	end
end

slot0_0.ShowLockState = function(slot0)
	setActive(slot0.uiLockGo, not (table.keyof(getProxy(AuctionGameBaseProxy):GetUnlockCollectionList(), slot0.id) ~= nil))
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
