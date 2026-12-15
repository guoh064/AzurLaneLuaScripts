local slot0_0
slot0_0 = class("SharedIslandScene", import("..View.base.IslandBaseScene"))

slot0_0.getUIName = function(slot0)
	return "SharedIslandUI"
end

slot0_0.GetIsland = function(slot0)
	return getProxy(IslandProxy):GetSharedIsland()
end

slot0_0.init = function(slot0)
	slot0.levelTxt = slot0._tf:Find("top/level_panel/level"):GetComponent(typeof(Text))
	slot0.expTr = slot0._tf:Find("top/level_panel/exp")
	slot0.nameTxt = slot0._tf:Find("top/level_panel/name"):GetComponent(typeof(Text))
	slot0.prosperityTxt = slot0._tf:Find("top/level_panel/prosperity/Text"):GetComponent(typeof(Text))
	slot0.prosperityLabel = slot0._tf:Find("top/level_panel/prosperity"):GetComponent(typeof(Text))
	slot0.mapBtn = slot0._tf:Find("top/map_btn")
	slot0.leaveBtn = slot0._tf:Find("top/leave_btn")

	setText(slot0.leaveBtn:Find("Text"), i18n("island_leave"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("top/level_panel"), function ()
		slot0_1:OpenPage(SharedIslandOtherCardPage, slot0_1:GetIsland().id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mapBtn, function ()
		slot0_1:OpenPage(SharedIslandMapPage)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leaveBtn, function ()
		slot0_1:emit(SharedIslandMediator.RETURN_SELF_ISLAND)
	end, SFX_PANEL)
	slot0_1:StartCore()
	slot0_1:UpdateIslandInfo()
end

slot0_0.OnOpenAnimatonOpPage = function(slot0)
	setActive(slot0.homeBtn, false)
	setActive(slot0.mapBtn, false)
	setActive(slot0.leaveBtn, false)
end

slot0_0.OnCloseAnimatonOpPage = function(slot0)
	setActive(slot0.homeBtn, true)
	setActive(slot0.mapBtn, true)
	setActive(slot0.leaveBtn, true)
end

slot0_0.UpdateIslandInfo = function(slot0)
	local slot1
	slot1 = slot0:GetIsland()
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

slot0_0.willExit = function(slot0)
end

slot0_0.onBackPressed = function(slot0)
	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

return slot0_0
