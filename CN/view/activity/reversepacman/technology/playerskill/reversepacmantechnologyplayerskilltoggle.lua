local slot0_0
slot0_0 = class("ReversePacmanTechnologyPlayerSkillToggle", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0)
	setText(slot0.uiNameText, i18n("reverse_pacman_deploy"))
end

slot0_0.didEnter = function(slot0)
end

slot0_0.OnSelected = function(slot0, slot1)
	local slot2
	setActive(slot0.uiSelectedGo, slot1)
	setActive(slot0.uiUnselectedGo, not slot1)

	slot2 = slot1 and Color.NewHex("#61bac7")
	slot2 = slot2 or Color.NewHex("#313131")

	setTextColor(slot0.uiNameText, slot2)
	setImageColor(slot0.uiIconImage, slot2)
end

slot0_0.RefreshTip = function(slot0)
	setActive(slot0.uiTipGo, ReversePacmanTools.GetActivity():GetPlayerSkillTip())
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
