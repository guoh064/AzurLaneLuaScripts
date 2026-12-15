local slot0_0
slot0_0 = class("ReversePacmanTechnologyScene", import("view.base.BaseUI"))
slot0_0.TOGGLE_TYPE = {
	ROLE_SKILL = 2,
	PLAYER_SKILL = 3,
	HR = 1
}

slot0_0.getUIName = function(slot0)
	return "ReversePacmanTechnologyUI"
end

slot0_0.init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiBgBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.uiBackBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.uiHrBtn, function (slot0)
		local slot1
		if slot0 then
			slot0_1:ShowHrPanel()
		elseif slot0_1.hrView then
			slot1 = ReversePacmanTools.GetActivity()

			if slot1:GetGiftTip() then
				slot1:SetGiftTip()
				slot0_1:RefreshTips()
			end
		end

		slot0_1.hrToggleItem:OnSelected(slot0)
		setActive(slot0_1.uiHrPanel, slot0)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.uiRoleSkillBtn, function (slot0)
		local slot1
		if slot0 then
			slot0_1:ShowRoleSkillPanel()
		elseif slot0_1.rollSkillView then
			slot1 = ReversePacmanTools.GetActivity()

			if slot1:GetRoleSkillTip() then
				slot1:SetRoleSkillTip()
				slot0_1:RefreshTips()
			end
		end

		slot0_1.roleSkillToggleItem:OnSelected(slot0)
		setActive(slot0_1.uiRoleSkillPanel, slot0)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.uiPlayerSkillBtn, function (slot0)
		local slot1
		if slot0 then
			slot0_1:ShowPlayerSkillPanel()
		elseif slot0_1.playerSkillView then
			slot1 = ReversePacmanTools.GetActivity()

			if slot1:GetPlayerSkillTip() then
				slot1:SetPlayerSkillTip()
				slot0_1:RefreshTips()
			end
		end

		slot0_1.playerSkillToggleItem:OnSelected(slot0)
		setActive(slot0_1.uiPlayerSkillPanel, slot0)
	end, SFX_PANEL)
	setText(slot0_1.uiTitleText, i18n("reverse_pacman_select_logistics_sys"))
	setActive(slot0_1.uiHrPanel, false)
	setActive(slot0_1.uiRoleSkillPanel, false)
	setActive(slot0_1.uiPlayerSkillPanel, false)

	slot0_1.hrToggleItem = ReversePacmanTechnologyHrToggle.New(slot0_1.uiHrBtn, slot0_1)
	slot0_1.roleSkillToggleItem = ReversePacmanTechnologyRoleSkillToggle.New(slot0_1.uiRoleSkillBtn, slot0_1)
	slot0_1.playerSkillToggleItem = ReversePacmanTechnologyPlayerSkillToggle.New(slot0_1.uiPlayerSkillBtn, slot0_1)
end

slot0_0.didEnter = function(slot0)
	local slot1, slot2
	slot0:BlurPanel(slot0._tf)

	slot1 = ReversePacmanTools.GetActivity()
	slot2 = slot0.contextData.toggleType

	if slot1:GetGiftTip() then
		slot2 = slot0_0.TOGGLE_TYPE.HR
	elseif slot1:GetRoleSkillTip() then
		slot2 = slot0_0.TOGGLE_TYPE.ROLE_SKILL
	elseif slot1:GetPlayerSkillTip() then
		slot2 = slot0_0.TOGGLE_TYPE.PLAYER_SKILL
	end

	if slot2 == slot0_0.TOGGLE_TYPE.ROLE_SKILL then
		triggerToggle(slot0.uiRoleSkillBtn, true)
	elseif slot2 == slot0_0.TOGGLE_TYPE.PLAYER_SKILL then
		triggerToggle(slot0.uiPlayerSkillBtn, true)
	else
		triggerToggle(slot0.uiHrBtn, true)
	end

	slot0:RefreshTips()
end

slot0_0.ShowHrPanel = function(slot0)
	slot0.hrView = slot0.hrView or ReversePacmanTechnologyHrView.New(slot0.uiHrPanel, slot0)

	slot0.hrView:Show()
end

slot0_0.ShowRoleSkillPanel = function(slot0)
	slot0.rollSkillView = slot0.rollSkillView or ReversePacmanTechnologyRoleSkillView.New(slot0.uiRoleSkillPanel, slot0)
end

slot0_0.ShowPlayerSkillPanel = function(slot0)
	slot0.playerSkillView = slot0.playerSkillView or ReversePacmanTechnologyPlayerSkillView.New(slot0.uiPlayerSkillPanel, slot0)
end

slot0_0.RefreshTips = function(slot0)
	slot0.hrToggleItem:RefreshTip()
	slot0.roleSkillToggleItem:RefreshTip()
	slot0.playerSkillToggleItem:RefreshTip()
end

slot0_0.willExit = function(slot0)
	local slot1
	slot0:UnOverlayPanel(slot0._tf)
	slot0.hrToggleItem:willExit()

	slot0.hrToggleItem = nil

	slot0.roleSkillToggleItem:willExit()

	slot0.roleSkillToggleItem = nil

	slot0.playerSkillToggleItem:willExit()

	slot0.playerSkillToggleItem = nil

	if slot0.hrView then
		slot1 = ReversePacmanTools.GetActivity()

		if slot1:GetGiftTip() then
			slot1:SetGiftTip()
		end

		slot0.hrView:willExit()

		slot0.hrView = nil
	end

	if slot0.rollSkillView then
		slot1 = ReversePacmanTools.GetActivity()

		if slot1:GetRoleSkillTip() then
			slot1:SetRoleSkillTip()
		end

		slot0.rollSkillView:willExit()

		slot0.rollSkillView = nil
	end

	if slot0.playerSkillView then
		slot1 = ReversePacmanTools.GetActivity()

		if slot1:GetPlayerSkillTip() then
			slot1:SetPlayerSkillTip()
		end

		slot0.playerSkillView:willExit()

		slot0.playerSkillView = nil
	end
end

return slot0_0
