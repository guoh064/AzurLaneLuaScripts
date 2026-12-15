local slot0_0
slot0_0 = class("CardPuzzleRelicDeckLayerCombat", CardPuzzleRelicDeckLayer)

slot0_0.getUIName = function(slot0)
	return "CardTowerGiftDeckCombat"
end

slot0_0.init = function(slot0_1)
	local slot3
	slot0_0.super.init(slot0_1)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("backBtn"), function ()
		slot0_1:OnBackward()
	end, SFX_PANEL)
end

slot0_0.OnBackward = function(slot0)
	slot0:emit(CardPuzzleCardDeckMediator.CLOSE_LAYER)

	return slot0_0.super.OnBackward(slot0)
end

slot0_0.willExit = function(slot0)
end

return slot0_0
