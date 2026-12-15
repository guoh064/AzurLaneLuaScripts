local slot0_0
slot0_0 = class("IslandLevelPanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandLevelPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.levelPanel = slot0._tf:Find("level_panel")
	slot0.levelTxt = slot0.levelPanel:Find("level"):GetComponent(typeof(Text))
	slot0.nameTxt = slot0.levelPanel:Find("name"):GetComponent(typeof(Text))
	slot0.expTr = slot0.levelPanel:Find("exp")
	slot0.prosperityTxt = slot0.levelPanel:Find("prosperity/Text"):GetComponent(typeof(Text))
	slot0.prosperityLabel = slot0.levelPanel:Find("prosperity"):GetComponent(typeof(Text))
	slot0.levelTip = slot0.levelPanel:Find("red_dot")

	setActive(slot0.levelPanel:Find("edit"), false)

	slot0.expBtn = slot0.levelPanel:Find("level")
	slot0.expPanel = slot0._tf:Find("exp")

	setActive(slot0.expPanel, false)

	slot0.expPanelTxt = slot0.expPanel:Find("Text"):GetComponent(typeof(Text))
	slot0.expPanelAddTF = slot0.expPanel:Find("add")
	slot0.expAnimation = slot0.expPanel:GetComponent(typeof(Animation))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.nameTxt.gameObject, function ()
		slot0_1:emit(IslandMediator.OPEN_PAGE, "IslandSelfCardPage")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.expBtn, function ()
		slot0_1:ShowExp()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:UpdateIslandInfo()
	slot0:UpdateTip()
end

slot0_0.UpdateIslandInfo = function(slot0)
	local slot1
	slot1 = getProxy(IslandProxy):GetIsland()
	slot0.levelTxt.text = slot1:GetLevel()
	slot0.nameTxt.text = slot1:GetName()

	if slot1:IsMaxLevel() then
		setFillAmount(slot0.expTr, 1)
	else
		setFillAmount(slot0.expTr, slot1:GetExp() / slot1:GetTargeExp())
	end

	if slot1:CanAddProsperity() then
		slot0.prosperityTxt.text = slot1:GetProsperity() .. "/" .. slot1:GetTargetProsperity()
	else
		slot0.prosperityTxt.text = "MAX"
	end

	slot0.prosperityLabel.text = i18n("island_prosperity_level")
end

slot0_0.UpdateTip = function(slot0)
	setActive(slot0.levelTip, getProxy(IslandProxy):ShouldTip())
end

slot0_0.ShowExp = function(slot0_1)
	local slot1
	if slot0_1.timer then
		slot0_1.timer:Stop()

		slot0_1.timer = nil
	end

	slot1 = getProxy(IslandProxy):GetIsland()
	slot0_1.expPanelTxt.text = "<color=#39bfff>" .. slot1:GetExp() .. "</color><color=#ffffff>/" .. slot1:GetTargeExp() .. "</color>"

	setActive(slot0_1.expPanel:Find("effect"), false)
	setActive(slot0_1.expPanelAddTF, false)
	setActive(slot0_1.expPanel, true)
	slot0_1.expAnimation:Play("anim_IslandUI_Exp_In")

	slot0_1.timer = Timer.New(function ()
		slot0_1.expAnimation:Play("anim_IslandUI_Exp_Out")
	end, 5, 1)

	slot0_1.timer:Start()
end

slot0_0.ShowExpAdd = function(slot0_1, slot1, slot2_1)
	local slot3
	onDelayTick(function ()
		existCall(slot2_1)
	end, 0.5)

	if slot0_1.timer then
		slot0_1.timer:Stop()

		slot0_1.timer = nil
	end

	slot3 = getProxy(IslandProxy):GetIsland()
	slot0_1.expPanelTxt.text = "<color=#39bfff>" .. slot3:GetExp() .. "</color><color=#ffffff>/" .. slot3:GetTargeExp() .. "</color>"

	setActive(slot0_1.expPanel:Find("effect"), true)
	setActive(slot0_1.expPanelAddTF, true)
	setText(slot0_1.expPanelAddTF, "+" .. slot1)
	setActive(slot0_1.expPanel, true)
	slot0_1.expAnimation:Play("anim_IslandUI_Exp_In")

	slot0_1.timer = Timer.New(function ()
		slot0_1.expAnimation:Play("anim_IslandUI_Exp_Out")
	end, 3, 1)

	slot0_1.timer:Start()
end

slot0_0.OnDestroy = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

return slot0_0
