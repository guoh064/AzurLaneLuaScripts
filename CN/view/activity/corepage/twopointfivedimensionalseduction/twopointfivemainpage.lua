local slot0_0
slot0_0 = class("TwoPointFiveMainPage", import("view.activity.CorePage.CoreActivityPage"))

slot0_0.OnInit = function(slot0)
	slot0.storyBtn = slot0._tf:Find("AD/story_btn")
	slot0.redPoint = slot0.storyBtn:Find("redPoint")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot2, slot3
	slot0_0.super.OnFirstFlush(slot0_1)

	slot0_1.scenario = slot0_1:GetOutPostScenarioPage().New(slot0_1._tf, slot0_1.event)

	slot0_1.scenario:SetCoreStoryPage(slot0_1)
	slot0_1.scenario:RegisterView(slot0_1.coreActivityUI)

	slot1 = slot0_1.activity:getConfig("config_client")
	slot2 = type(slot1) == "table" and slot1.intro_story
	slot2 = slot2 or nil

	if type(slot2) == "table" then
		slot2 = slot2[1]
	end

	if slot2 and slot2 ~= "" then
		slot3 = pg.NewStoryMgr.GetInstance()

		if not slot3:IsPlayed(slot2) then
			slot3:Play(slot2)
		end
	end

	onButton(slot0_1, slot0_1.storyBtn, function ()
		slot0_1.scenario:Load()
		slot0_1.scenario:SetActivity(slot0_1.activity)
		slot0_1.scenario:UpdateStoryTask()
		slot0_1.scenario:ActionInvoke("UpdateView")
		slot0_1:ShowScenarioLayer(true)
		PlayerPrefs.SetInt(Activity.GetPlayerActivyIDKey(slot0_1.activity.id), 1)
	end, SFX_PANEL)
	slot0_1:refreshRed()
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	slot0:refreshRed()

	if slot0.coreActivityUI.contextData.activeScenario and not slot0:IsShowingPopWindow() then
		triggerButton(slot0.storyBtn)
	end
end

slot0_0.GetOutPostScenarioPage = function(slot0)
	return TwoPointFiveScenarioPage
end

slot0_0.refreshRed = function(slot0)
	setActive(slot0.redPoint, slot0.activity:readyToAchieve())
end

slot0_0.ShowScenarioLayer = function(slot0, slot1)
	if not slot0.coreActivityUI.exited then
		slot0.coreActivityUI:ActiveScenarioLayer(slot1)
	end

	if slot1 then
		slot0.scenario:ActionInvoke("Show")
	else
		slot0.scenario:Hide()
	end
end

slot0_0.IsShowingPopWindow = function(slot0)
	return slot0.scenario and slot0.scenario:isShowing() or false
end

slot0_0.ClosePopWindow = function(slot0)
	if slot0:IsShowingPopWindow() then
		slot0:ShowScenarioLayer(false)
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.scenario then
		slot0:ClosePopWindow()
		slot0.scenario:Destroy()

		slot0.scenario = nil
	end
end

return slot0_0
