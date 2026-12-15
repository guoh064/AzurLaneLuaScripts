local slot0_0
slot0_0 = class("ReversePacmanInterviewRoleTypeToggle", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2
	slot0.roleType = slot3

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	if slot0_1.roleType == ReversePacmanHomeConst.ROLE_TYPE.ALL then
		setText(slot0_1.uiNameText, i18n("reverse_pacman_ship_type_0"))
	elseif slot0_1.roleType == ReversePacmanHomeConst.ROLE_TYPE.CHASER then
		setText(slot0_1.uiNameText, i18n("reverse_pacman_ship_type_1"))
	elseif slot0_1.roleType == ReversePacmanHomeConst.ROLE_TYPE.AMBUSHER then
		setText(slot0_1.uiNameText, i18n("reverse_pacman_ship_type_2"))
	elseif slot0_1.roleType == ReversePacmanHomeConst.ROLE_TYPE.PLANNER then
		setText(slot0_1.uiNameText, i18n("reverse_pacman_ship_type_3"))
	end

	onToggle(slot0_1, slot0_1.uiToggle, function (slot0)
		if slot0 then
			slot0_1:emit(ReversePacmanInterviewRoleList.ON_CLICK_TOGGLE, slot0_1.roleType)
		end
	end)
end

slot0_0.didEnter = function(slot0)
end

slot0_0.OnTriggerToggle = function(slot0)
	triggerToggle(slot0.uiToggle, true)
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
