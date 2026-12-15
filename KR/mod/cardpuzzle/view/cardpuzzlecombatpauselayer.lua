local slot0_0
slot0_0 = class("CardPuzzleCombatPauseLayer", BaseUI)

slot0_0.getUIName = function(slot0)
	return "CardTowerCombatPause"
end

slot0_0.init = function(slot0_1)
	local slot3
	slot0_0.super.init(slot0_1)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("btn_quit"), function ()
		slot0_1:emit(CardPuzzleCombatPauseMediator.QUIT_COMBAT, {})
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("btn_resume"), function ()
		slot0_1:OnBackward()
	end, SFX_PANEL)
end

slot0_0.OnBackward = function(slot0)
	slot0:emit(CardPuzzleCombatPauseMediator.RESUME_COMBAT)
	slot0:closeView()

	return true
end

slot0_0.willExit = function(slot0)
end

return slot0_0
