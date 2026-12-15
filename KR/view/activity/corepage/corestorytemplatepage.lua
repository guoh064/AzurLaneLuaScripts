local slot0_0
slot0_0 = class("CoreStoryTemplatePage", import("view.activity.CorePage.CoreActivityPage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("bg_story")
	slot0.ad = slot0._tf:Find("AD")
	slot0.goBtn = slot0._tf:Find("AD/go_btn")
	slot0.scenario = CoreScenarioTemplatePage.New(slot0._tf)

	slot0.scenario:SetCoreStoryPage(slot0)

	slot0.loader = AutoLoader.New()
	slot0.mapGroup = {}
	slot0.currentBG = nil
end

slot0_0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1.scenario:Load()
		slot0_1.scenario:SetActivity(slot0_1.activity)
		slot0_1.scenario:UpdateStoryTask()
		slot0_1.scenario:ActionInvoke("UpdateView")
		slot0_1:ShowScenarioLayer(true)
	end, SFX_PANEL)
end

slot0_0.OnShowFlush = function(slot0)
	slot0_0.super.OnShowFlush(slot0)

	if slot0.coreActivityUI.contextData.activeScenario then
		slot0.scenario.needFocusStory = true

		triggerButton(slot0.goBtn)
	end
end

slot0_0.SwitchBG = function(slot0_1, slot1, slot2, slot3)
	local slot4
	if not slot1 or #slot1 <= 0 then
		existCall(slot2)

		return
	elseif slot3 then
		-- Nothing
	elseif table.equal(slot0_1.currentBG, slot1) then
		return
	end

	slot0_1.currentBG = slot1

	for slot7, slot8 in ipairs(slot0_1.mapGroup) do
		slot0_1.loader:ClearRequest(slot8)
	end

	table.clear(slot0_1.mapGroup)

	slot4 = slot0_1.loader

	table.insert(slot0_1.mapGroup, slot4:GetSpriteDirect("bg/" .. slot1[1].BG, "", function (slot0)
		setImageSprite(slot0_1.bg, slot0)
		SetActive(slot0_1.bg, true)
	end))
end

slot0_0.ShowScenarioLayer = function(slot0, slot1)
	if slot1 then
		slot0.scenario:ActionInvoke("Show")
		slot0.coreActivityUI:ActiveScenarioLayer(true)
		SetActive(slot0.ad, false)
		SetActive(slot0.bg, true)
	else
		slot0.scenario:Hide()
		slot0.coreActivityUI:ActiveScenarioLayer(false)
		SetActive(slot0.ad, true)
		SetActive(slot0.bg, false)
	end
end

slot0_0.IsShowingPopWindow = function(slot0)
	return slot0.scenario:isShowing()
end

slot0_0.ClosePopWindow = function(slot0)
	slot0.scenario:Hide()
	slot0:ShowScenarioLayer(false)
end

return slot0_0
