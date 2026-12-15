local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("IslandStoryMgr", import("view.base.BaseSubView"))
slot0.START_STORY = "IslandStoryMgr:START_STORY"
slot0.END_STORY = "IslandStoryMgr:END_STORY"
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = Color.New(1, 0.8705, 0.4196, 1)
slot5_0 = Color.New(1, 1, 1, 1)

slot0.getUIName = function(slot0)
	return "IslandStoryUI"
end

slot0.OnLoaded = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.skipBtn = slot1:Find("front/btns/btns/skip_button")
	slot1 = slot0_1._tf
	slot0_1.logBtn = slot1:Find("front/btns/record")
	slot1 = slot0_1._tf
	slot0_1.autoBtn = slot1:Find("front/btns/btns/auto_button")
	slot1 = findTF(slot0_1._tf, "front/btns/btns/auto_button/sel")
	slot0_1.autoBtnImg = slot1:GetComponent(typeof(Image))
	slot1 = slot0_1._tf
	slot0_1.animator = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tf
	slot0_1.aniDft = slot1:GetComponent(typeof(DftAniEvent))
	slot0_1.canvasGroup = GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup))
	slot0_1.player = Dialogue3DPlayer.New(slot0_1)
	slot0_1.recordPanel = IslandStoryRecordPanel.New(slot0_1)
	slot0_1.recorder = IslandStoryRecorder.New()
	slot0_1.setSpeedPanel = StorySetSpeedPanel.New(slot0_1._tf, function (slot0)
		if slot0_1:IsRunning() and slot0_1.script then
			slot0_1.script:SetPlaySpeed(slot0)
		end
	end)

	setActive(slot0_1._go, false)

	slot0_1.state = slot1_0
end

slot0.Play = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot5, slot7, slot6_1
	if not _IslandCore then
		return
	end

	if slot0_1:IsRunning() then
		slot3_1()

		return
	end

	slot4 = _IslandCore
	slot4 = slot4:GetView()
	slot4 = slot4:GetAllUnits()
	slot0_1.refreshNpc = defaultValue(slot2, true)
	slot0_1.state = slot2_0
	slot5 = pg.NewStoryMgr.GetInstance()
	slot6_1 = IslandStory.New(slot5:GetScript(slot1_1), slot4, IslandStory.MODE_DIALOGUE)
	slot0_1.script = slot6_1

	slot0_1:StartScript(slot6_1)

	slot7 = {}

	table.insert(slot7, function (slot0)
		slot0_1:WaitForViewLoaded(_IslandCore:GetView(), slot0)
	end)
	table.insert(slot7, function (slot0)
		slot0_1.player:OnStartAction(slot6_1, slot0)
	end)

	for slot11_1, slot12 in ipairs(slot6_1.steps) do
		table.insert(slot7, function (slot0)
			if slot0_1.isStop then
				slot0()

				return
			end

			slot0_1.player:Play(slot0_1.recorder, slot11_1, slot6_1, slot0)
		end)
	end

	table.insert(slot7, function (slot0)
		slot0_1.player:OnEndAction(slot6_1, slot0)
	end)
	table.insert(slot7, function (slot0)
		slot0_1:PlayExitAniamtion(slot6_1, slot0)
	end)
	seriesAsync(slot7, function ()
		slot0_1:EndScript(slot6_1)

		if slot3_1 then
			slot3_1()
		end

		if slot1_1 == IslandGuideChecker.SIGNIN_STORY_NAME then
			IslandGuideChecker.CheckGuide("ISLAND_GUIDE_26")
		end
	end)
end

slot0.WaitForViewLoaded = function(slot0_1, slot1_1, slot2_1)
	slot0_1:RemoveTimer()

	if slot1_1:IsLoaded() then
		slot2_1()

		return
	end

	slot0_1.timer = Timer.New(function ()
		if slot1_1:IsLoaded() then
			slot0_1:RemoveTimer()
			slot2_1()
		end
	end, 0.1, -1)

	slot0_1.timer:Start()
end

slot0.RemoveTimer = function(slot0, ...)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.StartScript = function(slot0, slot1)
	slot0.isStop = false
	slot0.canvasGroup.blocksRaycasts = true

	slot0.recorder:Clear()
	setActive(slot0._go, true)
	slot0:RegisterSkipBtn()
	slot0:RegisterLogBtn()
	slot0:RegisterAutoBtn()
	slot0.player:OnStart(slot1)
	pg.m02:sendNotification(GAME.STORY_UPDATE, {
		storyId = slot1.id,
		callback = function ()
			IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.STORY)
		end
	})
	slot0:emit(IslandBaseScene.LINK_CORE_EVENT, IslandProxy.STORY_START)
end

slot0.RegisterAutoBtn = function(slot0_1)
	onButton(slot0_1, slot0_1.autoBtn, function ()
		if not slot0_1.script then
			return
		end

		if slot0_1.script:GetAutoPlayFlag() then
			slot0_1.script:StopAutoPlay()
			slot0_1.player:CancelAuto()
		else
			slot0_1.script:SetAutoPlay()
			slot0_1.player:NextOne()
		end

		slot0_1:UpdateAutoBtn()
	end, SFX_PANEL)
	slot0_1:UpdateAutoBtn()
end

slot0.UpdateAutoBtn = function(slot0)
	slot0:ClearAutoBtn(slot0.script:GetAutoPlayFlag())
end

slot0.ClearAutoBtn = function(slot0, slot1)
	local slot2, slot3
	if not slot0.script then
		return
	end

	slot2 = slot0.autoBtnImg
	slot3 = slot1 and slot4_0
	slot2.color = slot3 or slot5_0

	slot0.setSpeedPanel[slot1 and "Show" or "Hide"](slot0.setSpeedPanel, slot0.script)
end

slot0.RegisterSkipBtn = function(slot0_1)
	onButton(slot0_1, slot0_1.skipBtn, function ()
		slot0_1.script:MarkSkipAll()
		slot0_1.player:NextOne()
	end, SFX_PANEL)
end

slot0.RegisterLogBtn = function(slot0_1)
	onButton(slot0_1, slot0_1.logBtn, function ()
		if not slot0_1.recordPanel:CanOpen() then
			return
		end

		if slot0_1.script:GetAutoPlayFlag() then
			slot0_1.script:StopAutoPlay()
			slot0_1.player:CancelAuto()
			slot0_1:UpdateAutoBtn()
		end

		slot0_1.recordPanel:Show(slot0_1.recorder)
	end, SFX_PANEL)
end

slot0.PlayExitAniamtion = function(slot0, slot1, slot2_1)
	if slot1:LastStepIsTimeline() then
		if slot2_1 then
			slot2_1()
		end

		return
	end

	slot0.aniDft:SetEndEvent(function ()
		if slot2_1 then
			slot2_1()
		end
	end)

	slot0.canvasGroup.blocksRaycasts = false

	slot0.animator:Play("anim_IslandStoryUI_Dialogue_Out")
end

slot0.EndScript = function(slot0, slot1)
	slot0.isStop = false
	slot0.canvasGroup.blocksRaycasts = true

	slot0.aniDft:SetEndEvent(nil)
	setActive(slot0._go, false)
	removeOnButton(slot0.skipBtn)
	removeOnButton(slot0.logBtn)
	slot0:ClearAutoBtn(false)
	slot0.recorder:Clear()
	slot0.recordPanel:Hide()
	slot0.setSpeedPanel:Clear()

	slot0.state = slot3_0
	slot0.script = nil

	slot0:RemoveTimer()
	slot0.player:OnEnd(slot1)
	slot0:emit(IslandBaseScene.LINK_CORE_EVENT, IslandProxy.STORY_END, slot0.refreshNpc)

	slot0.refreshNpc = nil
end

slot0.IsRunning = function(slot0)
	return slot0.state == slot2_0
end

slot0.Stop = function(slot0)
	if slot0.isStop then
		return
	end

	if not slot0:IsRunning() then
		return
	end

	slot0.isStop = true

	slot0.player:NextOne()
end

slot0.onBackPressed = function(slot0)
	if slot0.recordPanel and slot0.recordPanel:IsShowing() then
		slot0.recordPanel:Hide()

		return true
	end

	if slot0:IsRunning() then
		slot0:Stop()

		return true
	end

	return false
end

slot0.OnDestroy = function(slot0)
	slot0.recorder:Dispose()
	slot0.recordPanel:Dispose()
	slot0.setSpeedPanel:Dispose()
	slot0.player:Dispose()
end

return slot0
